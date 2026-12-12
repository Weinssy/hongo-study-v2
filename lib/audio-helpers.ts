// Helper murni untuk resolusi berkas audio pelafalan (tanpa dependensi DOM).

export function resolveAudioFile(
  textOrReading: string | null | undefined,
  manifest: Readonly<Record<string, string>>,
  fallbackKey?: string | null,
): string | null {
  const key = (textOrReading ?? "").trim();
  if (key && manifest[key]) {
    return manifest[key];
  }
  const fb = (fallbackKey ?? "").trim();
  return fb ? fb : null;
}

export function audioPublicPath(fileName: string): string {
  const trimmed = fileName.trim();
  if (trimmed.startsWith("/audio/")) return trimmed;
  return `/audio/${trimmed.replace(/^\/+/, "")}`;
}
