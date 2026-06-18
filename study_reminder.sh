#!/bin/bash
# Study Reminder - Pengingat Belajar Harian
# Pop-up alert lucu yang TERUS muncul tiap 2 menit sampai klik "Gas Belajar"

# Pesan random biar ga bosen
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

# Pesan ngambek kalau ditolak terus
NAGS=(
    "Yaelahh masih ntar dulu?! 😤 Ayo dong serius! Ini udah ke-%d kalinya aku ngingetin!"
    "HELLOOO?! 📢 Kamu udah nolak %d kali! Buku kamu nangis tuh di pojokan 😢📚"
    "Aku ga bakal berhenti sampai kamu belajar! 😈 Ini pengingat ke-%d btw~"
    "Kamu pikir bisa kabur? NOPE! 🙅 Pengingat ke-%d, ayo belajar sekarang!"
    "Duh keras kepala banget sih 🗿 Ini udah %d kali loh! BELAJAR YUKK!"
)

# Judul random
TITLES=(
    "⏰ Eits, Udah Jam 8 Malam!"
    "📚 Waktunya Belajar, Bestie!"
    "🦉 Si Burung Hantu Ngingetin Nih!"
    "🧠 Otak Kamu Manggil!"
    "🌙 Malam + Belajar = Combo Terbaik!"
)

# Judul ngambek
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

    # Mainkan suara
    afplay /System/Library/Sounds/Glass.aiff &

    if [ $ATTEMPT -eq 1 ]; then
        # Pengingat pertama: pesan biasa
        MSG=${MESSAGES[$RANDOM % ${#MESSAGES[@]}]}
        TITLE=${TITLES[$RANDOM % ${#TITLES[@]}]}
    else
        # Pengingat ulang: pesan ngambek
        NAG=${NAGS[$RANDOM % ${#NAGS[@]}]}
        MSG=$(printf "$NAG" $ATTEMPT)
        TITLE=${NAG_TITLES[$RANDOM % ${#NAG_TITLES[@]}]}
    fi

    # Tampilkan popup
    RESULT=$(osascript -e "display alert \"$TITLE\" message \"$MSG\" buttons {\"Ntar Dulu 😅\", \"Oke Gas Belajar! 🚀\"} default button 2 cancel button 1" 2>&1)

    # Cek apakah user klik "Gas Belajar" atau "Ntar Dulu"
    if echo "$RESULT" | grep -q "Gas Belajar"; then
        # User siap belajar!
        afplay /System/Library/Sounds/Hero.aiff &
        osascript -e 'display alert "🎉 YESSS, GITU DONG!" message "Selamat belajar! Kamu pasti bisa! 💪📚✨\nSemangat ya, konsistensi adalah kunci! 🔑" buttons {"Lets Go! 🔥"} default button 1'
        break
    else
        # User nolak, tunggu 2 menit terus ingetin lagi
        sleep 120
    fi
done
