import { Controller } from "@hotwired/stimulus"

// Hace aparecer los bloques de la página con una animación cuando entran en pantalla,
// tanto al bajar como al subir. El estado oculto y las animaciones viven en 5-motion.css;
// este controlador solo agrega o quita .is-visible y marca por dónde entró el bloque.
//
// - Al bajar, los bloques entran por abajo y suben; al subir, entran por arriba y bajan
//   (data-reveal-from="top").
// - Un bloque que sale por completo de la pantalla se vuelve a ocultar, para animarse de nuevo
//   cuando reentre. Se usan dos observadores: uno para mostrar (con un pequeño margen) y otro
//   para ocultar (solo cuando ya no se ve nada del bloque), así nunca desaparece algo visible.
// - El script del <head> pone html.reveal-ready antes de pintar (solo si no hay "reducir movimiento"),
//   así el contenido nunca se ve primero y se anima después.
// - Los bloques que entran juntos se escalonan con --reveal-delay.
// - Antes de que Turbo guarde la página en caché se quita .is-visible, para que al volver atrás
//   la página también entre animada.
// Mantener sincronizado con 5-motion.css. Solo se observan los bloques de primer nivel;
// los anidados se mueven con su contenedor.
const SELECTOR = ".reveal, .rise-in, .card, .panel, .page-header, .achievement"
const STAGGER_MS = 60
const MAX_STAGGER_STEPS = 6

export default class extends Controller {
  connect() {
    this.items = [ ...this.element.querySelectorAll(SELECTOR) ]
      .filter((el) => !el.parentElement.closest(SELECTOR) && !el.closest("[data-turbo-permanent]"))

    if (!document.documentElement.classList.contains("reveal-ready") || !("IntersectionObserver" in window)) {
      this.items.forEach((el) => el.classList.add("is-visible"))
      return
    }

    this.showObserver = new IntersectionObserver(this.show, { rootMargin: "0px 0px -6% 0px", threshold: 0 })
    this.hideObserver = new IntersectionObserver(this.hide, { rootMargin: "0px", threshold: 0 })
    this.items.forEach((el) => {
      this.showObserver.observe(el)
      this.hideObserver.observe(el)
    })

    this.beforeCache = () => this.items.forEach((el) => el.classList.remove("is-visible"))
    document.addEventListener("turbo:before-cache", this.beforeCache)
  }

  disconnect() {
    this.showObserver?.disconnect()
    this.hideObserver?.disconnect()
    if (this.beforeCache) document.removeEventListener("turbo:before-cache", this.beforeCache)
  }

  show = (entries) => {
    let step = 0
    entries
      .filter((entry) => entry.isIntersecting && !entry.target.classList.contains("is-visible"))
      .sort((a, b) => a.boundingClientRect.top - b.boundingClientRect.top || a.boundingClientRect.left - b.boundingClientRect.left)
      .forEach((entry) => {
        const el = entry.target
        // Entra por arriba si su borde superior está sobre el viewport (se está subiendo).
        el.dataset.revealFrom = entry.boundingClientRect.top < 0 ? "top" : "bottom"
        el.style.setProperty("--reveal-delay", `${Math.min(step++, MAX_STAGGER_STEPS) * STAGGER_MS}ms`)
        el.classList.add("is-visible")
      })
  }

  hide = (entries) => {
    entries
      .filter((entry) => !entry.isIntersecting && entry.target.classList.contains("is-visible"))
      .forEach((entry) => entry.target.classList.remove("is-visible"))
  }
}
