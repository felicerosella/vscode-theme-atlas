#!/bin/sh
# Rigenera il tema e crea atlas-notte-<versione>.vsix senza bisogno di vsce.
set -eu
d=$(cd "$(dirname "$0")/.." && pwd)
python3 "$d/build/genera.py"
v=$(python3 -c "import json;print(json.load(open('$d/package.json'))['version'])")
pub=$(python3 -c "import json;print(json.load(open('$d/package.json'))['publisher'])")
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
mkdir -p "$t/extension/themes"
cp "$d/package.json" "$d/README.md" "$d/LICENSE" "$d/CHANGELOG.md" "$t/extension/"
cp "$d/themes/atlas-notte.json" "$t/extension/themes/"
cat > "$t/extension.vsixmanifest" <<XML
<?xml version="1.0" encoding="utf-8"?>
<PackageManifest Version="2.0.0" xmlns="http://schemas.microsoft.com/developer/vsx-schema/2011">
  <Metadata>
    <Identity Language="en-US" Id="atlas-notte" Version="$v" Publisher="$pub"/>
    <DisplayName>Atlas Notte</DisplayName>
    <Description xml:space="preserve">Tema scuro: inchiostro blu, accento ambra.</Description>
    <Categories>Themes</Categories>
    <Properties><Property Id="Microsoft.VisualStudio.Code.Engine" Value="^1.80.0"/></Properties>
  </Metadata>
  <Installation><InstallationTarget Id="Microsoft.VisualStudio.Code"/></Installation>
  <Dependencies/>
  <Assets><Asset Type="Microsoft.VisualStudio.Code.Manifest" Path="extension/package.json" Addressable="true"/></Assets>
</PackageManifest>
XML
printf '<?xml version="1.0" encoding="utf-8"?><Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"><Default Extension=".json" ContentType="application/json"/><Default Extension=".md" ContentType="text/markdown"/><Default Extension=".vsixmanifest" ContentType="text/xml"/><Default Extension="" ContentType="text/plain"/></Types>' > "$t/[Content_Types].xml"
out="$d/atlas-notte-$v.vsix"; rm -f "$out"
(cd "$t" && zip -qr "$out" "[Content_Types].xml" extension.vsixmanifest extension)
echo "$out"
