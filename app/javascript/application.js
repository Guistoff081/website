// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

import "trix"
import "@rails/actiontext"

// Override Turbo's default browser confirm with a daisyUI modal dialog
Turbo.config.forms.confirm = (message, element) => {
  const dialog = document.getElementById("confirm-dialog")
  if (!dialog) return Promise.resolve(false)

  dialog.querySelector("[data-confirm-message]").textContent = message

  return new Promise((resolve) => {
    const accept = dialog.querySelector("[data-confirm-accept]")
    const cancel = dialog.querySelector("[data-confirm-cancel]")

    const cleanup = () => {
      accept.removeEventListener("click", onAccept)
      cancel.removeEventListener("click", onCancel)
      dialog.close()
    }

    const onAccept = () => { cleanup(); resolve(true) }
    const onCancel = () => { cleanup(); resolve(false) }

    accept.addEventListener("click", onAccept, { once: true })
    cancel.addEventListener("click", onCancel, { once: true })

    dialog.showModal()
  })
}
