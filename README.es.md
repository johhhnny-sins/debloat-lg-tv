# Debloat LG TV: libera memoria en una tele webOS lenta, reversible

![Una mano sostiene un mando junto al título Debloat LG TV](images/banner.png)

[English](README.md) · [中文](README.zh-CN.md) · [हिन्दी](README.hi.md) · **Español** · [العربية](README.ar.md) · [Français](README.fr.md) · [日本語](README.ja.md) · [한국어](README.ko.md) · [Română](README.ro.md)

Debloat LG TV libera memoria en un televisor LG webOS **con root**, desde un PC con Windows. Cierra las aplicaciones que se quedaron abiertas en segundo plano, impide que LG inicie otras que no has abierto y puede desinstalar las que nunca usas. Los valores originales de LG se guardan en el televisor, así que **Undo.bat** puede restaurarlos.

**Usado en:** LG 50QNED80 (webOS 25, versión 10.3.2), un televisor con 1,2 GB de memoria

<p align="center">
<a href="../../archive/refs/heads/main.zip"><img src="https://img.shields.io/badge/Download_for_Windows_%28ZIP%29-1F5FBF?style=for-the-badge&logo=windows&logoColor=white" alt="Download for Windows (ZIP)" height="46"></a>
&nbsp;
<a href="https://buy.stripe.com/5kQ8wQ01hbys7MVbGQ5wI01"><img src="https://img.shields.io/badge/Leave_a_tip-635BFF?style=for-the-badge&logo=stripe&logoColor=white" alt="Deja una propina" height="46"></a>
</p>

**Por qué esta**

- **Funciona sola**: cierra cada día las aplicaciones que quedan en segundo plano
- **Primero, simulación**: **Simulate.bat** muestra qué cambiaría sin cambiar nada
- **Nada que instalar en Windows**: usa PowerShell y SSH, que ya están ahí

> [!NOTE]
> **Versión inicial (0.1), probada en un solo televisor.** Ejecuta primero la simulación y revisa las listas de aplicaciones.

![Demostración: Debloat LG TV](images/demo.gif)

## Qué se ha probado

| Configuración | Estado |
|---|---|
| LG 50QNED80, webOS 10.3.2, firmware 33.31.75, con CleanYourTV instalado | Simulación, cierre, `-Keep`, precarga desactivada, desinstalación de una aplicación de prueba, arranque tras reiniciar y restauración. Con YouTube cerrado, la memoria disponible pasó de 229 a 249 MB en esa única prueba. |
| Acceso con contraseña en lugar de clave SSH | Sin probar |
| Televisor simulado | Pruebas automáticas de cierre, exclusiones, precarga y restauración |
| Otros modelos de LG y versiones de webOS | Sin probar. La herramienta se detiene si el televisor no responde como se espera. |
| Televisores LG sin root | No funciona |

## Qué hace

| Paso | Cambio |
|---|---|
| Cierra aplicaciones en segundo plano | Una aplicación que se queda en segundo plano se cierra a los 5-10 minutos. Siguen abiertas la que está en pantalla, las de LG, Homebrew Channel y CleanYourTV. Con el salvapantallas activo no se cierra nada. |
| Desactiva la precarga | LG inicia por su cuenta algunas aplicaciones para que se abran antes, por ejemplo Netflix o Prime Video. Tú eliges cuáles dejan de hacerlo. Puede que tarden unos segundos más en abrirse. |
| Desinstala aplicaciones | Solo las que elijas, y solo si el televisor permite eliminarlas. |

No bloquea anuncios ni rastreo. Para eso está [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS), y los dos funcionan juntos.

## Requisitos y dependencias

| Qué | ¿Hace falta? | Cómo conseguirlo |
|---|---|---|
| Televisor LG webOS **con root** | Sí | Busca tu modelo en [CanI.RootMy.TV](https://cani.rootmy.tv/) y sigue la [guía de webosbrew](https://www.webosbrew.org/rooting/). Hacer root tiene sus propios riesgos. |
| [Homebrew Channel](https://github.com/webosbrew/webos-homebrew-channel) | Sí | Suele instalarse al hacer root. Inicia el script cada vez que arranca el televisor. |
| SSH Server activado | Sí | En el televisor: Homebrew Channel → Settings → **SSH Server**. Después, reinicia el televisor. |
| Windows 10 u 11 | Sí | |
| Windows PowerShell 5.1 y OpenSSH Client | Sí | Incluidos en Windows. Si falta `ssh`: Configuración → Sistema → Características opcionales. |
| Televisor y PC en la misma red | Sí | |
| Conexión a internet | Solo para la descarga | |

No necesitas Python, Node.js, las herramientas de desarrollo de LG ni una memoria USB.

## Inicio rápido

![Cuatro pasos: activar SSH, simular, iniciar, deshacer](images/steps.png)

1. Enciende el televisor y busca su dirección IP en los ajustes de red.
2. Extrae todo el ZIP. No ejecutes nada desde dentro del archivo comprimido.
3. Abre **Simulate.bat** y escribe la dirección IP. Muestra lo que podría cambiar, sin modificar nada.
4. Abre **Start.bat** y responde `y` (sí) o `n` (no).
5. Si escuchas música en segundo plano, escribe el ID de esa aplicación cuando te pregunte cuáles deben seguir abiertas. Los ID aparecen entre paréntesis en la simulación.

Si SSH pide una contraseña y nunca la has cambiado, es `alpine`. Configura después una [clave SSH](#faq): con la contraseña predeterminada, cualquiera en tu red puede controlar el televisor.

Ejemplo abreviado de lo que muestra `Simulate.bat`:

![Simulate.bat con las aplicaciones abiertas, las precargadas y las que se pueden desinstalar](images/simulation.png)

## Deshacer los cambios

Abre **Undo.bat** y escribe la dirección IP. El script se borra del televisor y la precarga vuelve a los valores de LG. Funciona desde cualquier PC, porque los valores originales se guardan en el televisor.

**Las aplicaciones desinstaladas no vuelven.** Instálalas de nuevo desde LG Content Store e inicia sesión otra vez.

Si no tienes el PC a mano, ejecuta esto en el televisor como root:

```sh
sh /var/lib/webosbrew/init.d/60-debloat-lg-tv undo
```

## Línea de comandos

```powershell
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Simulate
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -CloseBackground -Preload netflix,amazon
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Status
powershell -ExecutionPolicy Bypass -File .\debloat-tv.ps1 -Tv 192.168.1.50 -Undo
```

- `-CloseBackground`: cierra las aplicaciones que se quedan en segundo plano
- `-Keep`: ID de las aplicaciones que deben seguir abiertas, separados por comas
- `-Preload`: ID de las aplicaciones que LG no debe iniciar por su cuenta
- `-Remove`: ID de las aplicaciones que quieres desinstalar
- `-Status`: indica si el script está en marcha y qué ha cerrado desde que arrancó el televisor
- `-Key`: ruta de tu clave SSH, si no está en la ubicación predeterminada

Con cualquiera de las cuatro primeras, el script no hace preguntas y cambia solo lo que indiques. Si lo ejecutas otra vez, los cambios se suman a los anteriores.

## Úsalo con Claude Code, Codex u otra IA de terminal

[`AGENTS.md`](AGENTS.md) explica al agente cómo trabajar en el televisor de forma segura. Codex lo lee automáticamente y Claude Code lo carga mediante `CLAUDE.md`. En cualquier otra herramienta, pídele que lea primero `AGENTS.md`.

```
git clone https://github.com/johhhnny-sins/debloat-lg-tv
cd debloat-lg-tv
```

Inicia tu herramienta en esa carpeta y pega esto:

> Lee AGENTS.md. Mi televisor LG con root está en 192.168.1.50. Ejecuta la simulación, explícame qué hace cada aplicación y pregúntame antes de cambiar nada.

## Comparación con otras herramientas

| Herramienta | Tamaño | Función principal |
|---|---|---|
| **Debloat LG TV** | **0,6 MB** | Cierra aplicaciones en segundo plano para liberar memoria |
| [own-your-glass 0.8.14](https://github.com/JulioFerrero/own-your-glass) | 1,1 MB | Ajustes de privacidad |
| [lg-debloat 0.3](https://github.com/ChrisTitusTech/lg-debloat) | 6,8 MB | Oculta anuncios y promociones |
| [CleanYourTV 1.6.41](https://github.com/lasharor/cleanyourtv-WebOS) | 7,4 MB | Nueva pantalla de inicio, sin anuncios |

Comprobado el 30 de diciembre de 2026. En una prueba, la memoria disponible pasó de 229 a 249 MB. Las otras herramientas hacen más contra los anuncios y por la privacidad.

## Alternativas

| Herramienta | Es mejor si buscas |
|---|---|
| [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) | Una pantalla de inicio nueva, sin anuncios ni telemetría, y memoria comprimida. También puede desactivar la precarga. |
| [lg-debloat](https://github.com/ChrisTitusTech/lg-debloat) | Ocultar los mosaicos publicitarios, desactivar promociones y reconocimiento de contenido, o usarlo desde Linux |
| [own-your-glass](https://github.com/JulioFerrero/own-your-glass) | Privacidad ante todo: micrófonos, rastreo y consentimientos |

Esta herramienta es para televisores con poca memoria: va cerrando las aplicaciones que dejas abiertas.

## FAQ

**¿Puedo usarlo sin root?** No. LG no permite que las aplicaciones normales cierren otras ni que cambien la precarga.

**¿Perderé el punto donde me quedé en Netflix o YouTube?** Si vuelves cuando la aplicación ya se ha cerrado, se abrirá desde la primera pantalla. Tu sesión sigue iniciada.

**¿Puede estropear el televisor?** No modifica el firmware ni las particiones del sistema. Añade un solo script, que se borra al deshacer los cambios. Si el televisor se comporta de forma extraña, ejecuta **Undo.bat** y reinícialo.

**¿Aparece «Cannot connect»?** Comprueba que el televisor esté encendido, que la dirección IP sea correcta y que SSH Server esté activado en Homebrew Channel. SSH no arranca hasta que reinicias el televisor.

**¿Cómo uso una clave SSH en lugar de la contraseña?** Ejecuta `ssh-keygen` en PowerShell y añade el contenido del archivo `.pub` como una línea nueva en `/home/root/.ssh/authorized_keys`, en el televisor. Cuando existe ese archivo, Homebrew Channel desactiva la contraseña predeterminada.

**Una aplicación sigue iniciándose sola.** LG restablece la precarga al arrancar el televisor. El script vuelve a desactivarla en unos 3 minutos y después lo comprueba cada 5. Si CleanYourTV gestiona esa aplicación, cámbiala allí.

**¿Resiste una actualización de firmware?** Una actualización puede eliminar el root y, con él, el script. Homebrew Channel tiene una opción que bloquea las actualizaciones. En nuestro televisor de prueba con webOS 25, esa opción no cubría `nsu.lge.com` ni `snu-dev.lge.com`, y en diciembre de 2026 el televisor siguió ofreciendo webOS 26, sin instalarlo. Mantén desactivadas las actualizaciones automáticas y no aceptes la oferta. También bloqueamos ambas direcciones en `/etc/hosts`. Homebrew Channel regenera ese archivo en cada arranque, así que hay que volver a añadir las líneas cada vez. No hemos confirmado que esto baste para impedir la descarga.

## Más herramientas gratuitas

- [SD Archive](https://github.com/johhhnny-sins/sd-archive/blob/main/README.es.md): Copia tarjetas SD a dos discos y verifica cada archivo
- [Wedding Auto Exposure](https://github.com/johhhnny-sins/lightroom-wedding-auto-exposure/blob/main/README.es.md): Exposición y balance de blancos por lotes en Lightroom Classic, aprendidos de tus propias ediciones
- [RAW Cleanup](https://github.com/johhhnny-sins/raw-cleanup/blob/main/README.es.md): Encuentra las fotos RAW que nunca exportaste y las aparta
- [Photo Archive Shrinker](https://github.com/johhhnny-sins/photo-archive-shrinker/blob/main/README.es.md): Reduce las fotos JPG entregadas a cerca de un tercio, con opción de deshacer
- [Android Photo Backup](https://github.com/johhhnny-sins/android-photo-backup/blob/main/README.es.md): Copia fotos de un móvil Android al PC por USB, con verificación
- [Debloat Android](https://github.com/johhhnny-sins/debloat-android/blob/main/README.es.md): Desactiva el bloatware de Android por ADB, sin root y reversible
- [Live Radio Translator](https://github.com/johhhnny-sins/live-radio-translator/blob/main/README.es.md): Convierte la radio extranjera en texto en tu PC, con un servidor MCP para Claude
- [WordPress Git Backup](https://github.com/johhhnny-sins/wordpress-git-backup/blob/main/README.es.md): Guarda en Git el historial de tus páginas y entradas de WordPress

## Cómo colaborar

Abre un [issue](../../issues) con el modelo del televisor, la versión de webOS y del firmware, lo que funcionó y lo que no. El texto de **Simulate.bat** ayuda. Quita las aplicaciones que prefieras no mostrar y no publiques contraseñas ni claves SSH.

¿Tienes una pregunta o una idea? Escríbela en [Discussions](../../discussions).

## Licencia

[PolyForm Noncommercial 1.0.0](LICENSE). Gratis para uso no comercial. Para uso comercial, pregunta antes en un [issue](../../issues). Proyecto independiente, sin relación con LG, Netflix, Amazon, Google ni el proyecto webosbrew. Úsalo bajo tu responsabilidad.

El funcionamiento del servicio de precarga de LG se conoce gracias a la documentación de [CleanYourTV](https://github.com/lasharor/cleanyourtv-WebOS) (MIT). No se ha copiado código.

El banner usa dos fotos de Pixabay ([foto principal](https://pixabay.com/photos/netflix-peliculas-youtube-digital-3733812/), [pulgar hacia arriba](https://pixabay.com/photos/hand-finger-like-arm-thumbs-up-5983039/)), que siguen sujetas a la [licencia de contenido de Pixabay](https://pixabay.com/service/license-summary/).
