#!/usr/bin/env bash

tuigreet="$1"
username="$2"
session="$3"

greetings=(
    # Shalom
    'Weihnachten ist nur Jesus, Silvester ist die Erde.'
    'Hast du einen Dosenöffner?'
    'Mir ist meine Dose mit Scheiße umgekippt.'
    'Warum heißt du nicht einfach Congel?'
    'Mecklenburg-Vorpohm.'
    'Aus dem Schwanz kommen doch auch Gase raus, so Penis-Gase.'
    'Imagine die Erde hätte so viele Monde... die Ozeane würden unbewohnbar sein.'
    'Es gibt in Sachsen-Anhalt Straßen auf denen man mehr als 30km/h fahren darf.'
    'Wenn ich sterbe werde ich mich meine Katze verfüttern.'
    'Linux hat deine Idee geklaut -- die Linux Idee.'
    'Warum musstet ihr meine ganzen Reichsflaggen verbrennen.'
    'Heutzutage kann man nichts mehr sagen ohne in #quotes zu landen.'
    'Was bringt ein Kerker, wenn man die Leute darin nicht vergewaltigt?'
    'Blubbert der Wasserkocher so, weil OH- zu OH2 wird?'
    'Ich kann nicht mehr gerade sehen.'
    'Der Kabel.'

    # Congel
    'Einerseits glaube ich dir, andererseits vertraue ich dir nicht.'
    'Wenn jemand Eier legt, dann du.'
    'Du trinkst Vodka und ich Orangensaft und dann küssen wir uns.'
    'Ich habe deinen Steeve geschält.'
    'Ich bin in einigen Circlejerks drin; ich bin großer Circlejerker.'
    'Was ist ein Wal?'

    # Lilli
    'Ahh, das erklärt so einiges... ne warte, eigentlich nicht.'

    # Matzel
    'Ich bin halt die deutschen Würste gewohnt, die brauchen nicht so lange.'
    'Französisch Techno ist geil aber Franzosen sind Scheiße.'
    "Ich hab' noch nie Kraken gegessen."
    "Ich weiß nicht was Cornflakes sind."
    'Warum spielt hier gerade Zombie and Plants?'
    'Alter Colin, ist dein Schwert lang!'

    # Fabi
    'Japan is turning energy into footsteps.'
    'Du siehst so fett aus Maxim, bitte nimm ab!'
    'Ich werde meine Bewerbung mit Wichse glasieren und zu Stein machen.'
)

greeting="${greetings[$((RANDOM % ${#greetings[@]}))]}"

exec "$tuigreet" \
    --cmd "$session"\
    --time \
    --user "$username" \
    --asterisks \
    --asterisks-char '*' \
    --background 'doom' \
    --battery \
    --greeting "$greeting"
