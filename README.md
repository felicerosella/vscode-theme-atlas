# Atlas Notte

Tema scuro per VS Code: sfondo inchiostro blu, un solo accento ambra
(cursore, tab attiva, riga corrente, badge), sintassi a colori morbidi.

![Atlas Notte](https://raw.githubusercontent.com/felicerosella/vscode-theme-atlas/main/images/anteprima.png)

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
