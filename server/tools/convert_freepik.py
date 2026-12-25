# Converts Freepik/nsfw_image_detector (MIT, timm EVA02) to ONNX + int8 for
# moderation.js. Needs: torch (CPU), timm, onnx, onnxruntime, safetensors,
# huggingface_hub, pillow. Usage: python convert_freepik.py OUT_DIR IMAGE...
# then upload OUT_DIR/model_quantized.onnx to
# models/Freepik/nsfw_image_detector/ on the server.
import sys, torch, timm, numpy as np, onnxruntime as ort
timm.layers.set_fused_attn(False)  # plain attention exports cleanly
from huggingface_hub import hf_hub_download
from safetensors.torch import load_file
from onnxruntime.quantization import quantize_dynamic, QuantType
from PIL import Image
out = sys.argv[1]
w = load_file(hf_hub_download("Freepik/nsfw_image_detector", "model.safetensors"))
w = {k.removeprefix("timm_model."): v for k, v in w.items()}
m = timm.create_model("eva02_base_patch14_448.mim_in22k_ft_in22k_in1k", pretrained=False, num_classes=4)
missing, unexpected = m.load_state_dict(w, strict=False); print("missing", missing[:5], "unexpected", unexpected[:5])
m.eval()
MEAN, STD = np.array([0.48145466, 0.4578275, 0.40821073]), np.array([0.26862954, 0.26130258, 0.27577711])
def prep(path):  # squash to 448, bicubic, CLIP norm
    a = np.asarray(Image.open(path).convert("RGB").resize((448, 448), Image.BICUBIC), dtype=np.float32) / 255
    return ((a - MEAN) / STD).transpose(2, 0, 1)[None].astype(np.float32)
x = torch.from_numpy(prep(sys.argv[2]))
torch.onnx.export(m, x, f"{out}/model.onnx", input_names=["pixel_values"], output_names=["logits"], opset_version=17, dynamo=False)
# MatMul/Gemm only: ConvInteger is missing from onnxruntime-node 1.21.
quantize_dynamic(f"{out}/model.onnx", f"{out}/model_quantized.onnx", weight_type=QuantType.QInt8,
                 op_types_to_quantize=["MatMul", "Gemm"])
labels = ["neutral", "low", "medium", "high"]
for p in sys.argv[2:]:
    xi = prep(p)
    with torch.no_grad(): t = torch.softmax(m(torch.from_numpy(xi)), -1)[0].numpy()
    res = [p.split("/")[-1]] + [f"torch {np.round(t, 3)}"]
    for f in ["model.onnx", "model_quantized.onnx"]:
        o = ort.InferenceSession(f"{out}/{f}").run(None, {"pixel_values": xi})[0][0]
        e = np.exp(o - o.max()); res.append(f"{f.split('.')[0][-9:]} {np.round(e / e.sum(), 3)}")
    print(" | ".join(res))
