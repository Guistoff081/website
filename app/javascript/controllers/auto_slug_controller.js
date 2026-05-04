import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["title", "slug"]

  connect() {
    this.locked = this.slugTarget.value.length > 0
  }

  generateSlug() {
    if (this.locked) return

    this.slugTarget.value = this.parameterize(this.titleTarget.value)
  }

  lockSlug() {
    this.locked = true
  }

  parameterize(str) {
    return str
      .normalize("NFD")
      .replace(/[\u0300-\u036f]/g, "")
      .toLowerCase()
      .replace(/[^a-z0-9\s-]/g, "")
      .trim()
      .replace(/[\s-]+/g, "-")
  }
}
