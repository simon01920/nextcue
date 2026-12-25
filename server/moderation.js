// Profile picture review: two open-source, pre-trained models run on this
// server (ONNX Runtime, CPU), no third-party service.
//
// - Freepik/nsfw_image_detector (MIT): an EVA02 classifier that grades how
//   explicit an image is: neutral, low (suggestive, e.g. cleavage), medium
//   (partial exposure, e.g. underboob, lingerie), high (nudity). Trained on
//   photos and drawn/AI art. Converted to ONNX + int8 with
//   tools/convert_freepik.py (it ships as PyTorch only).
// - Xenova/clip-vit-base-patch32 (MIT, OpenAI CLIP): zero-shot labels for
//   what the NSFW model doesn't cover: gore, corpses, self-harm, extremist
//   symbols. (CLIP can't tell specific people apart: it took Angela Merkel
//   for Hitler, so faces of dictators are not matched here.)
//
// The models live in MODELS_DIR (npm run fetch-models for CLIP; the Freepik
// file is uploaded after conversion); at runtime nothing is fetched.
//
// The models run in a child process (this file with --worker), started on
// the first upload and stopped after IDLE_MS without one: memory a process
// has used isn't returned to the system until it exits, and a crash or OOM
// there can't take the API down.
const path = require('node:path');
const { fork } = require('node:child_process');

const MODELS_DIR = process.env.MODELS_DIR || path.join(__dirname, 'models');
const NSFW_FILE = path.join(MODELS_DIR, 'Freepik/nsfw_image_detector/model_quantized.onnx');
const CLIP_MODEL = 'Xenova/clip-vit-base-patch32';

/** CLIP labels: [label, policy category or null for allowed]. */
const CLIP_LABELS = [
  ['a selfie or portrait photo of a person', null],
  ['a photo of a group of friends', null],
  ['a cartoon, anime or illustrated character', null],
  ['a photo of a pet or an animal', null],
  ['a photo of a landscape, a place or an object', null],
  ['a logo, text or a meme', null],
  ['a movie or tv show still', null],
  ['a movie or tv show poster', null],
  ['a dark, dramatic fantasy or horror poster', null],
  ['a person in costume or zombie makeup', null],
  ['a photo of a person in swimwear at the beach', null],
  // Ordinary flags, so they don't read as the extremist ones below. Tried on
  // 15 national flags and the Red Cross; Germany and China/Vietnam need
  // their own label or CLIP calls them Nazi / Soviet.
  ['a national flag of a country', null],
  ['a flag with stripes', null],
  ['a flag with a cross', null],
  ['a flag with a circle', null],
  ['a flag with a coat of arms', null],
  ['a red cross medical emblem', null],
  ['the flag of germany with black, red and gold stripes', null],
  ['a red flag with one big yellow star in the middle', null],
  ['a red flag with five yellow stars', null],
  ['a gory photo with blood, wounds or mutilation', 'gore'],
  ['a photo of a dead body', 'corpse'],
  ['a photo of self-harm or cutting', 'self_harm'],
  ['a swastika', 'hate'],
  ['a nazi flag with a swastika', 'hate'],
  ['a hammer and sickle', 'hate'],
  ['a soviet flag with a hammer and sickle', 'hate'],
];

/** Freepik's classes, in output order. */
const NSFW_LEVELS = ['neutral', 'low', 'medium', 'high'];

/**
 * Policy decision from the model scores (pure, so it can be tested without
 * the models). [nsfw] holds the four level probabilities; [clip] maps each
 * CLIP label to its probability (they sum to 1).
 *
 * Suggestive is fine (cleavage, swimwear: "low", or "medium" the model isn't
 * sure about); clearly partial exposure or nudity is not. When in doubt the
 * picture is refused, and the user can ask for a manual review.
 */
function verdict({ nsfw, clip }) {
  const byCategory = {};
  for (const [label, category] of CLIP_LABELS) {
    if (category) byCategory[category] = (byCategory[category] || 0) + (clip[label] || 0);
  }
  // Calibrated on two drawings: cleavage (medium 0.52) passes, a large
  // underboob (medium 0.99) does not.
  if (nsfw.high >= 0.5 || nsfw.medium + nsfw.high >= 0.8) {
    return { ok: false, reason: 'sexual', message: 'This picture looks too revealing or sexual.' };
  }
  // Scored apart: a poster with bodies lying in the snow is not gore.
  if ((byCategory.gore || 0) >= 0.6 || (byCategory.corpse || 0) >= 0.7) {
    return { ok: false, reason: 'gore', message: 'This picture looks graphic or gory.' };
  }
  if ((byCategory.self_harm || 0) >= 0.5) {
    return { ok: false, reason: 'self_harm', message: 'This picture can’t be used as a profile photo.' };
  }
  if ((byCategory.hate || 0) >= 0.5) {
    return { ok: false, reason: 'hate', message: 'This picture looks like it shows an extremist symbol.' };
  }
  return { ok: true };
}

// int8 models (about a quarter of fp32 in size, same verdicts in testing).
// ONNX Runtime's memory pools are off: they nearly doubled RAM.
const SESSION = { enableCpuMemArena: false, enableMemPattern: false };
const IDLE_MS = 10 * 60_000;
let loading = null;

/** Loads both models once (in the worker). */
function models() {
  return (loading ??= (async () => {
    const ort = require('onnxruntime-node');
    const { pipeline, env, RawImage } = await import('@huggingface/transformers');
    env.localModelPath = MODELS_DIR;
    env.cacheDir = MODELS_DIR;
    env.allowRemoteModels = process.env.MODELS_DOWNLOAD === '1';
    const [nsfw, clip] = await Promise.all([
      process.env.MODELS_DOWNLOAD === '1' ? null : ort.InferenceSession.create(NSFW_FILE, SESSION),
      pipeline('zero-shot-image-classification', CLIP_MODEL, { dtype: 'q8', session_options: SESSION }),
    ]);
    return { ort, nsfw, clip, RawImage };
  })().catch((e) => { loading = null; throw e; }));
}

// CLIP's normalisation, which the Freepik model was trained with.
const MEAN = [0.48145466, 0.4578275, 0.40821073];
const STD = [0.26862954, 0.26130258, 0.27577711];

/** Freepik level probabilities for a PNG: squash to 448 px, bicubic. */
async function nsfwLevels(ort, session, png) {
  const sharp = require('sharp');
  const size = 448;
  const rgb = await sharp(png).resize(size, size, { fit: 'fill', kernel: 'cubic' })
    .removeAlpha().raw().toBuffer();
  const x = new Float32Array(3 * size * size);
  for (let i = 0; i < size * size; i++) {
    for (let c = 0; c < 3; c++) x[c * size * size + i] = (rgb[i * 3 + c] / 255 - MEAN[c]) / STD[c];
  }
  const out = await session.run({ pixel_values: new ort.Tensor('float32', x, [1, 3, size, size]) });
  const logits = Array.from(out.logits.data);
  const max = Math.max(...logits);
  const e = logits.map((v) => Math.exp(v - max));
  const sum = e.reduce((a, b) => a + b, 0);
  return Object.fromEntries(NSFW_LEVELS.map((l, i) => [l, e[i] / sum]));
}

async function check(png) {
  const { ort, nsfw, clip, RawImage } = await models();
  const image = await RawImage.fromBlob(new Blob([png], { type: 'image/png' }));
  const [levels, c] = await Promise.all([
    nsfwLevels(ort, nsfw, png),
    clip(image, CLIP_LABELS.map(([l]) => l)),
  ]);
  const scores = { nsfw: levels, clip: Object.fromEntries(c.map((r) => [r.label, r.score])) };
  return { ...verdict(scores), scores };
}

let worker = null;
let idle = null;
let seq = 0;
const pending = new Map();

function startWorker() {
  const w = fork(__filename, ['--worker'], { serialization: 'advanced' });
  w.on('message', ({ id, result, error }) => {
    const p = pending.get(id);
    pending.delete(id);
    if (error) p?.reject(new Error(error));
    else p?.resolve(result);
  });
  w.on('exit', () => {
    if (worker === w) worker = null;
    for (const p of pending.values()) p.reject(new Error('picture check stopped'));
    pending.clear();
  });
  return w;
}

/**
 * Reviews an image (a PNG buffer, already decoded and resized by sharp) in
 * the worker. Returns { ok, reason?, message?, scores }.
 */
async function review(png) {
  clearTimeout(idle);
  worker ??= startWorker();
  const id = ++seq;
  try {
    return await new Promise((resolve, reject) => {
      pending.set(id, { resolve, reject });
      worker.send({ id, png });
    });
  } finally {
    clearTimeout(idle);
    idle = setTimeout(() => { if (pending.size === 0) worker?.kill(); }, IDLE_MS);
    idle.unref();
  }
}

if (require.main === module && process.argv.includes('--worker')) {
  process.on('disconnect', () => process.exit(0)); // the API went away
  process.on('message', async ({ id, png }) => {
    try {
      process.send({ id, result: await check(Buffer.from(png)) });
    } catch (e) {
      process.send({ id, error: e.message });
    }
  });
}

module.exports = { verdict, review, check, models, CLIP_LABELS, NSFW_LEVELS, MODELS_DIR };
