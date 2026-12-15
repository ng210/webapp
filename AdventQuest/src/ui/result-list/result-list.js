import { BUILD_ID } from '../def.js'
import WebComponent from "../../../../JsLib/components/web-component.js"

function shorten(text, limit = 20) {
    if (text.length > limit) {
        return text.substring(0, limit) + '...'
    }
    return text
}

export default class ResultList extends WebComponent {
    //static observedAttributes = ['data']
    #data = []
    set data(data) {
        this.#data = data
        this.update()
    }

    get data() {
        return this.#data
    }

    #apiClient = null
    set apiClient(apiClient) {
        this.#apiClient = apiClient
    }

    #main = null

    constructor() {
        super({
			'css': new URL(`./result-list.css?v=${BUILD_ID}`, import.meta.url).href,
			'template': new URL(`./result-list.template.html?v=${BUILD_ID}`, import.meta.url).href
        })
    }

    async initializeDom() {
        super.initializeDom()
        this.#main = this.shadowRoot.querySelector('main')
    }

    update() {
        this.#main.innerHTML = `<div class="head row"><span data-lang="results-name"></span><span data-lang="results-score"></span></div>`
        let ix = 0
        for (let item of this.#data) {
            let sub = document.createElement('div')
            sub.classList.add('sub', 'hidden')
            let score = 0
            for (let answer of item.answers) {
                let questionDate = new Date(answer.questionDate)
                let timeTaken = new Date(answer.submittedAt) - questionDate.setHours(questionDate.getHours() + item.publishQuestion)
                timeTaken /= 3600000
                let timeBonus = 1 - timeTaken / item.deadlineDelay
                answer.score = 0
                if (answer.answerText == answer.correctAnswer) {
                    score += answer.score = 1 + timeBonus
                }
                let frame = document.createElement('div')
                frame.className = 'frame'
                if (answer.score > 0) frame.classList.add('green')
                frame.innerHTML += `<label>Q</label><span>${shorten(answer.questionText)}</span>`
                frame.innerHTML += `<label>S</label><span class="score">${answer.score.toFixed(4)}</span>`
                frame.innerHTML += `<label>C</label><span>${shorten(answer.correctAnswer)}</span>`
                frame.innerHTML += `<label>A</label><span>${shorten(answer.answerText)}</span>`
                frame.innerHTML += `<label>QD</label><span>${answer.questionDate}</span>`
                frame.innerHTML += `<label>AD</label><span>${answer.submittedAt}</span>`
                frame.innerHTML += `<label>TT</label><span>${timeTaken.toFixed(4)}</span>`
                frame.innerHTML += `<label>AE</label><span>${answer.adminEvaluation}</span>`
                sub.appendChild(frame)
            }
            item.score = score
            item.sub = sub
        }

        for (let item of this.#data.sort((a, b) => b.score - a.score)) {
            const row = document.createElement('div')
            row.classList.add('row')
            if (ix % 2 == 0) {
                row.classList.add('dark')
            }
            row.setAttribute('key', ix)
            row.addEventListener('click', event => this.onClick(event))
            row.innerHTML += `<span>${item.displayName}</span><span>${item.score.toFixed(2)}</span>`
            row.appendChild(item.sub)
            this.#main.appendChild(row)
            ix++
        }
    }

    // attributeChangedCallback(name, oldValue, newValue) {

    // }

    async onClick(event) {
        event.currentTarget.querySelector('div.sub').classList.toggle('hidden')
    }
}

customElements.define("result-list", ResultList);