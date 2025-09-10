import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "iconOpen", "iconClosed"]

  connect() {
    this.showing = false
    this.update()
  }

  toggle() {
    this.showing = !this.showing
    this.update()
  }

  update() {
    this.inputTarget.type = this.showing ? "text" : "password"
    this.iconOpenTarget.classList.toggle("hidden", !this.showing)
    this.iconClosedTarget.classList.toggle("hidden", this.showing)
  }
}
