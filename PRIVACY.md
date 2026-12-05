# Privacidad

Fecha de entrada en vigor: 10 de noviembre de 2026

jh1.5 es una aplicación de escritorio de código abierto, basada en una versión modificada de Roamies, de Ken Kai. Esta página explica en palabras sencillas qué datos utiliza jh1.5 y adónde se envían.

## En resumen

- El desarrollador no ejecuta servidores ni recopila tus datos.
- No hay análisis de uso ni telemetría.
- Los datos salen de tu computadora únicamente hacia los servicios que decidas usar, que se describen a continuación.

## Qué datos salen de tu computadora y adónde se envían

**El proveedor de IA en el que inicies sesión** (Anthropic mediante Claude Code, OpenAI/ChatGPT o un proveedor que añadas con una clave de API) recibe:

- tus mensajes y el historial de la conversación;
- un bloque con el contexto actual: fecha y hora, zona horaria, nombre o título de la aplicación y ventana que está al frente, además de los datos y compromisos que jh1.5 haya guardado en su memoria;
- capturas de pantalla o texto de las ventanas cuando jh1.5 mira tu pantalla para responder.

**Fish Audio** o **Google** (Gemini), según la voz que elijas, recibe el texto de cada respuesta para leerla en voz alta, solo si activas las respuestas habladas. Se usa tu propia clave de ese servicio. En el caso de Gemini, se usa la clave que añadiste para la IA, salvo que guardes otra clave para la voz.

**GitHub** se usa para descargar una habilidad cuando pides instalarla (desde el enlace que proporcionaste o la página que se encontró para ella).

**Hugging Face** se usa una vez, en Windows y Linux, para descargar el modelo de voz.

**Wikipedia** se usa para buscar fotos para las tarjetas de imágenes. También se descarga el archivo `favicon.ico` de los sitios web para las tarjetas de fuentes.

**Los sitios web** que tú o el agente abran o consulten (por ejemplo, con la herramienta `web_fetch`) reciben la solicitud habitual que enviaría un navegador.

**Los motores de búsqueda:** cuando el agente busca en la web con un modelo de Anthropic, Anthropic realiza la búsqueda. Con otros proveedores, o si la búsqueda falla, las palabras de búsqueda se envían a DuckDuckGo y, si no responde, a Brave, Bing o Google.

**Aplicaciones y servicios conectados (servidores MCP):** solo los que pidas conectar y únicamente después de que lo autorices. Cuando el agente usa uno, ese servicio recibe los datos que necesita para la solicitud (por ejemplo, el texto de un problema que se va a crear o las palabras que se van a buscar), además de cualquier clave que le hayas dado. Un servidor remoto lo ejecuta ese servicio; uno que funcione en tu computadora puede acceder a internet como cualquier otro programa. jh1.5 nunca les envía por su cuenta tus conversaciones, recuerdos ni archivos.

Cada proveedor aplica su propia política de privacidad a los datos que recibe.

## Voz, micrófono y pantalla

- **macOS:** el reconocedor local de Apple convierte la voz en texto en tu Mac. En los Mac donde el reconocimiento local no está disponible, el reconocedor de Apple podría usar sus servidores, según sus condiciones.
- **Windows y Linux:** la voz se convierte en texto en tu computadora mediante Parakeet.
- El micrófono solo se usa mientras mantienes pulsadas las teclas para hablar (o, en Linux con Wayland, desde que pulsas el atajo para hablar hasta que vuelves a pulsarlo o haces una pausa).
- **Palabra de activación (macOS, desactivada de forma predeterminada):** si la activas, el micrófono permanece abierto para que jh1.5 escuche «Hey Jarvis» y macOS muestra el indicador del micrófono todo el tiempo. El audio solo se convierte en texto en tu Mac; nunca se activa en un Mac que necesite los servidores de Apple. No se guarda ni se envía nada hasta que dices la frase. El registro solo anota cuándo detectó voz y cuánto se pareció a la frase, nunca lo que dijiste.
- **Sincronización de memoria (desactivada de forma predeterminada):** si eliges una carpeta sincronizada, jh1.5 guarda allí tus recordatorios, compromisos y recuerdos en `Jarvis Sync/<id aleatorio>.json`, para que tu otra computadora pueda leerlos. Todo el contenido de esa carpeta se cifra con AES-256-GCM usando una clave derivada de una frase de contraseña que escribes en cada computadora. La clave se guarda en el Llavero de macOS, con DPAPI en Windows o en el almacén de claves de Linux; la frase de contraseña no se guarda. El servicio de sincronización solo ve archivos cifrados con nombres aleatorios. Las conversaciones, los inicios de sesión y las claves nunca se guardan allí. Si detienes la sincronización desde el panel, se elimina la clave de esta computadora; la copia de la carpeta permanece hasta que la borres.
- La pantalla solo se captura cuando jh1.5 responde una pregunta sobre ella o cuando marcas una zona. En Linux con Wayland, la captura se obtiene mediante el portal de capturas del escritorio y se elimina enseguida la copia que guarda el portal.

## Qué se guarda en tu computadora

Todo está en una carpeta **Jarvis** dentro de tu carpeta personal (`~/Jarvis`; en Windows, `%USERPROFILE%\Jarvis`) y permanece en tu computadora:

| Archivo o carpeta | Contenido |
| --- | --- |
| `Data/settings.json` | Tus ajustes. |
| `Data/memory.json` | Los datos aprendidos y tus compromisos. |
| `Data/sessions/` | Conversaciones; se conservan las 60 más recientes. |
| `Data/logs/` | Registros de actividad: nombres de herramientas, duración, errores y fragmentos breves de los resultados (por ejemplo, una línea de una ventana o página). El texto que escribes en aplicaciones o archivos se reduce a su longitud. Se conservan durante 7 días. Aquí también están los registros de la propia aplicación (`sidekick.log`, `sidekick-voice.log`, `sidekick-guide.log`). |
| `Data/usage.jsonl` | Cantidad de tokens y duración; nunca el contenido. |
| `Data/jobs.json` | Tareas programadas; nunca se sincronizan con otra computadora. |
| `Data/mcp.json` | Tus conexiones. Sus claves y tokens se guardan junto con las demás claves, no aquí. |
| `Data/models/` | El modelo de voz en Linux; en Windows está en `%LOCALAPPDATA%\Jarvis\models`. |
| `Skills/` | Las habilidades que jh1.5 aprendió o que instalaste, cada una en su propia carpeta con un archivo `SKILL.md`. |
| `Agents/` | El contenido creado por los agentes en segundo plano. |

Las credenciales de IA están en `~/.gg/auth.json` (en Windows, `%USERPROFILE%\.gg\auth.json`) y se comparten con GG Coder.

Las versiones anteriores guardaban los datos de Jarvis en `~/.gg/sidekick` y `~/.gg/sidekick.json`. La primera vez que se inicia la aplicación después de actualizar, esos datos se copian a `~/Jarvis/Data`; la copia anterior se conserva con una nota `MOVED.txt`. Puedes eliminarla cuando compruebes que todo se haya transferido.

**Guardar diagnóstico** (en la página General del panel o en el menú del icono de la bandeja) crea un archivo `jarvis-diagnostics-….log` en Descargas, solo cuando lo solicitas. Incluye los registros anteriores, datos del sistema y la pantalla, micrófonos, permisos y ajustes. Antes de guardarlo, elimina claves, tokens, direcciones de correo, nombres, la ruta de la carpeta personal y el nombre de usuario. No se carga en ningún sitio: permanece en tu computadora salvo que decidas enviarlo, por ejemplo, como adjunto de un problema en GitHub.

La clave de Fish Audio, la clave de voz de Gemini y las claves de tus conexiones se guardan en el Llavero de macOS, cifradas con DPAPI en Windows o en el almacén de claves del escritorio (mediante Secret Service) en Linux.

Puedes ver lo que jh1.5 recuerda en la página **Memoria** del panel y eliminarlo con **Olvidar** u **Olvidar todo**. Las habilidades aprendidas, conexiones y tareas programadas están en la página **Funciones**, en las pestañas **Habilidades**, **Conexiones** y **Rutinas**. Cada elemento tiene la opción **Quitar**.

## Eliminar todos los datos

Sigue los pasos de [desinstalación](README.md#uninstall) en el archivo README.

## Menores

jh1.5 no está diseñado para menores de 13 años (o la edad mínima establecida en su país) y no pregunta la edad. Se recomienda que los padres supervisen el uso por parte de menores.

## Cambios

Los cambios de este aviso se publican en este archivo en GitHub; su historial muestra qué cambió y cuándo.

## Consultas

[Abrir un problema](https://github.com/jonathanperore-coder/jh1.5/issues).
