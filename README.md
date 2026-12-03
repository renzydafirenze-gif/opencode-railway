# opencode-railway

Repo ini men-deploy **OpenCode** (mode `serve` / web UI) ke **Railway**, supaya bisa dipakai dari browser dan disambungkan ke service **9Router** yang berjalan di project Railway yang sama.

**Tidak ada rahasia apa pun di repo ini.** Semua password/token diisi sebagai *variable* di Railway, bukan di file.

## Cara deploy

1. **Buat service dari repo ini**
   Di Railway, buka project yang sama dengan service 9Router → **Create** → **GitHub Repo** → pilih repo `opencode-railway`.

2. **Isi variable (tab Variables pada service)**
   - `OPENCODE_SERVER_PASSWORD` — **wajib.** Password untuk login web UI OpenCode. Bikin sendiri yang kuat.
   - `REPO_URL` — *opsional.* URL repo project yang mau dikerjakan, misalnya `https://github.com/username/nama-project.git`. Saat pertama start, repo ini di-clone otomatis ke `/workspace`.
   - `GITHUB_TOKEN` — *opsional.* Perlu kalau `REPO_URL` adalah repo private, atau supaya bisa push dari dalam container.

3. **Pasang Volume**
   Dari kanvas project: klik kanan area kosong → **Create Volume** → pilih service ini → mount path `/workspace`.
   Tanpa volume, isi `/workspace` hilang setiap restart/redeploy.

4. **Generate Domain**
   Service → **Settings** → **Networking** → **Generate Domain**. Port mengikuti variable `PORT` yang diberikan Railway (entrypoint menjalankan OpenCode di `$PORT`); bila diminta mengisi target port, pakai port yang sama dengan yang didengar service.

5. **Login**
   Buka domain yang dibuat Railway → login dengan user `opencode` dan password dari variable `OPENCODE_SERVER_PASSWORD`.

6. **Sambungkan ke 9Router**
   - Salin file `opencode.json.example` di repo ini menjadi `opencode.json` di folder project kamu di dalam `/workspace`.
   - Di `baseURL`, ganti `9router` dengan **nama service 9Router yang sebenarnya** bila berbeda (formatnya `http://<nama-service>.railway.internal:20128/v1`).
   - Isi `apiKey` dengan API key dari dashboard 9Router.
   - Ganti ID model placeholder dengan ID model yang tersedia di dashboard 9Router.

## Pengingat

- **Commit & push hasil kerja ke GitHub secara berkala.** Volume adalah satu-satunya penyimpanan persisten; GitHub adalah backup sebenarnya.
- Volume 0.5 GB pada akun Trial cukup untuk satu project kecil–menengah. Jangan taruh file besar (node_modules raksasa, dataset, dsb.) di luar kebutuhan.
- **Update OpenCode = redeploy.** Image dibangun ulang dan mengambil versi terbaru paket npm `opencode-ai`.
