{
  lib,
  stdenv,
  fetchgit,
  cmake,
  pkg-config,
  qt5,
  ffmpeg,
  gtest,
  libva,
}:

stdenv.mkDerivation {
  pname = "cctv-viewer";
  version = "0.1.9";

  src = fetchgit {
    url = "https://github.com/iEvgeny/cctv-viewer";
    rev = "8a8fff2612ae2123b8be156c954a29706383b480";
    fetchSubmodules = true;
    hash = "sha256-Euw9S+iONAEENkFwo169x/+pcyeTXLe8wb70KKjv3bE=";
  };

  cmakeFlags = [
    "-DBUILD_TESTS=OFF"
  ];

  nativeBuildInputs = [
    cmake
    pkg-config
    qt5.wrapQtAppsHook
    qt5.qttools
    gtest
  ];

  buildInputs = [
    qt5.qtbase
    qt5.qtquickcontrols2
    qt5.qtsvg
    qt5.qtmultimedia
    qt5.qtgraphicaleffects
    ffmpeg
    libva
  ];

  installPhase = ''
    runHook preInstall

    install -Dm755 cctv-viewer $out/bin/cctv-viewer
    install -Dm644 $src/cctv-viewer.desktop $out/share/applications/cctv-viewer.desktop
    install -d $out/share/icons/hicolor/scalable/apps
    install -Dm644 $src/images/cctv-viewer.svg $out/share/icons/hicolor/scalable/apps/cctv-viewer.svg

    runHook postInstall
  '';

  meta = with lib; {
    description = "Viewer and mounter for video streams";
    homepage = "https://cctv-viewer.org";
    license = licenses.gpl3Only;
    maintainers = with maintainers; [ teohz ];
    platforms = platforms.linux;
  };
}
