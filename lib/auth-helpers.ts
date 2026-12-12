// Helper autentikasi murni (tanpa dependensi browser/jaringan) untuk Google OAuth.

const DEFAULT_NEXT = "/belajar";

export function sanitizeNextPath(
  nextPath: string | null | undefined,
  fallback = DEFAULT_NEXT,
): string {
  if (!nextPath) return fallback;
  const trimmed = nextPath.trim();
  if (!trimmed.startsWith("/")) return fallback;
  if (trimmed.startsWith("//") || trimmed.startsWith("/\\")) return fallback;
  return trimmed;
}

export function buildOAuthRedirectUrl(
  origin: string,
  nextPath?: string | null,
): string {
  const cleanOrigin = origin.replace(/\/+$/, "");
  const safeNext = sanitizeNextPath(nextPath);
  const params = new URLSearchParams({ next: safeNext });
  return `${cleanOrigin}/masuk?${params.toString()}`;
}

export function parseOAuthCallbackError(
  searchOrHash: string | URLSearchParams,
): string | null {
  const params =
    searchOrHash instanceof URLSearchParams
      ? searchOrHash
      : new URLSearchParams(searchOrHash.replace(/^[?#]/, ""));

  const errorCode = params.get("error");
  const description = params.get("error_description");
  if (!errorCode && !description) return null;

  if (errorCode === "access_denied") {
    return "Login dengan Google dibatalkan. Kamu tetap bisa mencoba lagi atau belajar dalam mode tamu.";
  }

  const detail = description?.trim() || errorCode?.trim() || "terjadi kesalahan autentikasi";
  return `Login dengan Google tidak berhasil: ${detail}.`;
}
