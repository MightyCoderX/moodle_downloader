function getTextNodes(el) { // Returns an array of Text nodes
    const walker = document.createTreeWalker(el, NodeFilter.SHOW_TEXT);
    const nodes = [];
    while (walker.nextNode()) {
        nodes.push(walker.currentNode);
    }
    return nodes;
}

resource_url_base = `${location.origin}/mod/resource/view.php?id=`;

console.log(resource_url_base + "\n" + [...document.querySelectorAll('.content a')]
    .filter(a => a.href.startsWith(resource_url_base))
    .map(a =>
        `${new URL(a.href).searchParams.get('id')},${getTextNodes(a)
            .filter(n => n.textContent.trim() != "")[0]
            .textContent.trim()
            .replace(' - ', '-')
            .replace(/ |,/g, '_')
            .replace(/"|\?|:/g, '')
            .replace('__', '_')
        }`).join("\n"))
