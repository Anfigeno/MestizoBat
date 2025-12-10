{ pkgs ? import <nixpkgs> { } }:

let
  nombreDelTema = "mestizo";

  cabecera = import ./src/cabeza.nix;
  claves = import ./src/claves.nix;
  pie = import ./src/pie.nix;
  archivoDeTema =
    pkgs.writeText "${nombreDelTema}.tmTheme" (cabecera + claves + pie);
in pkgs.mkShell {
  buildInputs = let
    carpetaDeTemas = "$HOME/.config/bat/themes";
    # NOTA: Para desarrollo
    instalarTema = pkgs.writeShellScriptBin "instalar-tema"
      # sh
      ''
        mkdir -p ${carpetaDeTemas}
        rm -f "${carpetaDeTemas}/${nombreDelTema}.tmTheme"
        cp ${archivoDeTema} "${carpetaDeTemas}/${nombreDelTema}.tmTheme"
        ${pkgs.bat}/bin/bat cache --build
      '';
    compilarTema = pkgs.writeShellScriptBin "compilar-tema"
      # sh
      ''
        rm -f $PWD/${nombreDelTema}.tmTheme
        cp ${archivoDeTema} $PWD/${nombreDelTema}.tmTheme
      '';
  in [ instalarTema compilarTema ];
}
