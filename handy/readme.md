# Handy: dictado por voz

[Handy](https://handy.computer) es una aplicación de dictado local con
pulsar para hablar. Transcribe con modelos Whisper o Parakeet y escribe el
texto en la ventana que tenga el foco. Se usa para dictarle órdenes a Claude
Code en la terminal.

## Entorno

- Manjaro con KDE Plasma 6 sobre **Wayland**.
- CPU Intel Meteor Lake con gráfica integrada, sin GPU dedicada: la
  transcripción se hace en CPU.
- El usuario pertenece al grupo `input`.

## Instalación

```sh
yay -S handy-bin          # AUR; alternativa: AppImage/.deb de GitHub
sudo pacman -S ydotool    # escritura de texto en Wayland
systemctl --user enable --now ydotool.service
```

También hay paquetes y AppImage en
<https://github.com/cjpais/Handy/releases>.

### Por qué `ydotool` y no `wtype`

`wtype` usa el protocolo `virtual-keyboard` de Wayland, que **KWin no
implementa**. En Plasma no escribe nada. `ydotool` funciona a través de
`/dev/uinput`, por lo que sirve en cualquier compositor.

Requisitos de `ydotool`:

- El demonio `ydotoold` en marcha (servicio de usuario `ydotool.service`).
- Permiso de lectura y escritura sobre `/dev/uinput`. Si falla por
  permisos, hay que añadir una regla udev que dé el dispositivo al grupo
  `input`.

## Configuración en Handy

| Ajuste              | Valor                                            |
|---------------------|--------------------------------------------------|
| Método de escritura | `ydotool` (alternativa: pegar con Ctrl+Shift+V)  |
| Idioma              | Español (o autodetección si se mezcla inglés)    |
| Modelo              | Whisper Small/Medium o Parakeet v3, en CPU       |
| Enter automático    | Desactivado, para revisar antes de enviar        |
| Atajo               | Uno que no choque con Plasma ni con la terminal  |

No usar modelos `.en` para español.

### Atajo global en Wayland

Los atajos globales pueden no funcionar con otra ventana enfocada. Si el
atajo interno de Handy no responde, crear uno en Ajustes de Plasma →
Atajos que ejecute:

```sh
handy --toggle-transcription
```

Confirmar la opción exacta con `handy --help`.

## Comprobaciones

```sh
systemctl --user is-enabled ydotool.service   # debe decir "enabled"
ls -l /dev/uinput                              # grupo input, rw
echo $XDG_SESSION_TYPE                         # wayland
```

Prueba: con el foco en el prompt de Claude Code, pulsar el atajo, hablar y
volver a pulsar. El texto debe aparecer con sus acentos.

## Consejos

- Añadir al vocabulario personalizado los términos que falle, como
  "Plasma", "Claude", "UNIR", "LaTeX" o "Beamer".
- Hacer que Handy arranque con la sesión (ajustes de Handy o autoarranque
  de Plasma).
