function pricing(currentPage) {
    let eventSent = false;
    const pricingSection = document.querySelector('.pricing');
    const countries = ['kenya', 'uganda', 'tanzania', 'rwanda', 'nigeria', 'zambia', 'malawi', 'ethiopia',
        'eswatini', 'south_africa', 'ghana', 'ivory_coast', 'senegal', 'mali', 'zimbabwe', 'namibia', 'lesotho',
        'cameroon', 'benin'];

    const isInViewport = () => (pricingSection.bottom < 0 || pricingSection.getBoundingClientRect().top < 80);

    const handleEvent = (currentPage) => {
        let pricingCountry;
        if (window.location.pathname === '/pricing') {
            pricingCountry = document.querySelector('.content.pricing>.tabs .show.tab .table.tabs .tab.show').classList;
        } else {
            pricingCountry = document.querySelector('.pricing>.table.tabs .tab.show').classList;
        }
        const country = countries.find((c) => pricingCountry.contains(c));
        amplitude.getInstance().logEvent('pricing', { page: currentPage, country });
        eventSent = true;
    };

    document.addEventListener('scroll', () => {
        if (isInViewport() && !eventSent) handleEvent(currentPage);
    }, false);

    document.querySelectorAll('.pricing .tabmenu .dropdown-menu a').forEach((link) => {
        link.addEventListener('click', () => {
            eventSent = false;
            handleEvent(currentPage);
        });
    });
}

function pageNavigation(currentPage) {
    amplitude.getInstance().logEvent('newPage', { page: currentPage });
    function handleEvent(event) {
        try {
            event.preventDefault();
            amplitude.getInstance().logEvent('links', { linkClicked: this.href, page: currentPage });
            window.open(this.href, this.target || '_self');
            return false;
        } catch (e) {
            console.log('error', e);
        }
    }
    const allLinks = document.querySelectorAll('a[href]');
    for (let i = 0; i < allLinks.length; i++) {
        allLinks[i].addEventListener('click', handleEvent, false);
    }
}

document.addEventListener('DOMContentLoaded', () => {
    const script = document.currentScript || Array.prototype.slice.call(document.getElementsByTagName('script')).pop();
    const hasPricing = script.getAttribute('data-hasPricing');
    const currentPage = window.location.href;
    if (hasPricing === 'true') {
        pricing(currentPage);
    }
    pageNavigation(currentPage);
});
