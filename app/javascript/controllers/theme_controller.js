import { Controller } from "@hotwired/stimulus"

// Recuerda el tema elegido (claro/oscuro) entre recargas usando localStorage.
// El CSS funciona igual sin JS (:root:has(#theme-toggle:checked)); este controlador solo
// guarda la elección y la marca en <html data-theme>, que el script del <head> aplica
// antes de pintar para evitar un destello del modo claro.
export default class extends Controller {
  static values = { key: { type: String, default: "theme" } }

  connect() {
    this.element.checked = document.documentElement.dataset.theme === "dark"
  }

  toggle() {
    const theme = this.element.checked ? "dark" : "light"
    document.documentElement.dataset.theme = theme
    try {
      localStorage.setItem(this.keyValue, theme)
    } catch {
      // Navegación privada o almacenamiento bloqueado: el tema dura solo esta sesión.
    }
  }
}
