import os, shutil, subprocess, sys
from pathlib import Path

RAIZ = Path(__file__).resolve().parent.parent
ORIG = RAIZ / "original" / "game.swf"
SAIDA = RAIZ / "build" / "mod.swf"
# Defina a variável FFDEC se o programa estiver em outro lugar
FFDEC = os.environ.get("FFDEC") or shutil.which("ffdec-cli") or shutil.which("ffdec") \
    or r"C:\Program Files (x86)\FFDec\ffdec-cli.exe"

def rodar(*args):
    r = subprocess.run([str(a) for a in args], cwd=RAIZ)
    if r.returncode:
        sys.exit(f"ERRO: comando falhou ({r.returncode})")

def main():
    acao = sys.argv[1] if len(sys.argv) > 1 else ""
    if acao not in ("exportar", "compilar"):
        sys.exit("uso: swf.py exportar|compilar")
    if not ORIG.exists():
        sys.exit("Coloque o jogo em original/game.swf")
    if acao == "exportar":
        if (RAIZ / "src").exists():
            sys.exit("src/ já existe; não vou sobrescrever suas mudanças.")
        rodar(FFDEC, "-export", "script", RAIZ / "src", ORIG)
        rodar(FFDEC, "-export", "image,sprite,shape", RAIZ / "assets", ORIG)
        (RAIZ / ".gitignore").write_text("original/\nassets/\nbuild/\n", encoding="utf-8")
        rodar("git", "init")
        rodar("git", "add", ".")
        rodar("git", "commit", "-m", "base original")
    else:
        SAIDA.parent.mkdir(exist_ok=True)
        SAIDA.unlink(missing_ok=True)
        rodar(FFDEC, "-importScript", ORIG, SAIDA, RAIZ / "src")
        if not SAIDA.exists():
            sys.exit("ERRO: mod.swf não foi gerado")
        print("OK:", SAIDA, "- confira acima se há erros de compilação")

main()
