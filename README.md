<p align="center">
  <img src="https://raw.githubusercontent.com/felicerosella/vscode-theme-atlas/main/images/icon.png" width="128" alt="Atlas Notte">
</p>

<h1 align="center">Atlas Notte</h1>

<p align="center">
  <a href="https://marketplace.visualstudio.com/items?itemName=felicerosella.atlas-notte"><img src="https://img.shields.io/visual-studio-marketplace/v/felicerosella.atlas-notte?color=F5A524&labelColor=0B0E1A&label=Marketplace" alt="Versione"></a>
  <a href="https://marketplace.visualstudio.com/items?itemName=felicerosella.atlas-notte"><img src="https://img.shields.io/visual-studio-marketplace/i/felicerosella.atlas-notte?color=7AA2F7&labelColor=0B0E1A&label=Installazioni" alt="Installazioni"></a>
</p>

<p align="center">Tema scuro per VS Code: sfondo inchiostro blu, un solo accento ambra
(cursore, tab attiva, riga corrente, badge), sintassi a colori morbidi.</p>

![Atlas Notte](https://raw.githubusercontent.com/felicerosella/vscode-theme-atlas/main/images/anteprima.png)

## Installazione
Da VS Code: `Cmd+Shift+X`, cerca **Atlas Notte** → Install. Oppure `Cmd+P` e incolla:

```
ext install felicerosella.atlas-notte
```

Poi `Cmd+K Cmd+T` → **Atlas Notte**.

## Palette

| Ruolo | Colore |
|---|---|
| Sfondo editor | `#0F1220` |
| Accento | `#F5A524` |
| Keyword | `#FF8A65` |
| Funzioni | `#7AA2F7` |
| Stringhe | `#A6E3A1` |
| Tipi | `#73DACA` |

## Icone di file e cartelle consigliate
Un tema colori non può cambiare le icone. Con
[Material Icon Theme](https://marketplace.visualstudio.com/items?itemName=PKief.material-icon-theme)
e queste impostazioni le cartelle prendono la palette di Atlas Notte:

```jsonc
"workbench.iconTheme": "material-icon-theme",
"material-icon-theme.folders.color": "#F5A524",
"material-icon-theme.rootFolders.color": "#7AA2F7",
"material-icon-theme.opacity": 0.9,
"explorer.compactFolders": false
```

Font consigliato: JetBrains Mono con le legature.

## Sviluppo
I colori stanno in `build/genera.py` (una variabile per ruolo).
Pacchetto: `python3 build/genera.py && npx @vscode/vsce package`, poi upload su marketplace.visualstudio.com/manage.
