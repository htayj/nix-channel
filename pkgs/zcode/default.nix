{ lib, fetchurl, appimageTools }:

let
  pname = "zcode";
  version = "4.0.0";
  src = fetchurl {
    url = "https://cdn-zcode.z.ai/zcode/electron/releases/${version}/linux-x64/ZCode-${version}-linux-x64.AppImage";
    hash = "sha256-LO3F/O7h/8x0sAzKKSv6hlIs9yAbqLyT0MVQC2/vzEc=";
  };
  contents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;
  extraInstallCommands = ''
    install -Dm444 ${contents}/zcode.desktop -t $out/share/applications
    substituteInPlace $out/share/applications/zcode.desktop \
      --replace-fail 'Exec=AppRun --no-sandbox %U' "Exec=$out/bin/zcode %U"
    cp -r ${contents}/usr/share/icons $out/share/
  '';
  meta = {
    description = "Z.ai desktop agent harness for GLM coding models";
    homepage = "https://zcode.z.ai/en";
    # Proprietary ("All rights reserved"); no source is published.  The Terms
    # of Service (https://zcode.z.ai/en/terms) grant no software licence, forbid
    # reproducing or distributing it without authorization, and limit use
    # without a paid plan to non-commercial personal research and study.
    # The channel holds only this recipe; the AppImage comes from Z.ai's CDN.
    license = lib.licenses.unfree;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    mainProgram = "zcode";
    platforms = [ "x86_64-linux" ];
  };
}
