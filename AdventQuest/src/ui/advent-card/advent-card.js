import { BUILD_ID } from '../def.js'
import MessageBox from "../../../../JsLib/components/message-box/message-box.js";
import Translation from '../translation.js'
import WebComponent from '../../../../JsLib/components/web-component.js';

class AdventCard extends WebComponent {
	#initialized = false;
	#cardData;

	constructor(cardData) {
		super({
			'css': new URL(`./advent-card.css?v=${BUILD_ID}`, import.meta.url).href,
			'template': new URL(`./advent-card.html?v=${BUILD_ID}`, import.meta.url).href
		});
		this.#cardData = cardData;
	}
	
	// #region Inicializálás és DOM felépítés
	initializeDom() {
		super.initializeDom()

		if (!this.#cardData || typeof this.#cardData !== "object") {
			console.warn("AdventCard: érvénytelen vagy hiányzó cardData.", this.#cardData);
			this.dataset.state = "locked";
			return;
		}

		// Állapot beállítása és zárolt jelzés hozzáadása
		this.dataset.state = this.#cardData.state ?? "locked";
		const dateElem = this.shadowRoot.querySelector('[data-field="date"]');
		if (this.dataset.state === "locked" && dateElem) {
			dateElem.textContent += "🔒";
		}

		this.#setupCardFlip();
		this.#populateFields();
		this.#setupSubmitButton();
	}
	// #endregion

	// #region Eseménykezelők és mezők feltöltése
	#setupCardFlip() {
		if (this.dataset.state === "locked") return;

		this.addEventListener("click", (e) => {
			if (e.composedPath()[0] !== this) return;
			this.classList.toggle("flipped");
		});
	}

	#populateFields() {
		for (const [key, value] of Object.entries(this.#cardData)) {
			if (value === null || value === undefined || value === "") continue;

			const elem = this.shadowRoot.querySelector(`[data-field="${key}"]`);
			if (!elem) continue;

			switch (key) {
				case 'options':
					if (this.dataset.state === "closed") continue;

					const opts = String(value)
						.split(";")
						.map((opt) => opt.trim())
					//.filter(Boolean);

					if (!opts.length) continue;

					elem.innerHTML = opts
						.map((opt) => `<option value="${opt}">${opt}</option>`)
						.join("");

					if (this.#cardData.answer) {
						elem.disabled = true;
						elem.value = this.#cardData.answer;
					}
					break
				case 'image':
					elem.onerror = () => {
						console.warn(`Hibás képútvonal: ${elem.src}`);
						elem.closest(".image-wrapper")?.setAttribute("hidden", "");
						elem.hidden = true;
					};
					elem.src = String(value).startsWith("http") ? value : `./assets/${value}`;
					break
				case 'answer':
					elem.parentElement.hidden = false
					elem.textContent = value;
					break
				case 'correct':
					elem.parentElement.hidden = false
					elem.textContent = value;
					break
				default:
					elem.textContent += value;
			}

			elem.hidden = false;
		}
	}

	#setupSubmitButton() {
		const btSendAnswer = this.shadowRoot.querySelector(".btSendAnswer");
		if (!btSendAnswer) return;

		if (this.dataset.state !== "open" || this.#cardData.answer) {
			btSendAnswer.remove();
			return;
		}

		btSendAnswer.addEventListener("click", async () => {
			const selectElem = this.shadowRoot.querySelector('[data-field="options"]');
			const answer = selectElem?.value;

			if (!answer) {
				MessageBox.showModal(Translation.dict['nav-answer-msg']);
				return;
			}

			let isConfirmed = await MessageBox.showModal(
				Translation.dict['nav-confirm-msg'], '',
				`${Translation.dict['yes']}|${Translation.dict['no']}`)
			if (isConfirmed.response != '1') return

			btSendAnswer.disabled = true;
			if (selectElem) selectElem.disabled = true;

			this.dispatchEvent(
				new CustomEvent("answer-submitted", {
					detail: {
						id: this.#cardData.id,
						date: this.#cardData.date,
						answer,
					},
					bubbles: true,
					composed: true,
				}),
			);
			this.dataset.state = "closed";
			this.#cardData.state = "closed";
			this.classList.toggle("flipped");
		});
	}
	// #endregion
}

if (!customElements.get("advent-card")) {
	customElements.define("advent-card", AdventCard);
}

export default AdventCard;