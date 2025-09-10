import { Controller } from "@hotwired/stimulus";
import IMask from "imask";

export default class extends Controller {
  static targets = ["moneyInput", "phoneInput", "cnpjInput", "emailInput"];

  connect() {
    this.moneyInputTargets.forEach((field) => {
      IMask(field, {
        mask: "num",
        blocks: {
          num: {
            mask: Number,
            scale: 2,
            signed: false,
            thousandsSeparator: ".",
            padFractionalZeros: true,
            radix: ",",
            normalizeZeros: true,
          },
        },
      });
    });

    this.phoneInputTargets.forEach((field) => {
      IMask(field, {
        mask: [
          "(00) 00000-0000",
          "(00) 0000-0000",
        ]
      });
    });

    this.cnpjInputTargets.forEach((field) => {
      IMask(field, {
        mask: '00.000.000/0000-00',
        lazy: false
      });
    });

    this.emailInputTargets.forEach((field) => {
      field.addEventListener('input', (e) => {
        const email = e.target.value.trim();
        if (email) {
          const isValid = this.validateEmail(email);
          field.setCustomValidity(isValid ? '' : 'Por favor, insira um e-mail válido');
          field.reportValidity();
        }
      });
    });
  }

  validateEmail(email) {
    const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return re.test(String(email).toLowerCase());
  }
}