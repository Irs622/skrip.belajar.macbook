# 📚 Study Reminder

> Pengingat belajar harian yang lucu & ga bisa di-skip! 🦉

![macOS](https://img.shields.io/badge/macOS-000000?style=for-the-badge&logo=apple&logoColor=white)
![Shell Script](https://img.shields.io/badge/Shell_Script-121011?style=for-the-badge&logo=gnu-bash&logoColor=white)

## ✨ Fitur

- ⏰ **Otomatis** — Muncul setiap hari jam 8 malam
- 🔁 **Ga bisa kabur** — Klik "Ntar Dulu" → muncul lagi tiap 2 menit
- 😤 **Pesan makin galak** — Tiap ditolak, pesannya makin ngambek
- 🎲 **Pesan random** — 8+ variasi pesan lucu biar ga bosen
- 🔊 **Suara notifikasi** — "Tring!" setiap muncul
- 🚫 **Bypass Do Not Disturb** — Tetap muncul di Focus mode
- 🎉 **Ucapan semangat** — Dapat motivasi setelah klik "Gas Belajar"

## 🚀 Instalasi

Buka **Terminal** dan jalankan:

```bash
bash install_study_reminder.sh
```

Selesai! Reminder akan aktif otomatis setiap jam 8 malam 🌙

## 📸 Preview

| Pop-up Pertama | Kalau Ditolak 😤 | Siap Belajar 🎉 |
|---|---|---|
| Pesan lucu random | Makin galak tiap 2 menit | Ucapan semangat! |

## 🛠️ Perintah

```bash
# Matikan reminder
launchctl unload ~/Library/LaunchAgents/com.user.studyreminder.plist

# Nyalakan lagi
launchctl load ~/Library/LaunchAgents/com.user.studyreminder.plist

# Test manual
bash ~/scripts/study_reminder.sh
```

## 📂 Struktur

```
study-reminder/
├── install_study_reminder.sh   # Installer (1 command setup)
├── study_reminder.sh           # Script utama
└── README.md                   # Dokumentasi
```

## 💜 Credits

Dibuat dengan ❤️ untuk membantu kamu konsisten belajar setiap hari!

> *"Belajar adalah investasi terbaik yang bisa kamu berikan untuk dirimu sendiri."*
