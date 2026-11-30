# Lo que falta para que el sitio aparezca al buscar el nombre

Estado al 29 de noviembre de 2026. Los cuatro arreglos técnicos ya están publicados y
comprobados en vivo; lo que sigue necesita tu cuenta o tu tarjeta.

## Hecho y verificado en el sitio publicado

1. **El nombre va en el título de todas las páginas.** Portada:
   «Ernesto Alcívar López — compositor, arreglista y docente». Las demás:
   «Obra — Ernesto Alcívar López», «Sobre — Ernesto Alcívar López», y así.
2. **Encabezado principal con el nombre.** La portada abre con un `h1` que dice
   «Ernesto Alcívar López»; el lema de la casa quedó debajo, como línea de entrada.
3. **Datos estructurados de persona.** El sitio declara ahora una entidad `Person` con el
   nombre, el oficio, la ciudad, el correo y los enlaces a YouTube y Telegram. Es lo que
   permite que Google entienda que el nombre y el sitio son la misma persona.
4. **Los dos idiomas declarados.** Cada página avisa a los buscadores de que existe versión
   en español, versión en inglés y una dirección por defecto (`hreflang`).

## Lo que falta, en orden

### 1. Comprar el dominio (tu tarjeta)

Un dominio corto y propio, por ejemplo `cadenzainc.com`. Cuesta entre diez y quince dólares
al año. Con el dominio comprado, en este proyecto basta con ponerlo en `marca.yml`:

```yaml
sitio:
  dominio: "cadenzainc.com"
```

El generador cambia entonces las direcciones canónicas, el mapa del sitio, la imagen de
vista previa y los datos estructurados, y crea el archivo `CNAME` que GitHub Pages necesita.
Después hay que apuntar el DNS del proveedor a GitHub (cuatro registros `A` para el dominio
y un `CNAME` para `www`). Eso lo dejo escrito paso a paso cuando el dominio exista.

### 2. Dar de alta el sitio en Search Console (tu cuenta de Google)

1. Entrar en `search.google.com/search-console` con tu cuenta.
2. «Añadir propiedad» → tipo *Prefijo de URL* → `https://alcivarlopezernesto-tech.github.io/`
   (o el dominio, cuando exista).
3. Verificar. La forma más simple en GitHub Pages es la etiqueta HTML: Google da una línea
   `<meta name="google-site-verification" content="...">` que se pega en `plantillas/base.html`,
   se recompila y se publica con `publicar_sitio`.
4. En «Sitemaps», enviar `sitemap.xml`.
5. En «Inspección de URL», pegar la dirección de la portada y pedir «Solicitar indexación».

No puedo hacerlo yo: exige tu cuenta y yo no entro con claves ajenas. Cuando tengas el
código de verificación, lo pego, publico y confirmo.

### 3. Enlaces desde fuera (esto es lo que más pesa)

Un nombre posiciona por lo que otros sitios dicen de él, no por lo que el sitio dice de sí
mismo. Cada uno de estos debe apuntar al sitio:

- Descripción del canal de YouTube.
- Perfil de LinkedIn.
- Biografía de Instagram, cuando exista la cuenta profesional.
- ORCID, si lo tienes o lo abres.
- Firma en los PDF institucionales que ya circulan.

## Cómo saber si funcionó

En Search Console, sección «Rendimiento»: aparecerán las búsquedas por «Ernesto Alcívar
López» y por «Cadenza Inc.». La indexación tarda de días a semanas; el posicionamiento por
nombre propio, con enlaces desde fuera, suele llegar en el primer mes.
