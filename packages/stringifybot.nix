{
  stdenv,
  makeWrapper,
  python,
  beautyPrint,
  bepisBot,
}:

let
  pythonEnv = python.withPackages (ps: [
    beautyPrint
    bepisBot
    ps.telethon
  ]);
in
stdenv.mkDerivation {
  pname = "stringifybot";
  version = "0.1.0";
  src = ../.;
  dontUnpack = true;
  nativeBuildInputs = [ makeWrapper ];

  installPhase = ''
    mkdir -p $out/share/stringifybot $out/bin

    cp $src/bot.py $out/share/stringifybot/bot.py
    cp -r $src/plugins $out/share/stringifybot/plugins

    makeWrapper ${pythonEnv}/bin/python $out/bin/stringifybot \
      --prefix PYTHONPATH : $out/share/stringifybot \
      --add-flags $out/share/stringifybot/bot.py
  '';
}
