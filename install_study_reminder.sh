#!/bin/bash

# ╔═══════════════════════════════════════════════════╗
# ║   📚 STUDY REMINDER INSTALLER                     ║
# ║   Pengingat Belajar Harian - Jam 8 Malam          ║
# ║   Dibuat dengan ❤️                                ║
# ╚═══════════════════════════════════════════════════╝

set -e

SCRIPT_DIR="$HOME/scripts"
SCRIPT_FILE="$SCRIPT_DIR/study_reminder.sh"
PLIST_FILE="$HOME/Library/LaunchAgents/com.user.studyreminder.plist"

echo ""
echo "╔═══════════════════════════════════════════╗"
echo "║  📚 Study Reminder - Installer            ║"
echo "║  Pengingat Belajar Jam 8 Malam            ║"
echo "╚═══════════════════════════════════════════╝"
echo ""

# ── Buat folder ──
echo "📁 Membuat folder scripts..."
mkdir -p "$SCRIPT_DIR"

# ── Buat script reminder ──
echo "📝 Membuat script reminder..."
cat > "$SCRIPT_FILE" << 'REMINDER_SCRIPT'
#!/bin/bash
# Study Reminder - Pengingat Belajar Harian
# Pop-up alert lucu yang TERUS muncul tiap 2 menit sampai klik "Gas Belajar"

MESSAGES=(
    "Heyy jangan rebahan mulu! 😴 Buka buku sekarang yuk~ Otak kamu butuh asupan ilmu nih! 🧠✨"
    "Woi bangun! 🐔 Jam 8 malam = jam belajar! Masa mau kalah sama si kucing yang aja rajin jilatin bulu? 🐱📚"
    "Psst.. otakmu bisik-bisik: \"Aku laperr ilmu...\" 🧠💭 Yuk kasih makan dia sekarang! 📖🍕"
    "Halo bestie! 🌟 Ini reminder dari dirimu di masa depan yang sukses. Katanya: BELAJAR SEKARANG! 🚀"
    "Rebahan boleh, tapi 5 menit aja ya~ ⏳ Sekarang waktunya jadi versi terbaik diri kamu! 💪✨"
    "Netflix bisa pause, tapi ilmu ga bisa nunggu~ 🎬❌ Ayo belajar dulu 30 menit! 📚💜"
    "Plot twist: kamu ternyata jenius! 🤯 Tapi cuma kalau belajar. Yuk buktiin sekarang! 🏆"
    "Si burung hantu bilang: Whooo belum belajar jam segini?! 🦉 Ayo buka catatan! 📝"
)

NAGS=(
    "Yaelahh masih ntar dulu?! 😤 Ini udah ke-%d kalinya aku ngingetin!"
    "HELLOOO?! 📢 Kamu udah nolak %d kali! Buku kamu nangis tuh di pojokan 😢📚"
    "Aku ga bakal berhenti sampai kamu belajar! 😈 Ini pengingat ke-%d btw~"
    "Kamu pikir bisa kabur? NOPE! 🙅 Pengingat ke-%d, ayo belajar sekarang!"
    "Duh keras kepala banget sih 🗿 Ini udah %d kali loh! BELAJAR YUKK!"
)

TITLES=(
    "⏰ Eits, Udah Jam 8 Malam!"
    "📚 Waktunya Belajar, Bestie!"
    "🦉 Si Burung Hantu Ngingetin Nih!"
    "🧠 Otak Kamu Manggil!"
    "🌙 Malam + Belajar = Combo Terbaik!"
)

NAG_TITLES=(
    "😤 Masih Belum Belajar?!"
    "🔥 AYO BELAJAR SEKARANG!"
    "😈 Ga Bisa Kabur!"
    "📢 PENGINGAT DARURAT!"
    "🚨 ALERT: BELUM BELAJAR!"
)

ATTEMPT=0

while true; do
    ATTEMPT=$((ATTEMPT + 1))
    afplay /System/Library/Sounds/Glass.aiff &

    if [ $ATTEMPT -eq 1 ]; then
        MSG=${MESSAGES[$RANDOM % ${#MESSAGES[@]}]}
        TITLE=${TITLES[$RANDOM % ${#TITLES[@]}]}
    else
        NAG=${NAGS[$RANDOM % ${#NAGS[@]}]}
        MSG=$(printf "$NAG" $ATTEMPT)
        TITLE=${NAG_TITLES[$RANDOM % ${#NAG_TITLES[@]}]}
    fi

    RESULT=$(osascript -e "display alert \"$TITLE\" message \"$MSG\" buttons {\"Ntar Dulu 😅\", \"Oke Gas Belajar! 🚀\"} default button 2 cancel button 1" 2>&1)

    if echo "$RESULT" | grep -q "Gas Belajar"; then
        afplay /System/Library/Sounds/Hero.aiff &
        osascript -e 'display alert "🎉 YESSS, GITU DONG!" message "Selamat belajar! Kamu pasti bisa! 💪📚✨\nSemangat ya, konsistensi adalah kunci! 🔑" buttons {"Lets Go! 🔥"} default button 1'
        break
    else
        sleep 120
    fi
done
REMINDER_SCRIPT

chmod +x "$SCRIPT_FILE"

# ── Buat LaunchAgent ──
echo "⚙️  Mengatur jadwal jam 8 malam..."

# Unload dulu kalau sudah ada
launchctl unload "$PLIST_FILE" 2>/dev/null || true

cat > "$PLIST_FILE" << PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>com.user.studyreminder</string>
    <key>ProgramArguments</key>
    <array>
        <string>/bin/bash</string>
        <string>${HOME}/scripts/study_reminder.sh</string>
    </array>
    <key>StartCalendarInterval</key>
    <dict>
        <key>Hour</key>
        <integer>20</integer>
        <key>Minute</key>
        <integer>0</integer>
    </dict>
    <key>StandardOutPath</key>
    <string>${HOME}/scripts/study_reminder.log</string>
    <key>StandardErrorPath</key>
    <string>${HOME}/scripts/study_reminder.log</string>
</dict>
</plist>
PLIST

# ── Aktifkan ──
echo "🚀 Mengaktifkan reminder..."
launchctl load "$PLIST_FILE"

echo ""
echo "╔═══════════════════════════════════════════╗"
echo "║  ✅ INSTALASI BERHASIL!                   ║"
echo "╠═══════════════════════════════════════════╣"
echo "║  📅 Jadwal  : Setiap hari jam 20:00       ║"
echo "║  🔁 Snooze  : Muncul lagi tiap 2 menit   ║"
echo "║  🔊 Suara   : Glass + Hero               ║"
echo "║  🚫 Bypass  : Do Not Disturb              ║"
echo "╚═══════════════════════════════════════════╝"
echo ""
echo "🎉 Sekarang kamu akan diingatkan belajar setiap jam 8 malam!"
echo ""
echo "📌 Perintah berguna:"
echo "   Matikan  : launchctl unload ~/Library/LaunchAgents/com.user.studyreminder.plist"
echo "   Nyalakan : launchctl load ~/Library/LaunchAgents/com.user.studyreminder.plist"
echo "   Test     : bash ~/scripts/study_reminder.sh"
echo ""
