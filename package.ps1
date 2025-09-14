$LABELME_PATH = "$(Get-Location)\labelme"
$OSAM_PATH = (uv run python -c "import os, osam; print(os.path.dirname(osam.__file__))").Trim()

uv run pyinstaller "$(Get-Location)\labelme\__main__.py" `
  --name=Labelme `
  --windowed `
  --noconfirm `
  --specpath=build `
  --add-data="$OSAM_PATH\_models\yoloworld\clip\bpe_simple_vocab_16e6.txt.gz;osam\_models\yoloworld\clip" `
  --add-data="$LABELME_PATH\config\default_config.yaml;labelme\config" `
  --add-data="$LABELME_PATH\icons\*;labelme\icons" `
  --add-data="$LABELME_PATH\translate\*;translate" `
  --icon="$LABELME_PATH\icons\icon.png" `
  --onedir
