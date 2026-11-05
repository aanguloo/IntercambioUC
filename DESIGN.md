# DESIGN.md — IntercambiosUC · Neumorfismo

Fuente: Figma `q9bOZt7KiqPVy0cXFHDd59` (pantallas "IntercambiosUC · … · Claro/Oscuro").
Implementación: CSS puro con custom properties, sin preprocesador ni framework.
Archivos en `app/assets/stylesheets/` (Propshaft los carga en orden alfabético):

| Archivo | Capa | Contenido |
|---|---|---|
| `0-layers.css` | — | orden de capas: `tokens, base, layout, components, motion, utilities` |
| `1-tokens.css` | tokens | color, sombra, forma, espaciado, tipografía, movimiento (claro + oscuro) |
| `2-base.css` | base | `@font-face`, reset, elementos nativos y formularios |
| `3-layout.css` | layout | contenedor, navbar, subnav, pie, grillas · utilities |
| `4-components.css` | components | botones, paneles, tarjetas, badges, chips, campos, flash, etc. |
| `5-motion.css` | motion | keyframes, view transitions, scroll-driven, reduced-motion |
| `application.css` | components | estilos de funcionalidades puntuales (logros) |

Regla: las vistas usan **clases y tokens**, nunca valores sueltos ni estilos inline. La única
excepción es `style="--i: N"` / `--pct`, que pasa datos a la animación y a las estrellas.

## Principio neumorfista
El fondo y las superficies comparten el mismo tono. La profundidad viene de una **sombra doble**:
luz arriba a la izquierda y sombra abajo a la derecha.

- **Elevado (outset):** estado en reposo de botones, tarjetas, inputs y chips.
- **Presionado (inset):** `:active`, `:checked`, `:focus` de inputs y la página actual en el subnav.
- Un borde de 1px (`--border`) mantiene el contraste de los contornos, porque la sombra sola no basta para WCAG.

## Color
**Modo claro por defecto.** El oscuro se activa con el interruptor del navbar (`shared/_theme_toggle`):
un checkbox `#theme-toggle` y la regla `:root:is([data-theme="dark"], :has(#theme-toggle:checked))` en `1-tokens.css`.
- Sin JS el interruptor igual funciona (`:has`), y `data-turbo-permanent` lo conserva al navegar con Turbo.
- `app/javascript/controllers/theme_controller.js` (Stimulus) guarda la elección en `localStorage` y marca `<html data-theme>`.
- Un script de una línea en el `<head>` del layout aplica el tema guardado antes de pintar, así no hay destello del modo claro.
Los colores se funden en `--dur-theme` (450ms) gracias a `--theme-transition`.

| Token | Claro | Oscuro | Rol |
|---|---|---|---|
| `--bg` | `#f7fafc` | `#0f1720` | fondo de página |
| `--surface` | `#ffffff` | `#0f1720` | paneles, tarjetas, inputs |
| `--sunken` | `#eaf1f6` | `#1b2a36` | chips en reposo, zonas hundidas |
| `--border` | `#d6e5ee` | `#1f2a35` | contorno de 1px |
| `--text` | `#142e42` | `#eef8ff` | texto principal |
| `--muted` | `#526b7d` | `#aac1d1` | texto secundario (≥ 5:1) |
| `--accent` | `#087bae` | `#83d7f7` | acciones, links, foco, estado activo |
| `--accent-ink` | `#ffffff` | `#0f1720` | texto sobre el acento (≈ 4.9:1 / 11:1) |
| `--accent-soft` | `#d8f0fc` | `#193d54` | avisos, avatar |
| `--accent-strong` | `#c9edfd` | `#1b4963` | bloque de llamada a la acción |
| `--success` / `-soft` | `#1f7a55` / `#dff3ea` | `#7fd8ad` / `#12352a` | Disponible, Completada |
| `--danger` / `-soft` | `#b42318` / `#fdecea` | `#ff8a80` / `#3a1a1a` | Eliminar, errores |

Badges de modalidad: Préstamo usa el acento, Intercambio violeta y Servicio ámbar. Todos pasan AA sobre `--sunken`.

## Sombras
| Token | Uso |
|---|---|
| `--shadow-out-sm` | inputs, chips, badges (`-3/-3/8` luz · `4/4/10` sombra) |
| `--shadow-out` | botones y tarjetas (`-6/-6/14` · `7/7/16`) |
| `--shadow-out-lg` | paneles, hover de botones y tarjetas (`-8/-8/18` · `10/10/22`) |
| `--shadow-in` | estado presionado (inset en ambas direcciones) |
| `--shadow-panel` | cabecera (luz arriba, sombra abajo) |
| `--ring` | anillo de foco: acento al 35% |

En oscuro, la luz es `rgb(255 255 255 / .08)` y la sombra `rgb(11 20 28 / .6)`.

## Tipografía
DM Sans variable (100–1000), alojada en el proyecto (`app/assets/fonts`, OFL).

| Token | Tamaño | Uso |
|---|---|---|
| `--fs-4xl` | clamp(40→64px) / 1.1 / 700 | H1 hero |
| `--fs-3xl` | clamp(30→40px) / 1.1 / 600 | H2 de sección |
| `--fs-2xl` | clamp(26→36px) | títulos de página interna |
| `--fs-xl` | 20px / 700 | títulos de tarjeta |
| `--fs-lg` | 18px / 1.6 | lead |
| `--fs-md` | 16px / 1.5 | cuerpo |
| `--fs-sm` | 14px / 600 | labels, botones |
| `--fs-xs` | 12px | eyebrow (700, mayúsculas, +0.1em), metadatos |

## Espaciado y forma
- Escala base 4px: `--s-1` 4 · `--s-2` 8 · `--s-3` 12 · `--s-4` 16 · `--s-5` 20 · `--s-6` 24 · `--s-7` 32 · `--s-8` 40 · `--s-9` 56 · `--s-10` 72.
- Ancho máximo `--page-max` 1280px. Margen lateral `--page-pad` clamp(16px, 5vw, 80px).
- Radios: `--r-xs` 6 · `--r-sm` 10 (emblema) · `--r-md` 16 · 18 (botones e inputs) · `--r-lg` 24 (tarjetas) · `--r-xl` 28 (paneles) · `--r-pill`.

## Movimiento
| Token | Valor | Uso |
|---|---|---|
| `--dur-fast` | 180ms | press, cambio de sombra |
| `--dur-base` | 260ms | hover de botones, chips, badges |
| `--dur-slow` | 360ms | hover de tarjetas, interruptor |
| `--dur-enter` | 650ms | entrada de tarjetas y paneles |
| `--dur-theme` | 450ms | cambio claro/oscuro |
| `--ease-out` | `cubic-bezier(.33,1,.68,1)` | entradas: ease-out cubic, desacelera parejo |
| `--ease-in-out` | `cubic-bezier(.65,0,.35,1)` | salidas, loops, tema |
| `--ease-smooth` | `cubic-bezier(.25,.8,.25,1)` | elevaciones, sin sobrepasar (sin rebote) |
| `--lift` / `--lift-card` / `--rise` | -3px / -6px / 16px | hover de botón / de tarjeta / entrada |
| `--stagger` | 60ms | retraso por índice (`--i`) |
| `--flash-hold` | 6s | tiempo visible del flash |

Reglas:
1. Se anima `transform` y `opacity`. `box-shadow` solo transiciona en dos casos: al presionar
   (outset → inset, `--dur-fast`) y al cambiar de tema (`--theme-transition`).
2. La sombra grande del hover de tarjetas está pre-renderizada en `::before` y solo se anima su opacidad.
3. El skeleton desplaza un degradado con `transform` (sin animar `background-position`).
4. Nunca `transition: all`.
5. `prefers-reduced-motion: reduce` quita desplazamientos, loops y view transitions. El flash igual se oculta, solo con fundido.
6. **Aparición al entrar en pantalla, al bajar y al subir** (`reveal_controller.js`, en `<main data-controller="reveal">`):
   los bloques de primer nivel (`.card`, `.panel`, `.page-header`, `.reveal`, `.rise-in`, `.achievement`) quedan ocultos y
   entran al aparecer en pantalla: al bajar suben (`rise-in`); al subir bajan (`rise-in-down`, `data-reveal-from="top"`).
   Al salir por completo de la pantalla se ocultan otra vez para volver a animarse. Los anidados se mueven con su contenedor.
   El selector está en `reveal_controller.js` y `5-motion.css`, y debe coincidir.
   Dos observadores: uno muestra (margen inferior -6%) y otro oculta (solo cuando ya no se ve nada).
   Los bloques que entran juntos se escalonan con `--reveal-delay` (60ms).
   El script del `<head>` pone `html.reveal-ready` antes de pintar. Si el JS falla, `reveal-failsafe` muestra todo a los 3s.
   Con "reducir movimiento" no se oculta nada.
7. **Cambio de página:** `<meta name="turbo-cache-control" content="no-preview">` evita que Turbo muestre la versión en caché
   antes de la real. Antes de guardar en caché se quitan las clases `.is-visible`, para que "atrás" también entre animado.
8. **Sin View Transitions:** la entrada de cada bloque ya hace de transición. El fundido cruzado encima duplicaba la cabecera
   (el link activo cambia) y dejaba un parpadeo al terminar. Tampoco `scroll-behavior: smooth` en `html`: Turbo lleva la página
   al tope con `scrollTo` y, con scroll suave, toda la página se desplazaba durante el cambio. `scrollbar-gutter: stable`
   evita saltos laterales. Los links del subnav reservan el ancho de su versión en negrita (`::after` con `data-text`),
   así ninguno cambia de ancho al cambiar el link activo. Ninguna curva sobrepasa su destino.
9. JS mínimo y aislado: `theme_controller.js` (tema) y `reveal_controller.js` (apariciones). Sin ellos la página
   funciona y se ve completa; las entradas usan `@keyframes` con `--i` desde ERB.

### Feedback y microinteracciones
| Dónde | Animación | Técnica |
|---|---|---|
| Botón de envío | spinner mientras Turbo envía (`form[aria-busy]`) | `::after` + `spin`, también con reduced-motion |
| Campos y avisos con error | sacudida única (`shake`, 420ms) | `[aria-invalid]`, `.field_with_errors`, `.notice--danger[role=alert]` |
| Flash | barra que se vacía durante `--flash-hold` | `::after` con `scaleX`, se pausa con hover/foco |
| Estrellas y barras | se rellenan al aparecer su bloque | `clip-path` / `scaleX` con retraso tras el reveal |
| Chat | propias desde la derecha, ajenas desde la izquierda | `slide-from-right/left` |
| Cabecera | la sombra crece al bajar | `::after` pre-renderizado + `animation-timeline: scroll()` |
| Íconos | `+` gira, enviar avanza, papelera se sacude, lápiz se inclina | clase `icon--<nombre>` que agrega `icon()` |

## Componentes
| Clase | Variantes | Estados |
|---|---|---|
| `.btn` | `--primary`, `--ghost`, `--danger`, `--sm`, `--lg` | hover: lift + sombra mayor · active: inset + scale .98 · focus: ring · disabled |
| `input`, `select`, `textarea` | estilo base global | focus-visible: inset + ring + borde acento |
| `.panel` | `--sm`, `--sunken` | — |
| `.card` | `--interactive` | hover/focus-within: lift 4px + sombra |
| `.post-card` | partial `shared/_post_card` | imagen con zoom y skeleton detrás |
| `.badge` | `--prestamo/--intercambio/--servicio/--success/--danger/--neutral/--count/--eyebrow/--pulse` | hover lift 1px |
| `.chip` | radio o checkbox + `.chip__label` | hover lift · focus ring · checked: acento + inset + punto |
| `.field` | `__hint`, `__error`, `--inline` | — |
| `.flash` | `--notice`, `--alert` | entra, espera 5s y se oculta. Pausa con hover o foco |
| `.notice` | `--danger` | avisos en línea |
| `.avatar` | `--lg` | iniciales |
| `.stars` | `--pct` | estrellas de calificación con CSS |
| `.skeleton` | `.skeleton-line` | shimmer |

Helpers (`app/helpers/ui_helper.rb`): `icon`, `modalidad_badge`, `estado_badge`, `nav_link`,
`avatar`, `stagger`, `stars`, `post_cover`, `landing_posts`.

## Íconos e imágenes
- Íconos Lucide (trazo 1.8) en `app/assets/images/icons/`. Se insertan inline con `icon("nombre")`, heredan
  `currentColor` y son `aria-hidden` salvo que se pase `label:`.
- Fotos de la landing en `app/assets/images/landing/` (del Figma). Las imágenes de las publicaciones son de los usuarios.

## Accesibilidad
- Contraste AA en ambos modos (ver la tabla de color). El texto sobre el acento usa `--accent-ink`.
- Foco siempre visible: `:focus-visible` con outline o `--ring`.
- Todos los campos tienen `<label>`. Los chips son radios reales dentro de un `<fieldset>` con `<legend>`.
- `aria-current="page"` en el subnav. Link "Saltar al contenido". El flash usa `role="status"` (alerta: `role="alert"`).
