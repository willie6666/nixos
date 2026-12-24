{ lib
, stdenv
, fetchFromGitHub
, kernel
, kernelModuleMakeFlags
}:

stdenv.mkDerivation rec {
  pname = "aorus-laptop";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "tangalbert919";
    repo = "gigabyte-laptop-wmi";
    rev = version;

    hash = "sha256-+ZRyrI3PJRIEFEcOrKh9Zuhg07o/YMkycspOBPDAaeU=";
  };

  nativeBuildInputs = kernel.moduleBuildDependencies;

  makeFlags = kernelModuleMakeFlags ++ [
    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
  ];

  buildPhase = ''
    runHook preBuild
    make $makeFlags
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    # modules_install 會一併產生 NixOS 26.11 要求的 .ko.cer
    make $makeFlags -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build \
      M="$PWD" INSTALL_MOD_PATH="$out" \
      INSTALL_MOD_DIR=kernel/drivers/platform/x86 modules_install
    runHook postInstall
  '';

  meta = with lib; {
    description = "Gigabyte AERO/AORUS laptop EC/WMI kernel module";
    homepage = "https://github.com/tangalbert919/gigabyte-laptop-wmi";
    license = licenses.gpl2Only;
    platforms = platforms.linux;
  };
}