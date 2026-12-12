// Tes logika autentikasi Google OAuth v2.1 (murni, tanpa browser/jaringan):
// sanitasi open-redirect, pembentukan redirectTo callback, dan pemetaan error batal/gagal.
import assert from "node:assert/strict";
import {
  buildOAuthRedirectUrl,
  parseOAuthCallbackError,
  sanitizeNextPath,
} from "../lib/auth-helpers.ts";

let checks = 0;
function ok(cond: boolean, msg: string) {
  assert.ok(cond, msg);
  checks++;
}
function eq<T>(actual: T, expected: T, msg: string) {
  assert.equal(actual, expected, `${msg} (dapat ${String(actual)}, mau ${String(expected)})`);
  checks++;
}

// --- sanitizeNextPath ---
eq(sanitizeNextPath(undefined), "/belajar", "undefined jatuh ke /belajar");
eq(sanitizeNextPath(null), "/belajar", "null jatuh ke /belajar");
eq(sanitizeNextPath(""), "/belajar", "kosong jatuh ke /belajar");
eq(sanitizeNextPath("/dashboard"), "/dashboard", "path relatif valid dipertahankan");
eq(sanitizeNextPath("/kartu?tema=waktu"), "/kartu?tema=waktu", "path dengan query valid dipertahankan");
eq(sanitizeNextPath("//evil.example"), "/belajar", "protocol-relative URL ditolak (anti open-redirect)");
eq(sanitizeNextPath("https://evil.example/phish"), "/belajar", "URL absolut eksternal ditolak");
eq(sanitizeNextPath("javascript:alert(1)"), "/belajar", "skema javascript ditolak");
eq(sanitizeNextPath("/\\evil.example"), "/belajar", "backslash redirect ditolak");

// --- buildOAuthRedirectUrl ---
eq(
  buildOAuthRedirectUrl("https://hongo-study-v2.vercel.app"),
  "https://hongo-study-v2.vercel.app/masuk?next=%2Fbelajar",
  "callback default mengarah ke /masuk?next=/belajar",
);
eq(
  buildOAuthRedirectUrl("http://localhost:3000/", "/dashboard"),
  "http://localhost:3000/masuk?next=%2Fdashboard",
  "trailing slash origin dirapikan dan next path dipertahankan",
);
eq(
  buildOAuthRedirectUrl("https://hongo-study-v2.vercel.app", "https://evil.example"),
  "https://hongo-study-v2.vercel.app/masuk?next=%2Fbelajar",
  "next path berbahaya disanitasi sebelum dipasang ke redirectTo",
);

// --- parseOAuthCallbackError ---
eq(parseOAuthCallbackError(""), null, "tanpa query menghasilkan null");
eq(parseOAuthCallbackError("?next=%2Fbelajar"), null, "tanpa error menghasilkan null");

const cancelled = parseOAuthCallbackError("?error=access_denied&error_description=User+denied+access");
ok(cancelled !== null && /dibatalkan/i.test(cancelled), "access_denied menghasilkan pesan pembatalan ramah");

const generic = parseOAuthCallbackError("?error=server_error&error_description=Provider+unavailable");
ok(
  generic !== null && generic.includes("Provider unavailable"),
  "error generik menampilkan keterangan yang jelas",
);

const hashErr = parseOAuthCallbackError("#error=access_denied");
ok(hashErr !== null && /dibatalkan/i.test(hashErr), "error dari URL hash juga terbaca");

console.log(`PASS: ${checks} kelompok assertion lolos (helper Google OAuth)`);
