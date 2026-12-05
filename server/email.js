// The verification email. Table layout and inline styles only: that is what
// mail clients (Gmail, Outlook, Apple Mail) render reliably. The logo is an
// inline attachment (cid:logo), so it shows without loading remote images.
const { formatCode } = require('./verify');

const esc = (s) => String(s).replace(/[&<>"']/g, (c) => (
  { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));

function verificationEmail({ name, code, appUrl, minutes = 15 }) {
  const shown = formatCode(code);
  const link = `${appUrl.replace(/\/$/, '')}/#/verify-email?code=${code}`;
  const hello = name ? `Hi ${esc(name)},` : 'Hi,';
  const subject = `${shown} is your NextCue code`;
  const text = [
    name ? `Hi ${name},` : 'Hi,',
    '',
    `Your NextCue verification code is: ${shown}`,
    '',
    `Type it into the app, or open: ${link}`,
    `It expires in ${minutes} minutes.`,
    '',
    "If you didn't create a NextCue account, you can ignore this email.",
  ].join('\n');
  const html = `<!doctype html>
<html lang="en"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="color-scheme" content="light dark"><title>${esc(subject)}</title></head>
<body style="margin:0;padding:0;background:#eef0f3;">
<div style="display:none;max-height:0;overflow:hidden;">Your code is ${shown}. It expires in ${minutes} minutes.</div>
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:#eef0f3;">
<tr><td align="center" style="padding:32px 12px;">
  <table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="max-width:480px;background:#ffffff;border-radius:16px;overflow:hidden;font-family:-apple-system,'Segoe UI',Roboto,Helvetica,Arial,sans-serif;">
    <tr><td align="center" style="background:#333c43;padding:28px 24px 24px;">
      <img src="cid:logo" width="64" height="64" alt="NextCue" style="display:block;border:0;border-radius:14px;">
      <div style="color:#ffffff;font-size:22px;font-weight:700;letter-spacing:.2px;padding-top:12px;">NextCue</div>
    </td></tr>
    <tr><td style="padding:28px 28px 8px;color:#1c2126;font-size:16px;line-height:24px;">
      <p style="margin:0 0 12px;">${hello}</p>
      <p style="margin:0;">Enter this code in NextCue to confirm your email address:</p>
    </td></tr>
    <tr><td align="center" style="padding:16px 28px;">
      <div style="display:inline-block;background:#f3f1fb;border:1px solid #d9d2f3;border-radius:12px;padding:16px 26px;font-family:'SFMono-Regular',Consolas,'Liberation Mono',Menlo,monospace;font-size:32px;line-height:38px;font-weight:700;letter-spacing:4px;color:#5b2a9d;">${shown}</div>
    </td></tr>
    <tr><td align="center" style="padding:8px 28px 4px;">
      <a href="${esc(link)}" style="display:inline-block;background:#3d7fe0;color:#ffffff;text-decoration:none;font-size:15px;font-weight:700;border-radius:999px;padding:13px 28px;">Open NextCue and confirm</a>
    </td></tr>
    <tr><td style="padding:16px 28px 28px;color:#5a646e;font-size:13px;line-height:20px;">
      <p style="margin:0 0 8px;">The code expires in ${minutes} minutes and works once.</p>
      <p style="margin:0;">If you didn't create a NextCue account, you can ignore this email. Nobody can use your address without this code.</p>
    </td></tr>
  </table>
  <div style="max-width:480px;color:#8a939c;font:12px/18px -apple-system,'Segoe UI',Roboto,Arial,sans-serif;padding:14px 8px 0;">NextCue - TV and Movie Tracker</div>
</td></tr></table>
</body></html>`;
  return { subject, text, html };
}

module.exports = { verificationEmail };
