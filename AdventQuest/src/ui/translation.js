// #region Fordítások betöltése
// const translations = await fetch(
//   import.meta.resolve("./translations.json"),
// ).then((resp) => resp.json());
import translations from "./translations.json" with { type: 'json' }
// #endregion

export default class Translation {
  static dict = null;

  // document.addEventListener("language-change", (e) => {
  //   const lang = e.detail?.lang ?? e.detail;
  //   Translation.updateLanguage(lang);
  // });

  // #region Nyelvváltás kezelése
  static updateLanguage(lang) {
    Translation.dict = translations[lang];
    if (!Translation.dict) return;

    const translateRoot = (root) => {
      root.querySelectorAll("[data-lang]").forEach((el) => {
        const key = el.dataset.lang;
        if (Translation.dict[key]) {
          el.textContent = Translation.dict[key];
        }
      });

      // Belép minden Web Component Shadow DOM-jába is
      root.querySelectorAll("*").forEach((el) => {
        if (el.shadowRoot) {
          translateRoot(el.shadowRoot);
        }
      });
    };

    translateRoot(document);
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