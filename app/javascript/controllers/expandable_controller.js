import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["content", "icon"]
  static values = { expanded: Boolean }

  connect() {
    this.apply()
  }

  toggle() {
    this.expandedValue = !this.expandedValue
    this.apply()
  }

  apply() {
    if (this.expandedValue) {
      this.contentTarget.style.display = "block"
      this.iconTarget.style.transform = "rotate(180deg)"
    } else {
      this.contentTarget.style.display = "none"
      this.iconTarget.style.transform = "rotate(0deg)"
    }
  }
}