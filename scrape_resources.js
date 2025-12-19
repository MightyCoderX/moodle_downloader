"\n" + [...document.querySelectorAll('.activityname a')]
    .map(elem => {
        const id = new URL(elem.href).searchParams.get('id');
        const name = elem.querySelector('.instancename')
            .childNodes[0].nodeValue.trim()
            .replaceAll(' ', '_')
            .replace(/\.$/, '');

        return `${id},"${name}"`;
    })
    .join('\n') + "\n";
