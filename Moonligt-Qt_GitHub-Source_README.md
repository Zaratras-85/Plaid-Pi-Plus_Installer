# Moonlight-Qt von GitHub-Source kompilieren:
# Compiling Moonlight-Qt from GitHub-Source:


### Deutsch

- Abhängikeiten installieren
  ```bash
  sudo apt install git build-essential libegl1-mesa-dev libgl1-mesa-dev libopus-dev libsdl2-dev libsdl2-ttf-dev libssl-dev libavcodec-dev libavformat-dev libswscale-dev libva-dev libvdpau-dev libxkbcommon-dev wayland-protocols libdrm-dev qt6-base-dev qt6-declarative-dev libqt6svg6-dev qt6-wayland qml6-module-qtquick-controls qml6-module-qtquick-templates qml6-module-qtquick-layouts qml6-module-qtqml-workerscript qml6-module-qtquick-window qml6-module-qtquick qml6-module-qtquick-window qml6-module-qtquick libexpat1-dev qt6-base-dev qt6-declarative-dev libqt6svg6-dev -y
  ```
- Repository klonen & Submodule laden
  ```bash
  git clone https://github.com/moonlight-stream/moonlight-qt.git
  cd moonlight-qt
  git submodule update --init --recursive
  ```
- Kompilieren
  ```bash
  qmake6 moonlight-qt.pro
  make release -j$(nproc)
  ```
- Moonlight-Qt auf System installieren
  ```bash
  sudo install -m 755 ~/moonlight-qt/app/moonlight /usr/local/bin/moonlight
  sudo cp -r ~/moonlight-qt/app/moonlight_wix.png /usr/share/icons/hicolor/64x64/apps
  ```
- Startmenü-Eintrag erzeugen
  ```bash
  mkdir -p ~/.local/share/applications
  ```
  ```bash
  cat <<EOF > ~/.local/share/applications/moonlight.desktop
  [Desktop Entry]
  Type=Application
  Name=Moonlight
  Comment=GameStream Client
  Exec=/usr/local/bin/moonlight
  Icon=$usr/share/icons/hicolor/64x64/apps/moonlight_wix.png
  Terminal=false
  Categories=Game;Network;
  EOF
  ```
  ```bash
  update-desktop-database ~/.local/share/applications/
  ```
- Aufräumen
  ```bash
  sudo rm -r ~/moonlight-qt
  ```









- Für Orange Pi 5/5B/5 Plus (RK3588 + Mali-G610):

   + **[Armbian KDE resolute vendor+mainline](https://armbian.com/boards/orangepi5-plus)** (OS Verbugt 12.2026)
   + **[Plaid Pi Plus KDE resolute vendor](https://defcom5-rockchip.github.io/pi-desktop/download.html)** (Empfohlen)
   + **arm64 Linux nativ, sollte auch für Raspberry Pi Plattform funktionieren**

     * DevolutionX Open Source Engine erfordert 'libsdl2-image-2.0-0'.
       ```bash
       sudo apt install libsdl2-image-2.0-0 -y
       ```
     * Starte **bash-installer** -> installiert 'Diablo - Helldire'
       ```bash
       curl -fsSL https://raw.githubusercontent.com/Zaratras-85/Lutris-Installer-Script/main/Diablo-Hellfire_arm64/Diablo-Hellfire_arm64_install.sh | bash -s -- "$HOME/Games/Diablo-Hellfire"
       ```
     * **bash-uninstaller** -> deinstalliert 'Diablo - Helldire'
       ```bash
       curl -fsSL https://raw.githubusercontent.com/Zaratras-85/Lutris-Installer-Script/main/Diablo-Hellfire_arm64/Diablo-Hellfire_arm64_unistall.sh | bash
       ```
     * Oder 'Diablo-Hellfire' mit Lutris 0.5.22 intallieren.
       ```bash
       sudo apt install lutris libsdl2-image-2.0-0 -y
       ```
     * Lutris 0.5.22 setzt die Syntax zu 7z falsch, da er veraltet ist. 'BENUTZER-NAME' anpassen & in Terminal einfügen.
       ```bash
       mkdir -p /home/BENUTZER-NAME/.local/share/lutris/runtime/p7zip
       ln -s /usr/bin/7z /home/BENUTZER-NAME/.local/share/lutris/runtime/p7zip/7z
       chown -R BENUTZER-NAME:BENUTZER-NAME /home/BENUTZER-NAME/.local/share/lutris
       ```
     * Downloade **[Diablo-Hellfire_arm64.yaml](https://github.com/Zaratras-85/Lutris-Installer-Script/edit/main/Diablo-Hellfire_arm64/Diablo-Hellfire_arm64_Ready2Play_Lutris-Installer-Script_Multi5.yaml)** & in Lutris ausführen.
     * Genieße 'Diablo-Hellfire_arm64'.


### English

- For Orange Pi 5/5B/5 Plus (RK3588 + Mali-G610):

   + **[Armbian KDE resolute vendor+mainline](https://armbian.com/boards/orangepi5-plus)** (OS Buggy 12.2026)
   + **[Plaid Pi Plus KDE resolute vendor](https://defcom5-rockchip.github.io/pi-desktop/download.html)** (Recommended)
   + **arm64 Linux native, should also work for Raspberry Pi platform**

     * DevolutionX open source engine requires 'libsdl2-image-2.0-0'.
       ```bash
       sudo apt install libsdl2-image-2.0-0 -y
       ```
     * Start the **bash-installer** -> installs 'Diablo - Helldire'
       ```bash
       curl -fsSL https://raw.githubusercontent.com/Zaratras-85/Lutris-Installer-Script/main/Diablo-Hellfire_arm64/Diablo-Hellfire_arm64_Ready2Play.sh | bash -s -- "$HOME/Games/Diablo-Hellfire"
       ```
     * **bash-uninstaller** -> uninstall 'Diablo - Helldire'
       ```bash
       curl -fsSL https://raw.githubusercontent.com/Zaratras-85/Lutris-Installer-Script/main/Diablo-Hellfire_arm64/Diablo-Hellfire_arm64_unistall.sh | bash
       ``` 
     * Or install 'Diablo-Hellfire' with Lutris 0.5.22.
       ```bash
       sudo apt install lutris libsdl2-image-2.0-0 -y
       ```
     * Lutris 0.5.22 uses incorrect syntax for 7z, as it is outdated. Adjust 'USER-NAME' and paste into the terminal.
       ```bash
       mkdir -p /home/USER-NAME/.local/share/lutris/runtime/p7zip
       ln -s /usr/bin/7z /home/USER-NAME/.local/share/lutris/runtime/p7zip/7z
       chown -R USER-NAME:USER-NAME /home/USER-NAME/.local/share/lutris
       ```
     * Download & run **[Diablo-Hellfire_arm64.yaml](https://github.com/Zaratras-85/Lutris-Installer-Script/edit/main/Diablo-Hellfire_arm64/Diablo-Hellfire_arm64_Ready2Play_Lutris-Installer-Script_Multi5.yaml)** in Lutris.
     * Enjoy 'Diablo-Hellfire_arm64'.
