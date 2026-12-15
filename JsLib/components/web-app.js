import WebComponent from './web-component.js'
import ApiClient from '../apiclient/apiclient.js'

export default class WebApp extends WebComponent {
    //#region Properties
    static #defaultSettings = {
        apiUrl: '',
        authUrl: '',

        'css': './style.css',
        'template': './template.html'
    }

    #apiClient = null
    get apiClient() { return this.#apiClient }

    #settings = null
    get settings() { return this.#settings }

    #components = null
    get components() {
        if (this.#components == null && this.initialized) {
            this.#components = new Map()
            for (let e of this.shadowRoot.querySelectorAll('[name]')) {
                if (e.tagName.includes('-')) {
                    this.#components.set(e.name, e)
                }
            }
        }

        return this.#components
    }

    #authRequiredListener = event => this.authRequiredHandler(event)
    #authCompletedListener = event => this.authCompletedHandler(event)

    #unhandledRejectionListener = event => {
        this.handleError(event.reason)
    }

    handleError(error) {
        console.error(error)
    }
    //#endregion

    //#region Views
    #views = new Map()

    addView(name, selector) {
        const element = this.shadowRoot.querySelector(selector)

        if (!element) {
            throw new Error(`View "${name}" not found: ${selector}`)
        }

        if (this.#views.has(name)) {
            throw new Error(`View "${name}" already exists.`)
        }

        this.#views.set(name, element)
        element.hidden = true

        return element
    }

    getView(name) {
        const view = this.#views.get(name)
        if (!view) {
            throw new Error(`View "${name}" not found.`)
        }
        return view
    }

    showView(name, isVisible = true) {
        const view = this.getView(name)
        view.hidden = !isVisible
    }
    //#endregion

    constructor(settings) {
        settings = {
            ...WebApp.#defaultSettings,
            ...settings
        }

        settings.apiUrl = new URL(settings.apiUrl).href,
        settings.authUrl = settings.authUrl,
        settings.css = new URL(settings.css, document.location.href).href,
        settings.template = new URL(settings.template, document.location.href).href

        super(settings)
        this.#settings = settings
        this.#apiClient = new ApiClient(settings)
        if (this.#settings.trackErrors) {
            WebApp.addErrorTracking(this.#settings.trackErrors)
        }
    }

    //#region WebComponent overrides
    connectedCallback() {
        super.connectedCallback()
        document.addEventListener('auth-required', this.#authRequiredListener)
        document.addEventListener('auth-completed', this.#authCompletedListener)
    }

    disconnectedCallback() {
        document.removeEventListener(this.#authRequiredListener)
    }

    initializeDom() {
        super.initializeDom()
    }

    update() {

    }

    attributeChangedCallback(name, oldValue, newValue) {

    }

    authRequiredHandler(event) {
        event.detail.resolve({})
    }

    authCompletedHandler(event) {
        if (event.detail.success) {

        }
        if (event.detail.error) {

        }
    }
    //#endregion

    static addErrorTracking(setting = 'alert') {
        const reportError = (sl => {
            if (sl.toLowerCase() === 'alert') {
                return (type, message, details = {}) => {
                    alert(`(${location.href})[${type}]\n${message}\n${JSON.stringify(details, null, 2)}`)
                }
            } else if (sl.toLowerCase() === "console") {
                return (type, message, details = {}) => {
                    console.info(`(${location.href})[${type}]\n${message}\n${JSON.stringify(details, null, 2)}`)
                }
            } else {
                return (type, message, details = {}) => {
                    fetch(setting, {
                        method: "POST",
                        headers: { "Content-Type": "application/json" },
                        body: JSON.stringify({ type, message, details }),
                        keepalive: true
                    })
                    .catch(err => alert("Error tracking failed:\n" + JSON.stringify(err)))
                }
            }
        })(setting)

        // JavaScript futási hibák
        window.addEventListener(
            'component-error',
            event => reportError(
                        'error',
                        event.detail.message || "Unknown error",
                        {
                            url: event.detail.filename || event.target?.src || event.target?.href,
                            line: event.detail.lineno,
                            column: event.detail.colno,
                            stack: event.detail?.stack
                        }),
            true
        )

        window.addEventListener(
            'error',
            event => reportError(
                        'error',
                        event.message || "Unknown error",
                        {
                            url: event.filename || event.target?.src || event.target?.href,
                            line: event.lineno,
                            column: event.colno,
                            stack: event.error?.stack
                        }),
            true
        )

        // Nem kezelt Promise hibák
        window.addEventListener(
            'unhandledrejection',
            event => reportError(
                        'unhandledrejection',
                        event.reason?.message || String(event.reason),
                        {
                            stack: event.reason?.stack
                        })
        )

        // DOM betöltése
        document.addEventListener(
            'DOMContentLoaded',
            () => {
            reportError("Lifecycle", "DOMContentLoaded")
        })

        // Teljes oldal betöltése
        window.addEventListener("load", () => {
            reportError("Lifecycle", "Window load")
        })

        // Oldal elhagyása
        window.addEventListener("beforeunload", () => {
            reportError("Lifecycle", "Before unload")
        })
        window.addEventListener("unload", () => {
            reportError("Lifecycle", "Unload")
        })
    }

    getJwtPayload() {
        let jwt = null
        let token = this.#apiClient.getAccessToken()
        if (token) {
            jwt = ApiClient.getJwtPayload(token)
        }
        return jwt
    }
}
