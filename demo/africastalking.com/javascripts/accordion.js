function accordion() {
    const accordion = document.querySelectorAll('.accordion .title');
    for (let i = 0; i < accordion.length; i++) {
        accordion[i].addEventListener('click', () => {
            event.stopPropagation();
            accordionClick(event);
        });
    }
}

const accordionClick = (event) => {
    const titleClicked = event.target;
    const content = titleClicked.nextElementSibling;
    const parentDiv = titleClicked.parentElement;
    if (titleClicked.classList.contains('open')) {
        titleClicked.classList.remove('open');
        content.classList.remove('open');
    } else {
        for (let i = 0; i < parentDiv.children.length; i++) {
            parentDiv.children[i].classList.remove('open');
        }
        titleClicked.classList.add('open');
        content.classList.add('open');
    }
};

window.onload = function () {
    accordion();
};
