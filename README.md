<div align="center">

<img src="docs/art/jarvis-orb.gif" width="180" alt="jh1.5, una esfera luminosa que vibra al hablar">

<h1>jh1.5</h1>

<p><strong>Habla con tu computadora como lo harías con jh1.5.</strong></p>

<p>Ve tu pantalla, señala, dibuja, hace clic y usa herramientas con el contexto de tu memoria externa.</p>

<p>
<img alt="Plataformas" src="https://img.shields.io/badge/macOS%20%C2%B7%20Windows%20%C2%B7%20Linux-escritorio-1f883d?style=flat-square">
<img alt="Modelos" src="https://img.shields.io/badge/Gemini%20%C2%B7%20Claude%20%C2%B7%20ChatGPT%20%C2%B7%20locales-modelos-d97757?style=flat-square">
<img alt="Licencia" src="https://img.shields.io/badge/license-AGPL--3.0-0969da?style=flat-square">
</p>

<p>⭐ Dale una estrella · <a href="https://www.skool.com/erictech">Únete a la comunidad →</a></p>

<p>🎤 Charla de DevFest Vancouver 2026: <a href="slides/Gemini%20Live%20Agents.pdf"><strong>Diapositivas de Gemini Live Agents (PDF)</strong></a> · <a href="slides/">carpeta con la presentación</a></p>

<p><a href="#instalación">Instalación</a> · <a href="#cómo-funciona">Cómo funciona</a> · <a href="#memoria-externa">Memoria externa</a> · <a href="#modelos">Modelos</a> · <a href="#seguridad">Seguridad</a></p>

</div>

## Instalación

macOS y Linux:

```bash
curl -fsSL https://raw.githubusercontent.com/jonathanperore-coder/jh1.5/main/get.sh | bash
```

Windows (PowerShell):

```powershell
curl.exe -fsSL https://raw.githubusercontent.com/jonathanperore-coder/jh1.5/main/get.ps1 | powershell -NoProfile -ExecutionPolicy Bypass -Command -
```

El comando descarga e instala la versión más reciente de jh1.5 para el usuario actual y luego abre la aplicación.

Para compilar desde el código fuente:

```bash
git clone https://github.com/jonathanperore-coder/jh1.5.git
cd jh1.5/showcase/tauri
(cd sidecar && npm ci && npm test)
./build.sh
```

- Se necesita Rust, Node.js 22 o posterior y los [requisitos de Tauri](https://v2.tauri.app/start/prerequisites/).

## Cómo funciona

```md
# como-funciona.md

1. Mantén pulsadas ⌃ + ⌥ y habla.
2. jh1.5 consulta tus notas.
3. Te responde en voz alta.
4. Señala, dibuja o hace clic.
```

<p align="center"><img src="docs/art/jarvis-shows-you-how.gif" width="49%" alt="jh1.5 rodea el botón que debes pulsar"> <img src="docs/art/jarvis-explains.gif" width="49%" alt="jh1.5 dibuja una explicación en pantalla"></p>

## Memoria externa

Tu carpeta de notas funciona como memoria.

```
tus-notas/
├── AGENTS.md
├── _context/
│   └── index.md
├── _raw/
├── _research/
├── projects/
│   └── index.md
└── .agents/
```

```md
# AGENTS.md

- Lee primero _context.
- Cita _raw, nunca lo edites.
- Guarda los resultados en _research.
```

- Cada conversación empieza consultando tu archivo `AGENTS.md`.

## Atajos

```md
# atajos.md

hablar       ⌃ + ⌥        Ctrl + Alt
marcar       ⌃ + ⌘        (Mac: mantén pulsado y rodea)
escribir     ⌥ + ⌘        Ctrl + Shift
mostrar      ⌃ + ⌥ + S    Ctrl + Shift + S
```

## Modelos

```md
# modelos.md

- Gemini    clave gratuita, AI Studio
- Claude    suscripción
- ChatGPT   suscripción
- Local     Ollama, LM Studio
```

- Clave gratuita de Gemini: [AI Studio](https://aistudio.google.com/apikey).
- Los modelos locales necesitan visión, uso de herramientas y un contexto de **32k o más**.

## Seguridad

Las acciones delicadas empiezan desactivadas. Estos son los valores predeterminados:

```jsonc
// Puedes cambiarlos en el panel. Las reglas fijas no se pueden desactivar.
{
  "allowActions": false, // editar archivos, ejecutar comandos y controlar aplicaciones
  "skipAllow":    false, // primero solicita permiso para acciones delicadas
  "rawReadOnly":  true,  // fijo: nunca escribe en _raw
  "telemetry":    false  // fijo: no envía datos al desarrollador
}
```

- Los datos solo se envían al modelo que elijas ([PRIVACY.md](PRIVACY.md)).

## Ajustes

- Ejemplos de configuración para copiar en `~/Jarvis/Data/settings.json` (las claves permanecen en el almacén seguro del sistema): [modo clásico](docs/settings.classic.example.json), [modo en directo](docs/settings.live.example.json).

---

## Créditos

- Basado en [Roamies](https://github.com/KenKaiii/Roamies), de Ken Kai.
- Agente: [gg-framework](https://github.com/KenKaiii/gg-framework), de Ken Kai.
- Modificado por Eric Tech, 22-11-2026: renombrado, memoria externa y actualizador desactivado.
- Licencia: [AGPL-3.0](LICENSE). Si distribuyes cambios, comparte el código fuente.
- Otras licencias: [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

<sub>Ilustraciones de Ken Kai. No está afiliado a Marvel, Disney ni Valve. <a href="https://github.com/EricTechPro/jarvis/issues">Solicitudes de retirada</a></sub>

<p align="center"><sub>Creado por Eric Tech</sub></p>
