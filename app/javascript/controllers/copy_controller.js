import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="copy"
export default class extends Controller {
  static targets = ["text", "message"]

  copy() {
    const text = this.textTarget.innerText

    navigator.clipboard.writeText(text).then(() => {
      this.messageTarget.classList.remove("hidden")
      setTimeout(() => {
        this.messageTarget.classList.add("hidden")
      }, 1500)
    })
  }
}