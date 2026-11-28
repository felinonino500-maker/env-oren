# env-oren

Utilitas Bash sederhana untuk menyimpan environment variable di Linux, memuatnya ke shell, membuat `.env`/`.env.sample`, dan memasang utilitas melalui `curl`.

## Instalasi cepat

```bash
curl -fsSL https://raw.githubusercontent.com/felinonino500-maker/env-oren/main/install.sh | bash
```

Installer menempatkan perintah di `~/.local/bin/env-oren`, menyimpan nilai di `~/.config/env-oren/.env` dengan permission `600`, dan menambahkan pemuatan otomatis ke `~/.bashrc`. Periksa `~/.local/bin` sudah ada di `PATH`; setelah instalasi buka shell baru atau jalankan `source ~/.bashrc`.

## Menyimpan dan menggunakan variable

```bash
env-oren set API_TOKEN 'nilai rahasia'
source ~/.config/env-oren/.env
printf '%s\n' "$API_TOKEN"
```

Perintah `set` menulis dengan escaping Bash agar spasi dan karakter khusus tetap utuh. Jangan memasukkan `.env` yang berisi rahasia ke Git.

## Membuat file `.env` dan `.env.sample`

Dari direktori proyek:

```bash
env-oren init API_URL API_TOKEN DEBUG
```

Perintah membuat dua file hanya jika keduanya belum ada. Isi nilai sebenarnya di `.env`; `.env.sample` menjadi template kosong untuk dibagikan.

Contoh pemuatan manual dari file tertentu:

```bash
set -a
. ./.env
set +a
```

## Keamanan dan batasan

- File konfigurasi global dibatasi permission `600`.
- Installer mengambil skrip dari repo publik ini; tinjau `install.sh` sebelum menjalankan bila diperlukan.
- Hindari `set -x` saat menangani rahasia.
- `.env` proyek hanya template; perintah `init` tidak mengubah atau menimpa file yang sudah ada.
- Sintaks pemuatan otomatis memakai Bash; pengguna shell lain dapat memakai `env-oren load` atau mengonfigurasi pemuatan sendiri.

## Lisensi

MIT — lihat [LICENSE](LICENSE).
