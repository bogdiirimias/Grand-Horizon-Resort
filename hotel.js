document.addEventListener('DOMContentLoaded', () => {
    
    // ==========================================
    // 1. NAVIGARE TIP SPA (Single Page Application)
    // ==========================================
    const sections = document.querySelectorAll('.page-section');
    const navLinks = document.querySelectorAll('nav ul li a');

    function navigateTo(targetHash) {
        // Corectam hash-ul implicit daca e gol sau invalid
        const validHashes = ['home', 'camere', 'restaurant', 'personal', 'rezervare-noua', 'contact', 'termeni'];
        let activePage = targetHash.replace('#', '');
        
        if (!validHashes.includes(activePage)) {
            activePage = 'home';
        }

        // Afisam sectiunea activa si le ascundem pe celelalte
        sections.forEach(sec => {
            if (sec.id === `${activePage}-page`) {
                sec.classList.add('active');
            } else {
                sec.classList.remove('active');
            }
        });

        // Actualizam link-ul activ in navigare
        navLinks.forEach(link => {
            const linkHref = link.getAttribute('href');
            if (linkHref === `#${activePage}`) {
                link.classList.add('active');
                // Adaugam si stil vizual de link activ
                link.style.borderBottom = '2px solid var(--primary)';
                link.style.paddingBottom = '4px';
            } else {
                link.classList.remove('active');
                link.style.borderBottom = 'none';
                link.style.paddingBottom = '0';
            }
        });

        // Derulam pagina la inceput
        window.scrollTo({ top: 0, behavior: 'smooth' });
    }

    // Ascultam schimbarea hash-ului din URL
    window.addEventListener('hashchange', () => {
        navigateTo(window.location.hash);
    });

    // Initializare pagina la prima incarcare
    if (window.location.hash) {
        navigateTo(window.location.hash);
    } else {
        navigateTo('#home');
    }


    // ==========================================
    // 2. FILTRARE CAMERE (pagina Camere)
    // ==========================================
    const filterButtons = document.querySelectorAll('.filter-btn');
    const roomCards = document.querySelectorAll('.room-card');

    filterButtons.forEach(button => {
        button.addEventListener('click', () => {
            filterButtons.forEach(btn => btn.classList.remove('active'));
            button.classList.add('active');

            const filterValue = button.getAttribute('data-filter');

            roomCards.forEach(card => {
                const roomType = card.getAttribute('data-type');
                if (filterValue === 'all' || roomType === filterValue) {
                    card.style.display = 'flex';
                } else {
                    card.style.display = 'none';
                }
            });
        });
    });


    // ==========================================
    // 3. SELECȚIE INTELIGENTĂ CAMERĂ & REDIRECȚIONARE
    // ==========================================
    const selectRoomButtons = document.querySelectorAll('.select-room-btn');
    const roomSelect = document.getElementById('camera-select');
    const dateInput = document.getElementById('date-input');

    selectRoomButtons.forEach(button => {
        button.addEventListener('click', () => {
            const roomId = button.getAttribute('data-id');
            
            if (roomSelect) {
                // Selectam camera in dropdown
                roomSelect.value = roomId;
                // Fortam recalcularea pretului total
                updateTotalPrice();
            }

            // Redirectionam catre pagina de rezervare
            window.location.hash = '#rezervare-noua';

            // Focalizam pe selectorul de data dupa redirectionare
            setTimeout(() => {
                if (dateInput) {
                    dateInput.focus();
                }
            }, 300);
        });
    });


    // ==========================================
    // 4. CALCUL DINAMIC PREȚ REZERVARE
    // ==========================================
    const nightsInput = document.getElementById('nopti-input');
    const totalPriceSpan = document.getElementById('total-price-val');
    const eurPriceSpan = document.getElementById('eur-price-val');
    const usdPriceSpan = document.getElementById('usd-price-val');
    const bookingCurrencyUnit = document.getElementById('booking-currency-unit');

    function updateTotalPrice() {
        if (!roomSelect) return;
        const selectedOption = roomSelect.options[roomSelect.selectedIndex];
        
        if (!selectedOption || !selectedOption.value) {
            totalPriceSpan.textContent = '0.00';
            eurPriceSpan.textContent = '0.00';
            usdPriceSpan.textContent = '0.00';
            return;
        }

        const pricePerNight = parseFloat(selectedOption.getAttribute('data-price'));
        const nights = parseInt(nightsInput.value) || 0;

        if (pricePerNight && nights > 0) {
            const totalRon = pricePerNight * nights;
            
            // Preluam valuta selectata la nivel global
            const currencySelectMain = document.getElementById('currency-select-main');
            const selectedCurrency = currencySelectMain ? currencySelectMain.value : 'RON';
            const rate = window.exchangeRates?.[selectedCurrency] || 1.00;
            
            // Calculam si afisam in valuta curenta
            const totalConverted = totalRon / rate;
            totalPriceSpan.textContent = totalConverted.toFixed(2);
            
            if (bookingCurrencyUnit) {
                bookingCurrencyUnit.textContent = ' ' + selectedCurrency;
            }

            // Calculam echivalentele fixe in EUR si USD pentru detalii suplimentare
            const eurRate = window.exchangeRates?.EUR || 4.97;
            const usdRate = window.exchangeRates?.USD || 4.58;

            const totalEur = totalRon / eurRate;
            const totalUsd = totalRon / usdRate;

            eurPriceSpan.textContent = totalEur.toFixed(2);
            usdPriceSpan.textContent = totalUsd.toFixed(2);
        } else {
            totalPriceSpan.textContent = '0.00';
            eurPriceSpan.textContent = '0.00';
            usdPriceSpan.textContent = '0.00';
        }
    }

    if (roomSelect && nightsInput) {
        roomSelect.addEventListener('change', updateTotalPrice);
        nightsInput.addEventListener('input', updateTotalPrice);
    }


    // ==========================================
    // 5. FUNCTIONALITATE MULTI-CURRENCY (Selector Principal)
    // ==========================================
    const currencySelectMain = document.getElementById('currency-select-main');
    
    function updatePagePrices(currency) {
        const rate = window.exchangeRates?.[currency] || 1.00;
        
        // 5.1. Actualizam toate valorile cu clasa .price-val (camere + preparate restaurant)
        const priceElements = document.querySelectorAll('.price-val');
        priceElements.forEach(el => {
            const baseValue = parseFloat(el.getAttribute('data-base'));
            if (!isNaN(baseValue)) {
                const converted = baseValue / rate;
                el.textContent = converted.toFixed(2);
            }
        });

        // 5.2. Actualizam textul unitatii monetare cu clasa .currency-unit
        const unitElements = document.querySelectorAll('.currency-unit');
        unitElements.forEach(el => {
            el.textContent = ' ' + currency;
        });

        // 5.3. Actualizam textul din optiunile selectorului de camere din formular
        if (roomSelect) {
            for (let i = 0; i < roomSelect.options.length; i++) {
                const opt = roomSelect.options[i];
                if (!opt.value) continue;
                const basePrice = parseFloat(opt.getAttribute('data-price'));
                if (!isNaN(basePrice)) {
                    const convertedPrice = basePrice / rate;
                    const parts = opt.text.split(' - ');
                    if (parts.length > 0) {
                        opt.text = parts[0] + ' - ' + convertedPrice.toFixed(2) + ' ' + currency;
                    }
                }
            }
        }

        // 5.4. Actualizam pretul total din formular
        updateTotalPrice();
    }

    if (currencySelectMain) {
        currencySelectMain.addEventListener('change', (e) => {
            updatePagePrices(e.target.value);
        });
        
        // Initializare la incarcarea paginii
        updatePagePrices(currencySelectMain.value);
    } else {
        updateTotalPrice();
    }


    // ==========================================
    // 6. TRIMITERE FORMULAR SI NOTIFICARE
    // ==========================================
    const bookingForm = document.getElementById('hotel-booking-form');
    const notification = document.getElementById('notification-toast');

    if (bookingForm) {
        bookingForm.addEventListener('submit', (e) => {
            e.preventDefault();

            // Preluam datele pentru confirmare
            const nume = document.getElementById('nume-input').value;
            const prenume = document.getElementById('prenume-input').value;
            const roomNum = roomSelect.options[roomSelect.selectedIndex].text.split(' - ')[0];
            const totalVal = totalPriceSpan.textContent;
            const currentCurrency = currencySelectMain ? currencySelectMain.value : 'RON';

            // Afisam notificarea premium
            if (notification) {
                notification.innerHTML = `<strong>Rezervare confirmată!</strong><br>Stimate ${prenume} ${nume}, ați rezervat ${roomNum}. Total: ${totalVal} ${currentCurrency}. Vă așteptăm!`;
                notification.style.display = 'block';

                setTimeout(() => {
                    notification.style.display = 'none';
                }, 5000);
            }

            // Resetam formularul
            bookingForm.reset();
            if (currencySelectMain) {
                updatePagePrices(currencySelectMain.value);
            } else {
                updateTotalPrice();
            }
        });
    }
});
