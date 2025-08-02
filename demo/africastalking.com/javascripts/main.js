/* eslint-disable no-inner-declarations */
/* eslint-disable no-case-declarations */
switch (document.readyState) {
	case 'loading':
		function stickyNavigation() {
			if (window.scrollY >= 105) {
				document.body.classList.add('fixed_nav');
			} else {
				document.body.classList.remove('fixed_nav');
			}
		}
		window.addEventListener('scroll', stickyNavigation);
		break;
	default:
}

// eslint-disable-next-line no-unused-vars
function smoothScroll() {
	let targetOffset;
	const { body } = document;
	const button = document.getElementById('smoothscroll');
	const animateTime = 900;
	if (button) {
		button.addEventListener('click', (event) => {
			targetOffset = document
				.getElementById(event.target.hash.substr(1)).getBoundingClientRect().top;
			body.style.transition = `margin-top ${animateTime}ms ease-in-out`;
			body.style.marginTop = `-${targetOffset}px`;

			window.setTimeout(() => {
				body.style.cssText = '';
				window.scrollTo(0, targetOffset);
			}, animateTime);

			event.preventDefault();
		}, false);
	}
}

function handleTabs(tabContainer) {
	if (tabContainer) {
		const menu = tabContainer.querySelector('.tabmenu');
		let button; let links; let
			tabs;
		tabs = tabContainer.querySelector('.tabs');
		if (tabs) tabs = Array.prototype.slice.call(tabs.children, 0);
		if (menu) {
			button = menu.querySelector('a[data-toggle="dropdown"]');
			links = Array.prototype.slice.call(menu.querySelector('.dropdown-menu')?.children || [], 0);
			links.forEach((link) => {
				// eslint-disable-next-line no-param-reassign
				link.onclick = function fx(event) {
					const found = tabs
						.find((element) => element.classList.contains(link.dataset.tab));
					if (button) {
						let title = event.target.dataset.tab;
						if (title.includes('_')) title = title.replace(/_/g, ' ');
						button.innerHTML = title;
					}
					tabs.forEach((element) => element.classList.remove('show'));
					menu.classList.remove('show');
					menu.classList.add('hide');
					links.forEach((l) => l.classList.remove('active'));
					link.classList.add('active');
					found.classList.add('show');
				};
			});
		}
	}
}

/* eslint-disable no-underscore-dangle */
function loadMenuTriggers(target) {
	const triggers = document.querySelectorAll(target);
	if (triggers) {
		function handleEnter() {
			const _self = this;
			_self.classList.remove('hide');
			_self.classList.add('open');
		}

		function handleLeave() {
			const _self = this;
			setTimeout(() => {
				_self.classList.add('hide');
				_self.classList.remove('open');
			}, 30);
		}

		triggers.forEach((t) => {
			t.addEventListener('mouseenter', handleEnter);
		});

		triggers.forEach((t) => {
			t.addEventListener('mouseleave', handleLeave);
		});
	}
}
/* eslint-enable no-underscore-dangle */

function sidebar() {
	const sidebarEl = document.querySelector('nav.sidebar');
	const openButton = document.getElementById('sidebar_toggle');
	const closeButton = document.querySelector('.sidebar .close');
	const overlay = document.createElement('span');
	overlay.classList.add('sidebar_overlay');
	document.body.appendChild(overlay);

	function openSidebar() {
		overlay.classList.add('active');
		sidebarEl.classList.remove('hide');
		sidebarEl.classList.add('active');
	}

	function closeSidebar() {
		sidebarEl.classList.remove('active');
		sidebarEl.classList.add('hide');
		overlay.classList.remove('active');
	}

	if (sidebarEl && openButton && closeButton) {
		openButton.addEventListener('click', openSidebar);
		closeButton.addEventListener('click', closeSidebar);
		overlay.addEventListener('click', closeSidebar);
	}
}

let slideIndex = 0;
// eslint-disable-next-line no-unused-vars
function showSlides() {
	let i;
	const slides = document.querySelectorAll('#slider .item');
	const dots = document.querySelectorAll('#slider_dots .dot');
	const delay = (() => {
		let timer = 0;
		return function fx(callback, ms) {
			clearTimeout(timer);
			timer = setTimeout(callback, ms);
		};
	})();
	for (i = 0; i < slides.length; i += 1) {
		if (slides[i].classList.contains('active')) {
			slides[i].classList.remove('active');
			slides[i].classList.add('hide');
		} else {
			slides[i].classList.remove('hide');
			slides[i].classList.remove('active');
		}
	}
	slideIndex += 1;
	if (slideIndex > slides.length) { slideIndex = 1; }
	for (i = 0; i < dots.length; i += 1) {
		dots[i].classList.remove('active');
	}
	slides[slideIndex - 1].classList.add('open');
	delay(() => {
		slides[slideIndex - 1].classList.add('active');
		slides[slideIndex - 1].classList.remove('open');
	}, 700);
	dots[slideIndex - 1].classList.add('active');
}


const pricingTableTheadSplitter = () => {
	// Get all the <thead>s
	// Then check the length of the text
	// If the length is greater than 12, get the full words and break them into two lines after the second word
	// This is to remove <br> and allow parity of the <thead> in code and actual head from the CMS
	// head from the CMS can be edited from one source(the CMS) and translated to the code.

	const theads = document.querySelectorAll("thead th");
	theads.forEach((th) => {
		if (th.innerText.length > 12) {
			const words = th.innerText.split(" ");
			const firstLine = words.slice(0, 2).join(" ");
			const secondLine = words.slice(2).join(" ");
			th.innerHTML = `${firstLine}<br/>${secondLine}`;
		}
	});
}

document.addEventListener('DOMContentLoaded', () => {
	const script = Array.prototype.slice.call(document.querySelectorAll('script[data-page]')).pop();
	const currentPage = script.getAttribute('data-page');
	loadMenuTriggers('.dropdown');
	sidebar();
	document.querySelectorAll('.pricing').forEach((tabContainer) => {
		handleTabs(tabContainer);
	});

	if (currentPage === 'covid') {
		showSlides();
		setInterval(showSlides, 10000);
	}

	if (currentPage === 'pricing') {
		pricingTableTheadSplitter();
	}

	const dataToggleBtns = document.querySelectorAll('.data-toggle-btn');

	dataToggleBtns.forEach(function (button) {
		button.addEventListener('click', function () {
			const target = document.getElementById(this.getAttribute('data-target'));
			target.classList.toggle('hidden');
			if (target.classList.contains('hidden')) {
				this.textContent = 'Show More';
			} else {
				this.textContent = 'Show Less';
			}
		});
	});

	const style = document.createElement('style');
	style.innerHTML = '.hidden { display: none; }';
	document.head.appendChild(style);
});

