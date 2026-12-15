export default class AccessControl {
    static updateElements(root, token) {
        if (!token){
            return
        }

        // update by rules
        for (let el of root.querySelectorAll('data-ac-rules')) {
            let ac = el.dataset.acRules
            console.log(ac)
        }
    }
}