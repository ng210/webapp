import { BUILD_ID } from './def.js'
import WebApp from "../../../JsLib/components/web-app.js";
import MessageBox from "../../../JsLib/components/message-box/message-box.js";
import AdventCard from "./advent-card/advent-card.js";
import Translation from "./translation.js"
import AccessControl from "../../../JsLib/access-control.js";
import ResultList from './result-list/result-list.js';

const appSettings = await fetch(`./appsettings.json?v=${BUILD_ID}`).then(resp => resp.json())

// WebApp.addErrorTracking('https://localhost:44347/errortrk')

class AdventApp extends WebApp {
	#cards
	#resultList = null
	// #loginContainer;
	// #contentContainer;

	constructor() {
		super(appSettings);
	}

	initializeDom() {
		super.initializeDom();
		// this.#contentContainer = this.shadowRoot.querySelector(".content-view");
		// this.#loginContainer = this.shadowRoot.querySelector(".login-container");
		this.addView('login', '.login.view')
		this.addView('appmenu', 'app-menu')
		this.addView('content', '.content.view')
		this.addView('results', '.results.view')
		this.showView('appmenu', false)
		this.showView('content', false)
		this.showView('results', false)
		this.#resultList = this.shadowRoot.querySelector('result-list')

		Translation.updateLanguage(appSettings.lang)
		AccessControl.updateElements(this.shadowRoot, this.getJwtPayload())

		this.shadowRoot.querySelector('#nav-home').addEventListener(
			'click',
			() => {
				this.showView('content')
				this.showView('results', false)
			})

		this.shadowRoot.querySelector('#nav-results').addEventListener(
			'click',
			() => {
				this.apiClient.get('results')
					.then(data => {
						this.showView('content', false)
						this.showView('results')
						this.#resultList.data = data
						Translation.updateLanguage(appSettings.lang, this.getView('results'))
					})
					.catch(err => MessageBox.showModal(err.message, 'Hiba'));
				
			})

		this.shadowRoot.querySelector('#nav-exit').addEventListener(
			'click',
			() => {
				MessageBox.showModal(
					Translation.dict['nav-kilepes-msg'],
					Translation.dict['nav-kilepes'],
					`${Translation.dict['yes']}|${Translation.dict['no']}`)
					.then(resp => {
						if (resp.response == '1') {
							this.apiClient.delete('auth');
							document.location.reload();
						}
					})
			});

		MessageBox.setCssProperties({
			'font-size': '2.0rem',
			'bg-colorLight': '#fecc',
			'bg-colorDark': '#8768',
			'transparency': 0.2
		})

		MessageBox.setOverlayColor('#210c')

		this.loadCards()
			.then(() => {
				this.showView('appmenu')
				this.showView('content')
				this.createCards()
			})
			.catch(err => MessageBox.showModal(err.message, 'Hiba'));
	}

	//#region Authentication
	authRequiredHandler(event) {
		this.showView('login')
		this.showView('appmenu', false)
		this.showView('content', false)
		event.detail.resolve({
			// autentikáció típusa
			type: appSettings.authType,
			// a bejelentkező felületet tartalmazó elem
			container: this.shadowRoot.querySelector('.login-container'),
			// a google autentikációhoz kell a kliens id
			clientId: appSettings['google_client_id'],
			language: appSettings.lang
		})
	}

	authCompletedHandler(event) {
		this.showView('login', false)
		AccessControl.updateElements(this.shadowRoot, event.token)
		if (event.detail.error) {
			MessageBox.showModal(event.detail.error, 'Hiba')
		}
	}
	//#endregion

	//#region Advent Cards
	async loadCards() {
		// const devCards = await fetch("cards.json")
		//   .then((resp) => {
		//     if (!resp.ok) throw new Error("Nem sikerült betölteni a kártyákat");
		//     return resp;
		//   })
		//   .then((resp) => resp.json());
		// console.log(devCards);
		const cards = await this.apiClient.get('cards')
		this.#cards = cards;
		//console.log(cards);
	}

	createCards() {
		let view = this.getView('content')
		this.#cards.map((data) => {
			const card = new AdventCard(data);
			view.appendChild(card);
			card.isInitialized().then( () => Translation.updateLanguage(appSettings.lang, card.shadowRoot))
			//Translation.updateLanguage(appSettings.lang, card.shadowRoot)
			card.addEventListener("answer-submitted", (e) => {
				//customevent-listener -> api hívás helye/módja
				console.log(e.detail.id, e.detail.date, e.detail.answer);
				this.apiClient.post('cards', { id: e.detail.id, questionDate: e.detail.date, answer: e.detail.answer })
			});
		});
	}
	//#endregion
}

customElements.define("advent-app", AdventApp);
