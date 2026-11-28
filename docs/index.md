---
title: env-oren — variabel liar, kucing siaga
---

# Selamat datang di `env-oren`

## Gudang variabel Linux yang dijaga kucing operator terminal

Pernah punya environment variable yang kabur dari terminal, sembunyi di balik kulkas, lalu minta jadi astronot? Kami juga tidak. Tapi sekarang ada `env-oren`: skrip Linux kecil buat menyimpan variable, bikin `.env` dan `.env.sample`, serta memasang dirinya dengan `curl`. Karena bahkan variable butuh rumah.

![Foto sinematik kucing oren sungguhan berjaga di samping terminal retro dalam bengkel bercahaya hangat]({{ site.baseurl }}/images/oren-terminal-cat.png)

> **Peringatan ilmiah:** Kucing di foto tidak benar-benar mengerti Bash. Ia hanya terlihat sangat yakin, dengan pencahayaan film 35 mm.

## Apa yang dikerjakan si oren?

- Menyimpan variable di `~/.config/env-oren/.env`.
- Membantu membuat `.env` dan `.env.sample` di folder proyek.
- Memasang utilitas lewat `curl`, tanpa meminta pisang sebagai biaya admin.

### Pasang si oren

```bash
curl -fsSL https://raw.githubusercontent.com/felinonino500-maker/env-oren/main/install.sh | bash
```

Buka shell baru, atau panggil `source ~/.bashrc` supaya terminal sadar bahwa ada penghuni baru.

### Masukkan variable ke kandang yang aman

```bash
env-oren set API_TOKEN 'rahasia-jangan-dibaca-kucing'
source ~/.config/env-oren/.env
```

File konfigurasi global diberi permission `600`. Meski begitu, jangan commit file `.env` berisi rahasia ke Git. Kucing bisa menjaga folder, tapi dia tidak bisa menjaga kebocoran kredensial. Dia bahkan tidak punya NDA.

## Saat `.env` bertemu penguin kantor

```bash
env-oren init API_URL API_TOKEN DEBUG
```

Perintah ini membuat `.env` dan `.env.sample` kalau belum ada. Masukkan nilai sungguhan ke `.env`; bagikan template kosongnya lewat `.env.sample`. File lama tidak akan ditimpa—kucing saja sudah bingung melihat tumpukan kertas itu.

![Foto sinematik kucing oren menginspeksi tumpukan berkas kosong di meja bengkel]({{ site.baseurl }}/images/env-file-penguin.png)

## Instalasi: roket pisang mode `curl`

```bash
curl -fsSL https://raw.githubusercontent.com/felinonino500-maker/env-oren/main/install.sh | bash
```

Ya, ini memang perintah yang sama. Roketnya juga sama. Bedanya cuma sudut pandang.

![Foto sinematik kucing oren mengawasi roket mainan berbentuk pisang di atas meja terminal]({{ site.baseurl }}/images/curl-banana-rocket.png)

## Hukum alam env-oren

1. Jangan menyimpan rahasia di repo publik.
2. Jangan jalankan `set -x` saat mengurus token, kecuali token ingin terkenal.
3. Otomatisasi pemuatan dikonfigurasi untuk Bash.
4. Semua kucing tetap menjadi konsultan independen yang tidak dibayar.

## Tautan berguna

- [Lihat source code di GitHub](https://github.com/felinonino500-maker/env-oren)
- [Baca README](https://github.com/felinonino500-maker/env-oren#readme)
- [Tonton video di YouTube](https://youtu.be/hxtStF8QWhM?si=ckOlD5zrIfn-U8sz)
- [Laporkan bug atau tingkah laku penguin](https://github.com/felinonino500-maker/env-oren/issues)

---

Dibuat dengan Bash, sedikit akal sehat, dan imajinasi yang seharusnya sedang tidur siang.

<style>
pre.env-oren-code {
  position: relative;
  padding-top: 2.8rem;
}
.env-oren-copy {
  position: absolute;
  top: .5rem;
  right: .5rem;
  border: 1px solid #d97706;
  border-radius: .4rem;
  padding: .3rem .65rem;
  background: #fff7ed;
  color: #9a3412;
  font: 600 .8rem/1.2 system-ui, sans-serif;
  cursor: pointer;
}
.env-oren-copy:hover { background: #ffedd5; }
.env-oren-copy:focus-visible { outline: 2px solid #ea580c; outline-offset: 2px; }
</style>

<script>
document.addEventListener('DOMContentLoaded', function () {
  document.querySelectorAll('pre').forEach(function (block) {
    var code = block.querySelector('code');
    if (!code) return;
    block.classList.add('env-oren-code');
    var button = document.createElement('button');
    button.type = 'button';
    button.className = 'env-oren-copy';
    button.textContent = 'Copy';
    button.setAttribute('aria-label', 'Salin kode ke clipboard');
    button.addEventListener('click', async function () {
      var text = code.textContent.replace(/\n$/, '');
      try {
        await navigator.clipboard.writeText(text);
        button.textContent = 'Tersalin!';
      } catch (error) {
        button.textContent = 'Gagal menyalin';
      }
      window.setTimeout(function () { button.textContent = 'Copy'; }, 1600);
    });
    block.appendChild(button);
  });
});
</script>
