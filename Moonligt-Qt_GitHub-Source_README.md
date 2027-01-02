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
  ```
  ```bash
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
  Name=Moonlight-Qt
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
- Um später Monnlight-Qt upzudaten
  ```bash
  cd ~/moonlight-qt && git pull && git submodule update --init --recursive && qmake6 moonlight-qt.pro && make release -j$(nproc) && sudo install -m 755 app/release/moonlight /usr/local/bin/moonlight
  ```
- Stattdeßen aufräumen, fertig!
  ```bash
  sudo rm -r ~/moonlight-qt
  ```


### English

- Install dependencies
  ```bash
  sudo apt install git build-essential libegl1-mesa-dev libgl1-mesa-dev libopus-dev libsdl2-dev libsdl2-ttf-dev libssl-dev libavcodec-dev libavformat-dev libswscale-dev libva-dev libvdpau-dev libxkbcommon-dev wayland-protocols libdrm-dev qt6-base-dev qt6-declarative-dev libqt6svg6-dev qt6-wayland qml6-module-qtquick-controls qml6-module-qtquick-templates qml6-module-qtquick-layouts qml6-module-qtqml-workerscript qml6-module-qtquick-window qml6-module-qtquick qml6-module-qtquick-window qml6-module-qtquick libexpat1-dev qt6-base-dev qt6-declarative-dev libqt6svg6-dev -y
  ```
- Clone repository & load submodules
  ```bash
  git clone https://github.com/moonlight-stream/moonlight-qt.git
  cd moonlight-qt
  git submodule update --init --recursive
  ```
- Compile
  ```bash
  qmake6 moonlight-qt.pro
  make release -j$(nproc)
  ```
- Install Moonlight-Qt on the system
  ```bash
  sudo install -m 755 ~/moonlight-qt/app/moonlight /usr/local/bin/moonlight
  ```
  ```bash
  sudo cp -r ~/moonlight-qt/app/moonlight_wix.png /usr/share/icons/hicolor/64x64/apps
  ```
- Create Start menu entry
  ```bash
  mkdir -p ~/.local/share/applications
  ```
  ```bash
  cat <<EOF > ~/.local/share/applications/moonlight.desktop
  [Desktop Entry]
  Type=Application
  Name=Moonlight-Qt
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
- To update Moonlight-Qt later
  ```bash
  cd ~/moonlight-qt && git pull && git submodule update --init --recursive && qmake6 moonlight-qt.pro && make release -j$(nproc) && sudo install -m 755 app/release/moonlight /usr/local/bin/moonlight
  ```
- Tidy up instead, done!
  ```bash
  sudo rm -r ~/moonlight-qt
  ```
