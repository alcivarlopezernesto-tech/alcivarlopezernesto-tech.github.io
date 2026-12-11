---
titulo: "Opus Intempore Electrificado"
sumilla: "Ciclo de dieciséis piezas acusmáticas: las dieciséis partituras de Op. Intempore instrumentadas por síntesis en SuperCollider. Obra derivada, distinta del ciclo original."
meta: "Ciclo acusmático · 2026"
anio: 2026
instrumentacion: "Síntesis estéreo en SuperCollider, sin intérpretes"
duracion: "47 min 46 s"
estado: "Concluido, en publicación"
tipo: "Ciclo acusmático"
piezas: "Dieciséis"
formato: "WAV 48 kHz/24 bits · vídeo 1080p"
licencia: "CC BY-NC-ND 4.0"
datos:
  - ["Tipo|Type", "tipo"]
  - ["Instrumentación|Instrumentation", "instrumentacion"]
  - ["Piezas|Pieces", "piezas"]
  - ["Duración|Duration", "duracion"]
  - ["Formato|Format", "formato"]
  - ["Licencia|License", "licencia"]
  - ["Estado|Status", "estado"]
enlaces:
  - ["Escuchar las dieciséis piezas|Listen to the sixteen pieces", "https://www.youtube.com/playlist?list=PLSpgNrCQYBRY", "youtube"]
  - ["Artículo, motor y mediciones (DOI)|Article, engine and measurements (DOI)", "https://doi.org/10.5281/zenodo.25015749"]
titulo_en: "Opus Intempore Electrificado"
sumilla_en: "A cycle of sixteen acousmatic pieces: the sixteen scores of Op. Intempore instrumented through synthesis in SuperCollider. A derived work, distinct from the original cycle."
meta_en: "Acousmatic cycle · 2026"
estado_en: "Completed, being released"
tipo_en: "Acousmatic cycle"
piezas_en: "Sixteen"
formato_en: "WAV 48 kHz/24-bit · 1080p video"
licencia_en: "CC BY-NC-ND 4.0"
instrumentacion_en: "Stereo synthesis in SuperCollider, no performers"
duracion_en: "47 min 46 s"
---

*Opus Intempore Electrificado* toma las dieciséis partituras del ciclo [Op. Intempore](/obra/op-intempore.html) y las instrumenta con síntesis. No es una versión de aquel ciclo ni su reducción a sintetizador: es otra obra, derivada del mismo material simbólico, con su propio material sonoro. Aquel ciclo se interpreta con piano, ensamble y orquesta; este suena con ondas y ruido, sin intérpretes.

## Cómo se hizo

Cada partitura en MusicXML se convirtió en una lista de eventos: instante de ataque, altura, duración y dinámica. Un motor escrito en SuperCollider asignó a cada evento una forma de onda —seno, sierra, pulso o triangular—, una familia de envolvente —percusiva, sostenida, hinchada o granular—, un paneo que se mueve mientras la nota suena y un envío variable a dos salas de reverberación cuyos parámetros también cambian en el tiempo. Una quinta parte de los eventos, dentro de cada pieza, lleva la envolvente invertida: el ataque crece en lugar de golpear.

El resultado se grabó en tiempo real y se masterizó a −23 LUFS integrados, con filtros de 80 Hz a 18 kHz y fundidos de entrada y salida. Cada pieza tiene su forma de onda, su ruido, su tempo y su duración; ninguna es la repetición de la anterior.

## Las dieciséis piezas

| N.º | Pieza | Onda | Ruido | Duración |
|---|---|---|---|---|
| I | bagatelle | seno | blanco | 2:31 |
| II | viaje a la luna | sierra | rosa | 3:28 |
| III | aparecida | pulso | marrón | 2:44 |
| IV | letargo | triangular | crepitante | 3:16 |
| V | obrero | seno | rosa | 3:00 |
| VI | tulipe | sierra | marrón | 2:33 |
| VII | temporal | pulso | crepitante | 3:25 |
| VIII | paramada del litoral | triangular | blanco | 2:51 |
| IX | cardumen | seno | marrón | 2:37 |
| X | danza | sierra | crepitante | 3:19 |
| XI | escuadrones | pulso | blanco | 2:56 |
| XII | incómoda | triangular | rosa | 3:30 |
| XIII | lobos marinos | seno | crepitante | 2:39 |
| XIV | partida | sierra | blanco | 3:07 |
| XV | ronda | pulso | rosa | 2:34 |
| XVI | impromptu | triangular | marrón | 3:17 |

## Entrega

El ciclo se entrega como másteres WAV de 48 kHz y 24 bits, con copias de escucha en MP3 para teléfono, y con un vídeo por pieza en el que una banda de espectro calculada del propio audio se desplaza sobre fondo negro. Las partituras que sirvieron de origen siguen disponibles en la ficha de [Op. Intempore](/obra/op-intempore.html).

El ciclo completo, en orden, se escucha en la lista [Opus Intempore Electrificado](https://www.youtube.com/playlist?list=PLSpgNrCQYBRY) del canal.

## Licencia

La obra se distribuye bajo licencia *Creative Commons Atribución-NoComercial-SinDerivadas 4.0 Internacional* (CC BY-NC-ND 4.0): puede escucharse, copiarse y compartirse tal cual, citando la autoría, sin uso comercial y sin obras derivadas. El artículo con el método, el motor de síntesis comentado y las mediciones está depositado con identificador permanente: [10.5281/zenodo.25015749](https://doi.org/10.5281/zenodo.25015749).

<!--:en-->

*Opus Intempore Electrificado* takes the sixteen scores of the [Op. Intempore](/obra/op-intempore.html) cycle and instruments them through synthesis. It is not a version of that cycle, nor its reduction to a synthesiser: it is another work, derived from the same symbolic material, with a sound material of its own. That cycle is played by piano, ensemble and orchestra; this one sounds through waveforms and noise, with no performers.

## How it was made

Each MusicXML score was turned into a list of events: attack time, pitch, duration and dynamics. An engine written in SuperCollider gave every event a waveform —sine, saw, pulse or triangle—, an envelope family —percussive, sustained, swelling or granular—, a pan position that moves while the note sounds, and a varying send to two reverberation rooms whose parameters also change over time. One fifth of the events, inside every piece, carry the inverted envelope: the attack grows instead of striking.

The result was recorded in real time and mastered to −23 LUFS integrated, with 80 Hz to 18 kHz filters and fade-in and fade-out. Each piece has its own waveform, noise, tempo and duration; none repeats the previous one.

## The sixteen pieces

The table lists the number, piece, waveform, noise type and duration of each of the sixteen movements.

## Delivery

The cycle is delivered as 48 kHz, 24-bit WAV masters, with MP3 listening copies for phone, and with one video per piece in which a spectrogram band computed from the audio itself scrolls over a black background. The scores that served as the source remain available on the [Op. Intempore](/obra/op-intempore.html) page.

The whole cycle, in order, can be heard in the [Opus Intempore Electrificado](https://www.youtube.com/playlist?list=PLSpgNrCQYBRY) playlist on the channel.

## Licence

The work is released under the *Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International* licence (CC BY-NC-ND 4.0): it may be listened to, copied and shared as it is, with attribution, without commercial use and without derivative works. The article with the method, the commented synthesis engine and the measurements is deposited under a persistent identifier: [10.5281/zenodo.25015749](https://doi.org/10.5281/zenodo.25015749).
