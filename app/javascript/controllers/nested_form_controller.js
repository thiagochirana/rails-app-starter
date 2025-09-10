import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["wrapper"]

  add(event) {
    event.preventDefault()
    const template = document.querySelector("#nested-template")
    const clone = template.content.cloneNode(true)
    const timestamp = Date.now()

    // substitui NEW_RECORD por timestamp no HTML
    clone.querySelectorAll("[name], [id], [for]").forEach((el) => {
      if (el.name) el.name = el.name.replace(/NEW_RECORD/g, timestamp)
      if (el.id) el.id = el.id.replace(/NEW_RECORD/g, timestamp)
      if (el.htmlFor) el.htmlFor = el.htmlFor.replace(/NEW_RECORD/g, timestamp)
    })

    this.wrapperTarget.appendChild(clone)
  }

  remove(event) {
    event.preventDefault()
    const wrapper = event.target.closest("[data-nested-form-item]")
    const destroyField = wrapper.querySelector("input[name*='_destroy']")
    if (destroyField) {
      destroyField.value = "1"
      wrapper.hidden = true
    } else {
      wrapper.remove()
    }
  }
}