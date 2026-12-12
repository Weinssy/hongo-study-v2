"use client";

import { useEffect, useState, type FormEvent } from "react";
import Link from "next/link";
import { useRouter } from "next/navigation";
import { useAuth } from "@/lib/auth";
import { parseOAuthCallbackError, sanitizeNextPath } from "@/lib/auth-helpers";

type Mode = "masuk" | "daftar";

export default function MasukForm() {
  const { user, loading, supabaseReady, signInWithGoogle, signIn, signUp } = useAuth();
  const router = useRouter();
  const [mode, setMode] = useState<Mode>("masuk");
  const [displayName, setDisplayName] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [showPassword, setShowPassword] = useState(false);
  const [busy, setBusy] = useState(false);
  const [googleBusy, setGoogleBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const [notice, setNotice] = useState<string | null>(null);

  useEffect(() => {
    if (typeof window === "undefined") return;
    const oauthErr =
      parseOAuthCallbackError(window.location.search) ??
      parseOAuthCallbackError(window.location.hash);
    if (oauthErr) {
      setError(oauthErr);
    }
  }, []);

  useEffect(() => {
    if (loading || !user || typeof window === "undefined") return;
    const nextParam = new URLSearchParams(window.location.search).get("next");
    router.replace(sanitizeNextPath(nextParam));
  }, [loading, user, router]);

  async function handleGoogleLogin() {
    setGoogleBusy(true);
    setError(null);
    setNotice(null);
    try {
      const nextParam =
        typeof window !== "undefined"
          ? new URLSearchParams(window.location.search).get("next")
          : null;
      const { error: err } = await signInWithGoogle(sanitizeNextPath(nextParam));
      if (err) {
        setError(`Login dengan Google gagal: ${err}`);
        setGoogleBusy(false);
      }
    } catch {
      setError("Tidak dapat membuka halaman login Google. Coba lagi sesaat lagi.");
      setGoogleBusy(false);
    }
  }

  if (!supabaseReady) {
    return (
      <>
        <section className="workspace-aura aura-surface">
          <div className="workspace-aura-inner">
            <h1>Login belum aktif</h1>
            <p className="page-lead">
              Project Supabase belum terhubung ke situs ini (kunci akses belum
              dipasang), jadi pendaftaran dan login belum bisa dipakai.
            </p>
          </div>
        </section>
        <div className="page-shell">
          <div className="panel auth-panel">
            <p>
              Mode tamu tetap jalan penuh: semua kartu bisa dilihat dan sesi
              belajar tersimpan di perangkat ini.
            </p>
            <div className="session-actions">
              <Link href="/belajar" className="btn btn-primary">
                Buka sesi belajar sebagai tamu
              </Link>
            </div>
          </div>
        </div>
      </>
    );
  }

  async function handleSubmit(event: FormEvent) {
    event.preventDefault();
    setBusy(true);
    setError(null);
    setNotice(null);
    try {
      if (mode === "masuk") {
        const { error: err } = await signIn(email.trim(), password);
        if (err) {
          setError(`Tidak bisa masuk: ${err}`);
          return;
        }
        router.push("/belajar");
      } else {
        const { error: err, needsEmailConfirmation } = await signUp(
          email.trim(),
          password,
          displayName.trim(),
        );
        if (err) {
          setError(`Tidak bisa mendaftar: ${err}`);
          return;
        }
        if (needsEmailConfirmation) {
          setNotice(
            "Pendaftaran diterima. Project ini meminta konfirmasi email: buka kotak masukmu, klik tautan konfirmasi, lalu masuk di sini.",
          );
          setMode("masuk");
        } else {
          router.push("/belajar");
        }
      }
    } finally {
      setBusy(false);
    }
  }

  return (
    <>
      <section className="workspace-aura aura-surface">
        <div className="workspace-aura-inner">
          <h1>{mode === "masuk" ? "Masuk" : "Daftar akun"}</h1>
          <p className="page-lead">
            {mode === "masuk"
              ? "Masuk supaya progres belajarmu tersimpan ke akun dan bisa dibuka dari perangkat lain."
              : "Akun dipakai untuk menyimpan progres SRS per kartu. Tanpa akun pun kamu tetap bisa belajar sebagai tamu."}
          </p>
        </div>
      </section>

      <div className="page-shell">
        <div className="panel auth-panel">
          <div className="oauth-section">
            <button
              type="button"
              className="btn btn-primary btn-block btn-oauth"
              onClick={() => void handleGoogleLogin()}
              disabled={busy || googleBusy}
            >
              <svg
                width="18"
                height="18"
                viewBox="0 0 24 24"
                aria-hidden="true"
                focusable="false"
              >
                <path
                  fill="currentColor"
                  d="M21.35 11.1h-9.18v2.92h5.27c-.23 1.49-1.73 4.37-5.27 4.37-3.17 0-5.76-2.63-5.76-5.87s2.59-5.87 5.76-5.87c1.81 0 3.02.77 3.71 1.43l2.53-2.44C16.79 4.13 14.69 3.2 12.17 3.2 7.1 3.2 3 7.3 3 12.52s4.1 9.32 9.17 9.32c5.3 0 8.81-3.72 8.81-8.97 0-.6-.06-1.06-.16-1.77Z"
                />
              </svg>
              <span>
                {googleBusy ? "Mengarahkan ke Google…" : "Lanjutkan dengan Google"}
              </span>
            </button>
            <p className="field-hint">
              Disarankan: masuk instan tanpa menunggu email konfirmasi.
            </p>
          </div>

          <div className="auth-divider" role="separator">
            <span>atau gunakan email dan kata sandi</span>
          </div>

          <div className="mode-switch" role="group" aria-label="Pilih mode autentikasi email">
          <button
            type="button"
            className={mode === "masuk" ? "mode-btn active" : "mode-btn"}
            aria-pressed={mode === "masuk"}
            onClick={() => {
              setMode("masuk");
              setError(null);
            }}
          >
            Masuk
          </button>
          <button
            type="button"
            className={mode === "daftar" ? "mode-btn active" : "mode-btn"}
            aria-pressed={mode === "daftar"}
            onClick={() => {
              setMode("daftar");
              setError(null);
            }}
          >
            Daftar
          </button>
        </div>

        <form onSubmit={handleSubmit} className="stack-form">
          {mode === "daftar" ? (
            <div className="field">
              <label htmlFor="displayName">Nama tampilan</label>
              <input
                id="displayName"
                name="displayName"
                type="text"
                autoComplete="name"
                value={displayName}
                onChange={(e) => setDisplayName(e.target.value)}
                placeholder="Nama kamu"
              />
            </div>
          ) : null}

          <div className="field">
            <label htmlFor="email">Email</label>
            <span id="email-hint" className="field-hint">
              Gunakan format email yang aktif, mis. nama@contoh.id.
            </span>
            <input
              id="email"
              name="email"
              type="email"
              autoComplete="email"
              autoCorrect="off"
              autoCapitalize="none"
              spellCheck={false}
              aria-describedby="email-hint"
              required
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              placeholder="nama@contoh.id"
            />
          </div>

          <div className="field">
            <label htmlFor="password">Kata sandi</label>
            <span id="password-hint" className="field-hint">
              Minimal 6 karakter.
            </span>
            <div className="password-wrap">
              <input
                id="password"
                name="password"
                type={showPassword ? "text" : "password"}
                autoComplete={mode === "masuk" ? "current-password" : "new-password"}
                aria-describedby="password-hint"
                required
                minLength={6}
                value={password}
                onChange={(e) => setPassword(e.target.value)}
              />
              <button
                type="button"
                className="btn"
                aria-pressed={showPassword}
                aria-label={showPassword ? "Sembunyikan kata sandi" : "Tampilkan kata sandi"}
                onClick={() => setShowPassword((prev) => !prev)}
              >
                {showPassword ? "Tutup" : "Lihat"}
              </button>
            </div>
          </div>

          {error ? (
            <p className="form-error" role="alert">
              <span aria-hidden="true">✕</span>
              <span>{error}</span>
            </p>
          ) : null}

          {notice ? (
            <p className="form-notice" role="status">
              <span aria-hidden="true">✓</span>
              <span>{notice}</span>
            </p>
          ) : null}

          <button
            type="submit"
            className="btn btn-block"
            disabled={busy || googleBusy}
          >
            {busy ? "Memproses…" : mode === "masuk" ? "Masuk dengan email" : "Buat akun dengan email"}
          </button>
        </form>
        </div>
      </div>
    </>
  );
}
