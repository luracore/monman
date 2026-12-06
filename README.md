# monman

Painel de monitores independente, para Quickshell: brilho, resolução, escala,
posição, taxa de atualização e modo noturno.

## Rodar

Dentro da pasta:

```bash
quickshell -n --path shell.qml
```

De qualquer lugar:

```bash
quickshell -n --path "$HOME/Documentos/monman/shell.qml"
```

O `-n` evita abrir uma segunda janela. `Esc`, clicar fora ou o botão de fechar
encerram.

## Dependências

- `hyprctl` (Hyprland) para listar e aplicar monitores.
- `brightnessctl` para o brilho da tela do notebook.
- `ddcutil` para monitores externos com DDC/CI.
- `hyprsunset` (opcional) para o modo noturno.
- Quickshell com `Quickshell.Hyprland`.

## Estrutura

```
shell.qml                          janela flutuante
modules/Brightness/Panel.qml       interface
modules/Brightness/Displays.qml    estado, aplicação e confirmação
modules/Brightness/BrightnessControl.qml  brilho (backlight/DDC)
modules/ui/                        componentes visuais compartilhados
config/                            tema e tipografia (import qs.config)
theme.json                         paleta
state/                             estado gerado (fora do git)
```

## Estado

- `state/monitors.lua` guarda as configurações confirmadas, uma linha
  `hl.monitor({...})` por monitor. Elas são aplicadas ao vivo com `hyprctl`;
  o arquivo é o registro/backup. Para fixar no Hyprland, copie essas linhas
  para a config de monitores dele.
- `state/nightlight` guarda o modo noturno (`on 4500` / `off 4500`).

## Usar dentro de outra barra

```qml
import "modules/Brightness" as Brightness

Brightness.Displays { id: displays }

Brightness.Panel {
    displays: displays
    active: true
    onCloseRequested: ...
}
```

## Tema

`config/Theme.qml` lê o `theme.json` desta pasta. Copie o JSON do `lura-style`
por cima (ou troque o caminho em `config/Theme.qml`) para acompanhar o tema
do sistema.
