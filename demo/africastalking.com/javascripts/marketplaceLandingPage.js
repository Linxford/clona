function getSelectedFilters() {
    const selectedFilters = {};
    document.querySelectorAll('.filters input[type="checkbox"]').forEach(checkbox => {
        if (checkbox.checked) {
            const type = checkbox.closest('div').classList[0];
            if (!selectedFilters[type]) {
                selectedFilters[type] = [];
            }
            selectedFilters[type].push(checkbox.nextElementSibling.textContent.trim());
        }
    });
    return selectedFilters;
}
function filterListings(listings, filters, searchQuery) {
    return listings.filter(listing => {
        const matchesSearchQuery = !searchQuery || listing.title.toLowerCase().includes(searchQuery.toLowerCase());

        const matchesFilters = Object.keys(filters).every(type => {
            if (!listing.tags || listing.tags.length === 0) return false;
            return listing.tags.some(tag => filters[type].includes(tag.title));
        });

        return matchesSearchQuery && matchesFilters;
    });
}

function renderListings({ listings, itemsPerPage, currentPage, filters, searchQuery }) {
    const filteredListings = filterListings(listings, filters, searchQuery);
    const startIndex = (currentPage - 1) * itemsPerPage;
    const endIndex = Math.min(startIndex + itemsPerPage, filteredListings.length);
    const paginatedListings = filteredListings.slice(startIndex, endIndex);

    const listingCards = document.getElementById('listing-cards');
    listingCards.innerHTML = '';

    paginatedListings.forEach(listing => {
        const listingCard = document.createElement('a');
        listingCard.className = 'card';
        listingCard.href = `/marketplace/listings/${listing.slug}`;
        listingCard.id = `listing_${listing.id}`;
        listingCard.innerHTML = `
            <div>
                <div class="logo">
                    <img src="${listing.logo}" alt="${listing.title} logo" />
                </div>
                <div class="details">
                    <h4>${listing.title}</h4>
                    <p>${listing.tagline}</p>
                </div>
                <div class="tags">
                    ${listing.tags.map(tag => `<span>${tag.title}</span>`).join('')}
                </div>
            </div>
        `;
        listingCards.appendChild(listingCard);
    });

    document.getElementById('total-listings').innerText = filteredListings.length;
}

function renderPaginationControls({ totalPages, currentPage, onPageClick }) {
    const paginationControls = document.getElementById('pagination-controls');
    paginationControls.innerHTML = '';

    for (let i = 1; i <= totalPages; i++) {
        const pageLink = document.createElement('a');
        pageLink.href = '#';
        pageLink.className = i === currentPage ? 'active' : '';
        pageLink.innerText = i;
        pageLink.addEventListener('click', function(event) {
            event.preventDefault();
            onPageClick(i);
        });
        paginationControls.appendChild(pageLink);
    }
}

document.addEventListener('DOMContentLoaded', () => {
    const listings = pageData;
    const itemsPerPage = 9;
    let currentPage = 1;
    let filters = getSelectedFilters();
    let searchQuery = '';

    function onPageClick(page) {
        currentPage = page;
        const filteredListings = filterListings(listings, filters, searchQuery);
        const totalPages = Math.ceil(filteredListings.length / itemsPerPage);
        renderListings({ listings, itemsPerPage, currentPage, filters, searchQuery });
        renderPaginationControls({ totalPages, currentPage, onPageClick });
    }

    function onFilterChange() {
        filters = getSelectedFilters();
        currentPage = 1;
        const filteredListings = filterListings(listings, filters, searchQuery);
        const totalPages = Math.ceil(filteredListings.length / itemsPerPage);
        renderListings({ listings, itemsPerPage, currentPage, filters, searchQuery });
        renderPaginationControls({ totalPages, currentPage, onPageClick });
    }

    function onSearchChange(event) {
        searchQuery = event.target.value;
        currentPage = 1;
        const filteredListings = filterListings(listings, filters, searchQuery);
        const totalPages = Math.ceil(filteredListings.length / itemsPerPage);
        renderListings({ listings, itemsPerPage, currentPage, filters, searchQuery });
        renderPaginationControls({ totalPages, currentPage, onPageClick });
    }

    document.querySelectorAll('.filters input[type="checkbox"]').forEach(checkbox => {
        checkbox.addEventListener('change', onFilterChange);
    });

    document.querySelector('.search input').addEventListener('input', onSearchChange);

    const filteredListings = filterListings(listings, filters, searchQuery);
    const totalPages = Math.ceil(filteredListings.length / itemsPerPage);

    renderListings({ listings, itemsPerPage, currentPage, filters, searchQuery });
    renderPaginationControls({ totalPages, currentPage, onPageClick });
});
