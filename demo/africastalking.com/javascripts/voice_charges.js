function chargesVoice() {
  const internationalPricing = {
    "INTERNATIONAL OTHERS 1": {
      "countries": [
        "MADAGASCAR",
        "MARSHALL ISLANDS",
        "MICRONESIA",
        "ST. PIERRE AND MIQUELON"
      ],
      "price": 85.5,
      "billing": 'per Second'
    },
    "INTERNATIONAL OTHERS 2": {
      "countries": [
        "GREENLAND",
        "MALDIVES ISLANDS"
      ],
      "price": 119.7,
      "billing": 'per Second'
    },
    "INTERNATIONAL OTHERS 3": {
      "countries": [
        "CUBA",
        "FALKLAND ISLANDS",
        "NORTH KOREA",
        "SAO TOME AND PRINCIPE"
      ],
      "price": 171,
      "billing": 'per Second'
    },
    "INTERNATIONAL OTHERS 4": {
      "countries": [
        "ASCENSION ISLAND",
        "DIEGO GARCIA",
        "PALAU",
        "SOLOMON ISLANDS",
        "ST. HELENA"
      ],
      "price": 342,
      "billing": 'per Second'
    },
    "Satellite Zone": {
      "countries": [
        "INMARSAT (ATLANTIC OCEAN - EA",
        "INMARSAT (ATLANTIC OCEAN - WE",
        "INMARSAT (INDIAN OCEAN)",
        "INMARSAT (PACIFIC OCEAN)",
        "INMARSAT SNAC",
        "IRIDIUM",
        "THURAYA"
      ],
      "price": 855,
      "billing": 'per Second'
    },
    "ZONE 1": {
      "countries": [
        "CANADA",
        "CHINA",
        "INDIA",
        "UNITED STATES OF AMERICA"
      ],
      "price": 8.55,
      "billing": 'per Second'
    },
    "ZONE 2": {
      "countries": [
        "SOUTH AFRICA",
        "UNITED KINGDOM"
      ],
      "price": 30.78,
      "billing": 'per Second'
    },
    "ZONE 3": {
      "countries": [
        "BURUNDI",
        "RWANDA",
        "TANZANIA",
        "UGANDA"
      ],
      "price": 128.25,
      "billing": 'per Second'
    },
    "ZONE 4": {
      "countries": [
        "ALGERIA",
        "ANGOLA",
        "BENIN",
        "BOTSWANA",
        "BURKINA FASO",
        "CAMEROON",
        "CAPE VERDE",
        "CHAD",
        "CONGO D.R.C",
        "EGYPT",
        "EQUATORIAL GUINEA",
        "ERITREA",
        "ETHIOPIA",
        "GABON",
        "GHANA",
        "IVORY COAST",
        "LESOTHO",
        "LIBERIA",
        "MALAWI",
        "MALI",
        "MAURITIUS",
        "MOZAMBIQUE",
        "NAMIBIA",
        "NIGER",
        "NIGERIA",
        "REUNION ISLANDS",
        "SENEGAL",
        "SEYCHELLES",
        "SOMALIA",
        "SOUTH SUDAN",
        "SUDAN",
        "SWAZILAND",
        "ZAMBIA"
      ],
      "price": 51.3,
      "billing": 'per Second'
    },
    "ZONE 5": {
      "countries": [
        "AFGHANISTAN",
        "ALASKA",
        "ALBANIA",
        "AMERICAN SAMOA",
        "ANDORRA",
        "ANGUILLA",
        "ANTIGUA AND BARBUDA",
        "ARGENTINA",
        "ARMENIA",
        "ARUBA",
        "AUSTRALIA",
        "AUSTRALIAN EXTERNAL TERRITORIES",
        "AUSTRIA",
        "AZERBAIJAN",
        "BAHAMAS",
        "BAHRAIN",
        "BANGLADESH",
        "BARBADOS",
        "BELARUS",
        "BELGIUM",
        "BELIZE",
        "BERMUDA",
        "BHUTAN",
        "BOLIVIA",
        "BOSNIA HERZEGOVINA",
        "BRAZIL",
        "BRITISH VIRGIN ISLANDS",
        "BRUNEI",
        "BULGARIA",
        "CAMBODIA",
        "CANARY ISLAND",
        "CAYMAN ISLANDS",
        "CENTRAL AFRICAN REPUBLIC",
        "CHILE",
        "COLOMBIA",
        "COMOROS AND MAYOTTE ISLAND",
        "CONGO BRAZAVILLE",
        "COSTA RICA",
        "CROATIA",
        "CURACOA",
        "CYPRUS",
        "CZECH REPUBLIC",
        "DENMARK",
        "DJIBOUTI",
        "DOMINICA",
        "DOMINICAN REPUBLIC",
        "EAST TIMOR",
        "ECUADOR",
        "EL-SALVADOR",
        "ESTONIA",
        "FAROE ISLANDS",
        "FIJI",
        "FINLAND",
        "FRANCE",
        "FRENCH GUIANA",
        "FRENCH POLYNESIA (TAHITI)",
        "GEORGIA",
        "GERMANY",
        "GIBRALTAR",
        "GREECE",
        "GRENADA ISLAND",
        "GUADELOUPE",
        "GUAM",
        "GUATEMALA",
        "GUINEA BISSAU",
        "GUINEA REPUBLIC",
        "GUYANA",
        "HAWAII",
        "HONDURAS",
        "HONG KONG",
        "HUNGARY",
        "ICELAND",
        "INDONESIA",
        "IRAN",
        "IRAQ",
        "IRELAND",
        "ISRAEL",
        "ITALY",
        "JAMAICA",
        "JAPAN",
        "JORDAN",
        "KAZAKHSTAN",
        "KUWAIT",
        "KYRGYZSTAN",
        "LAOS",
        "LATVIA",
        "LEBANON",
        "LIBYA",
        "LIECHTENSTEIN",
        "LITHUANIA",
        "LUXEMBOURG",
        "MACAU",
        "MACEDONIA",
        "MALAYSIA",
        "MALTA",
        "MARIANA (SAIPAN)",
        "MARTINIQUE",
        "MAURITANIA",
        "MEXICO",
        "MOLDOVA",
        "MONACO",
        "MONGOLIA",
        "MONTENEGRO",
        "MONTSERRAT",
        "MOROCCO",
        "MYANMAR (BURMA)",
        "NEPAL",
        "NETHERLANDS",
        "NETHERLANDS ANTILLES",
        "NEW ZEALAND",
        "NICARAGUA",
        "NORFOLK ISLANDS",
        "NORWAY",
        "OMAN",
        "PAKISTAN",
        "PALESTINIAN TERRITORY",
        "PANAMA",
        "PARAGUAY",
        "PERU",
        "PHILIPPINES",
        "POLAND",
        "PORTUGAL",
        "PUERTO RICO",
        "QATAR",
        "ROMANIA",
        "RUSSIA",
        "SAN MARINO",
        "SAUDI ARABIA",
        "SERBIA",
        "SIERRA LEONE",
        "SINGAPORE",
        "SLOVAKIA",
        "SLOVENIA",
        "SOUTH KOREA",
        "SPAIN",
        "SRI LANKA",
        "ST. KITTS AND NEVIS",
        "ST. LUCIA",
        "ST.VINCENT & THE GRENADINES",
        "SWEDEN",
        "SWITZERLAND",
        "SYRIA",
        "TAIWAN",
        "TAJIKISTAN",
        "THAILAND",
        "TOGO",
        "TRINIDAD & TOBAGO",
        "TURKEY",
        "TURKMENISTAN",
        "TURKS AND CAICOS ISLANDS",
        "TUVALU",
        "UKRAINE",
        "UNITED ARAB EMIRATES",
        "URUGUAY",
        "USA VIRGIN ISLANDS",
        "UZBEKISTAN",
        "VENEZUELA",
        "VIETNAM",
        "WALLIS & FUTUNA",
        "YEMEN",
        "ZIMBABWE"
      ],
      "price": 68.4,
      "billing": 'per Second'
    },
    "ZONE 8": {
      "countries": ["GAMBIA", "HAITI", "NEW CALEDONIA", "SURINAME", "TONGA", "TUNISIA"],
      "billing": 'per Minute',
      "price": 68.4,
    },
    "INTERNATIONAL 5": {
      "countries": ["SAMOA"],
      "billing": 'per Minute',
      "price": 222.30,
    },
    "INTERNATIONAL 6": {
      "countries": ["COOK ISLANDS", "KIRIBATI", "NIUE", "PAPUA NEW GUINEA", "VANUATU"],
      "billing": 'per Minute',
      "price": 119.70,
    },
    "INTERNATIONAL 7": {
      "countries": ["NAURU", "TOKELAU"],
      "billing": 'per Minute',
      "price": 342.00,
    }
  };

  const arrForm = Object.keys(internationalPricing).map((k) => internationalPricing[k]);

  // Get elements
  const countrySelect = document.getElementById('countrySelect');
  const internationalPrice = document.getElementById('internationalPrice');
  const zoneSearchInput = document.getElementById('zoneSearchInput');

  zoneSearchInput.addEventListener('input', (event) => handleZoneSearchInput(event), false);

  const handleZoneSearchInput = (event) => {
    const val = event.target.value;
    // Check if country exits in zones array
    const result = arrForm.map((haystack, index) => (
      {
        zone: Object.keys(internationalPricing)[index],
        countries: haystack.countries.filter((c) => c.toLowerCase().includes(val.toLowerCase())),
        price: arrForm[index].price,
      }
    )).filter((el) => el.countries.length > 0);

    if (result.length > 0) {
      // Use result to reduce options shown on the select
      const selectHTML = buildCountrySelect(result);

      // Set innerHTML
      countrySelect.innerHTML = selectHTML;
      internationalPrice.innerText = '-';
    }
  };

  const buildCountrySelect = (data) => {
    let selectString = '';
    data.map((zone) => {
      selectString += `<optgroup label='${zone.zone}'>`;
      zone.countries.map((name) => {
        const countryName = name.toLowerCase().replace(/\b\w/g, (l) => l.toUpperCase());
        selectString += `<option value='${zone.price}' data-zone='${zone.zone}'>${countryName}</option>`;
      });
      selectString += '</optgroup>';
    });

    return selectString;
  };

  // On change for select
  countrySelect.addEventListener('change', (event) => handleCountrySelect(event), false);

  const handleCountrySelect = (event) => {
    // const selected = event.target.text
    const price = event.target.value;

    // Set input to selected country
    zoneSearchInput.value = countrySelect.options[countrySelect.selectedIndex].text;

    // Set price
    internationalPrice.innerText = `KES ${price}`;
  };

  // Init
  (() => {
    const arr = arrForm.map((zone, index) => ({
      zone: Object.keys(internationalPricing)[index],
      countries: zone.countries,
      price: zone.price,
    }));

    // Use result to reduce options shown on the select
    const selectHTML = buildCountrySelect(arr);

    // Set innerHTML
    countrySelect.innerHTML = selectHTML;
  })(window);
}
window.onload = function() {
    chargesVoice();
};