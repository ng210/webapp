const _translations = await fetch(import.meta.resolve("./translations.json"))
						.then(resp => resp.json());

export default class Translation {
	static dict = null;

	// document.addEventListener("language-change", (e) => {
	//   const lang = e.detail?.lang ?? e.detail;
	//   Translation.updateLanguage(lang);
	// });

	// #region Nyelvváltás kezelése
	static updateLanguage(lang, root = document) {
		Translation.dict = _translations[lang];
		if (!Translation.dict) return;

		const translateRoot = elem => {
			const elements = elem.querySelectorAll("[data-lang]")
			elements.forEach((el) => {
				const tokens = el.dataset.lang.split(':');
				let target = 'textContent'
				let key = tokens[0]
				if (tokens.length > 1) {
					[target, key] = tokens
				}

				if (Translation.dict[key]) {
					el[target] = Translation.dict[key];
				}
			});

			// Belép minden Web Component Shadow DOM-jába is
			elem.querySelectorAll("*").forEach((el) => {
				if (el.shadowRoot) {
					translateRoot(el.shadowRoot);
				}
			});
		};

		translateRoot(root);
	}
	// #endregion

	// setTimeout(() => {
	//   document.dispatchEvent(
	//     new CustomEvent("language-change", {
	//       detail: { lang: appsettings.lang },
	//     }),
	//   );
	// }, 500);
}