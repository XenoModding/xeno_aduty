Aduty System für ESX

Version: 1.0.0
Autor: Xeno Modding
Beschreibung:
Ein einfaches Aduty-System für FiveM mit ESX. Spieler mit den richtigen Berechtigungen können sich in den Aduty-Modus versetzen, erhalten Godmode, ein Admin-Tag über dem Kopf und ihre Chatnachrichten werden rot angezeigt.

Funktionen

Toggle Aduty mit /aduty

Godmode während Aduty

Admin-Tag über dem Kopf

Chatnachrichten erscheinen rot im Aduty

Berechtigungen basierend auf ESX-Gruppen

Installation

Ordner aduty in den resources Ordner deines Servers legen.

In der server.cfg einfügen:

ensure aduty


Server neustarten oder Ressource starten:

restart aduty

Konfiguration

In config.lua kannst du Berechtigungen und Chatfarben anpassen:

Config = {}

-- Welche Gruppen dürfen /aduty benutzen?
Config.AllowedGroups = {
    ['admin'] = true,
    ['superadmin'] = true,
    ['mod'] = true
}

-- Chatfarbe während Aduty
Config.ChatPrefix = '^1[ADUTY] ^7' -- ^1 = Rot

Nutzung

Spieler mit erlaubter Gruppe tippen /aduty in den Chat.

Bei Aktivierung:

Spieler bekommt Godmode

Admin-Tag erscheint über dem Kopf

Chatnachrichten erscheinen rot

Bei Deaktivierung werden diese Effekte entfernt.

Hinweise

Funktioniert nur auf ESX-basierten Servern.

Für Anpassungen wie andere Farben, andere Berechtigungen oder zusätzliche Effekte, config.lua bearbeiten.

Unsichtbarkeit ist deaktiviert – kann optional in client.lua aktiviert werden.

Support

Für Fragen oder Feature-Anfragen, kontaktiere: Xeno Modding
