import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["sidebar", "openButton", "closeButton"]

  connect() {
    this.updateButtons()
  }

  toggle() {
    this.sidebarTarget.classList.toggle("-translate-x-full")
    this.updateButtons()
  }

  updateButtons() {
    const isOpen = !this.sidebarTarget.classList.contains("-translate-x-full")

    if (this.hasOpenButtonTarget) {
      this.openButtonTarget.classList.toggle("hidden", isOpen)
    }

    if (this.hasCloseButtonTarget) {
      this.closeButtonTarget.classList.toggle("hidden", !isOpen)
    }
  }
}
