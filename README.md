# env-oren

Linux, tapi variabel lingkungannya sudah punya laci sendiri. `env-oren` bantu nyimpen environment variable, bikin `.env` dan `.env.sample`, lalu memasang semuanya lewat `curl`. Tidak perlu ritual menari mengelilingi terminal.

## Pasang dulu, baru gas

```bash
curl -fsSL https://raw.githubusercontent.com/felinonino500-maker/env-oren/main/install.sh | bash
```

Installer menaruh perintah di `~/.local/bin/env-oren`, menyimpan nilai di `~/.config/env-oren/.env` dengan permission `600`, dan memasang pemuatan otomatis ke `~/.bashrc`. Cek bahwa `~/.local/bin` ada di `PATH`; setelah instalasi, buka shell baru atau jalankan `source ~/.bashrc`. Kalau belum masuk `PATH`, terminalnya bukan ngambek—dia cuma belum kenalan.

## Simpan variable, jangan ditulis di telapak tangan

```bash
env-oren set API_TOKEN 'nilai rahasia'
source ~/.config/env-oren/.env
printf '%s\n' "$API_TOKEN"
```

`set` menulis nilai dengan escaping Bash, jadi spasi dan karakter khusus tetap ikut tinggal, bukan kabur naik angkot. Jangan unggah `.env` yang berisi rahasia ke Git. Rahasia itu rahasia, bukan konten behind-the-scenes.

## Bikin `.env` dan kembarannya yang sopan

Dari direktori proyek:

```bash
env-oren init API_URL API_TOKEN DEBUG
```

Perintah ini membuat `.env` dan `.env.sample`, tapi cuma kalau keduanya belum ada. Isi nilai sungguhan di `.env`; `.env.sample` jadi template kosong yang aman dibagikan. File lama tidak ditimpa—env-oren bukan tukang renovasi paksa.

Kalau mau memuat `.env` proyek secara manual:

```bash
set -a
. ./.env
set +a
```

## Catatan keselamatan sebelum roket diluncurkan

- File konfigurasi global dibatasi permission `600`.
- Installer mengambil skrip dari repo publik ini. Kalau mau inspeksi dulu sebelum menjalankan, silakan—paranoia yang sehat itu fitur.
- Hindari `set -x` saat mengurus rahasia; jangan sampai token tampil sebagai bintang tamu di log.
- `.env` proyek tidak ditimpa oleh perintah `init`.
- Pemuatan otomatis dikonfigurasi untuk Bash. Pengguna shell lain bisa memakai `env-oren load` atau mengatur pemuatan sendiri.

## Lisensi

MIT — lihat [LICENSE](LICENSE). Bebas dipakai, tapi jangan menyalahkan bulan kalau terminal sedang salah ketik.
