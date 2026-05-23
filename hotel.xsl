<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  
  <xsl:template match="/">
    <html lang="ro">
      <head>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title><xsl:value-of select="hotel/@nume"/> - Lloret de Mar, Spania</title>
        
        <!-- Importare CSS personalizat -->
        <link rel="stylesheet" type="text/css" href="hotel.css"/>
      </head>
      <body>
        <!-- Header -->
        <header>
          <div class="container header-container">
            <div class="logo">
              <h1><xsl:value-of select="hotel/@nume"/></h1>
              <p>Resort de <xsl:value-of select="hotel/@stele"/> Stele | Lloret de Mar</p>
            </div>
            <nav>
              <ul>
                <li><a href="#home">Home</a></li>
                <li><a href="#camere">Camere</a></li>
                <li><a href="#restaurant">Restaurant &amp; Bar</a></li>
                <li><a href="#personal">Personal</a></li>
                <li><a href="#rezervare-noua">Rezervări</a></li>
                <li><a href="#contact">Contact</a></li>
                <li><a href="#termeni">Termeni</a></li>
                <li><a href="Hotel Grand Horizon Resort Stats.html" target="_blank" style="color: #14b8a6; font-weight: bold;">Statistici Raport</a></li>
                <li style="margin-left: 10px;">
                  <select id="currency-select-main" style="background-color: var(--bg-input); border: 1px solid var(--border); color: var(--primary); padding: 5px 10px; border-radius: 20px; cursor: pointer; font-family: var(--font-sans); font-size: 0.85rem; font-weight: 600; outline: none; transition: border-color 0.3s;">
                    <xsl:for-each select="hotel/curs_valutar/moneda">
                      <option value="{@cod}">
                        <xsl:if test="@cod = 'RON'">
                          <xsl:attribute name="selected">selected</xsl:attribute>
                        </xsl:if>
                        <xsl:value-of select="@cod"/>
                      </option>
                    </xsl:for-each>
                  </select>
                </li>
              </ul>
            </nav>
          </div>
        </header>

        <!-- Hero Section -->
        <section class="hero">
          <div class="container">
            <h2>Bun venit la <xsl:value-of select="hotel/@nume"/></h2>
            <p>O oază de liniște și rafinament situată în inima stațiunii Lloret de Mar, Costa Brava, Spania.</p>
          </div>
        </section>

        <!-- Containerul Principal al paginilor -->
        <main class="container">
          
          <!-- 1. PAGINA PRINCIPALA (HOME) -->
          <section id="home-page" class="page-section active">
            <div class="section-title">
              <h2>O Experiență Desăvârșită</h2>
            </div>
            
            <div class="intro-card">
              <p class="intro-text">
                <strong>Când ușile se închid</strong>, lăsând în urmă agitația stațiunii, o stare de liniște cuprinde încăperile Hotelului Grand Horizon Resort. În centrul stațiunii Lloret de Mar, oaspeții au la dispoziție camere elegante și apartamente spațioase, toate în aceeași atmosferă relaxantă. Astfel, călătoriile de orice fel devin plăceri, momente de răsfăț, a căror prezență o vedem ca pe o necesitate zilnică.
              </p>
              <p class="intro-text">
                Lumina caldă și decorul minimalist, detaliile fine care vă însoțesc pe tot parcursul călătoriei, vă vor face șederea o plăcere, indiferent de motivul vizitei. Vă punem la dispoziție camere elite și business, ambele variante cu un confort ridicat și cu servicii alăturate, care asigură relaxarea și liniștea atât de mult dorită.
              </p>
              <div style="text-align: center;">
                <button class="btn-outline" onclick="location.hash='#camere'">Explorează Oferta de Cazare</button>
              </div>
            </div>

            <div class="section-title" style="margin-top: 60px;">
              <h2>Gastronomie Catalană</h2>
            </div>

            <div class="intro-card">
              <p class="intro-text">
                În interiorul Grand Horizon Resort, puteți savura o selecție de preparate ale căror gusturi atent combinate vă vor surprinde plăcut. Cu un specific local catalan și mediteranean, bucătarii noștri din echipa condusă de Chef Radu Ionescu folosesc ingrediente proaspete, pe care le gătesc după rețete gândite cu grijă, în așa fel încât fiecare aromă să fie tratată cu seriozitate.
              </p>
              <div style="text-align: center;">
                <button class="btn-outline" onclick="location.hash='#restaurant'">Descoperă Restaurantul &amp; Barul</button>
              </div>
            </div>
            
            <!-- Live Dashboard Summary on Home Page (App 2) -->
            <div class="section-title" style="margin-top: 60px;">
              <h2>Informații în Timp Real</h2>
            </div>
            <div class="dashboard-grid">
              <div class="stat-card">
                <span class="stat-title">Camere Disponibile</span>
                <span class="stat-value"><xsl:value-of select="count(hotel/camere/camera[@disponibila='da'])"/></span>
              </div>
              <div class="stat-card teal-bar">
                <span class="stat-title">Preț Minim Cazare</span>
                <span class="stat-value">
                  <xsl:for-each select="hotel/camere/camera">
                    <xsl:sort select="pret" data-type="number" order="ascending"/>
                    <xsl:if test="position() = 1">
                      <span class="price-val" data-base="{pret}"><xsl:value-of select="pret"/></span>
                      <span class="currency-unit"> RON</span>
                    </xsl:if>
                  </xsl:for-each>
                </span>
              </div>
              <div class="stat-card">
                <span class="stat-title">Curs Referință EUR</span>
                <span class="stat-value"><xsl:value-of select="hotel/curs_valutar/moneda[@cod='EUR']"/><span> RON</span></span>
              </div>
            </div>
          </section>

          <!-- 2. PAGINA CAMERE (Inspirat de Aplicatia 1 + Cerinte Specifice) -->
          <section id="camere-page" class="page-section">
            <div class="section-title">
              <h2>Camere &amp; Apartamente Premium</h2>
            </div>

            <!-- Descriere generala camere solicitata -->
            <div class="room-desc-section">
              <p class="room-desc-text">
                Cele 8 apartamente și camere premium sunt gândite pentru a vi se potrivi, în funcție de contextul călătoriei. Indiferent de ce veți alege, corpul de patru sau de cinci stele, vă bucurați de încăperi spațioase și luminoase, în care confortul asigură liniștea – emoția care ne caracterizează. Singura legătură cu exteriorul este decorul modern, cu detaliile fine ale artei contemporane, un frumos care se alătură demersului nostru de a lăsa în urmă zgomotul orașului.
              </p>
              <p class="room-desc-text" style="margin-top: 15px;">
                În dorința de a vă oferi o experiență plăcută, ne-am asigurat că saltelele sunt potrivite nopților petrecute departe de casă. Plăcut încă de la prima atingere, patul este un loc de refugiu gândit special pentru a minimiza posibilul disconfort. La fel, nutriția și zona de wellness sunt dedicate unui sejur desăvârșit.
              </p>
            </div>

            <!-- Filtre interactive camere -->
            <div class="filters">
              <button class="filter-btn active" data-filter="all">Toate</button>
              <button class="filter-btn" data-filter="single">Single</button>
              <button class="filter-btn" data-filter="dubla">Double</button>
              <button class="filter-btn" data-filter="apartament">Apartamente</button>
            </div>

            <!-- Grid Camere -->
            <div class="rooms-grid">
              <xsl:for-each select="hotel/camere/camera">
                <div class="room-card" data-type="{normalize-space(@tip)}">
                  <div class="room-info">
                    <div class="room-header">
                      <h3 class="room-type"><xsl:value-of select="@tip"/></h3>
                      <span class="room-number">Camera <xsl:value-of select="numar"/></span>
                    </div>
                    
                    <ul class="room-details">
                      <li><strong>Suprafață:</strong> <xsl:value-of select="suprafata"/> m²</li>
                      <li><strong>Vedere:</strong> spre <xsl:value-of select="vedere"/></li>
                    </ul>
                    
                    <!-- Descriere specifica pentru fiecare tip de camera solicitata -->
                    <p class="room-card-desc">
                      <xsl:choose>
                        <xsl:when test="@tip = 'apartament'">
                          <strong>Elite Suites:</strong> Apartamentele noastre spațioase, între 80 m² și 100 m², pun la dispoziție un dressing în holul de intrare, un living echipat cu fierbător și cafetieră pentru momentele calme de reculegere necesare oricărei călătorii. Mobilierului modern i se adaugă confortul unui king size bed (200/200), iar cele două băi completează designul plăcut al întregului spațiu.
                        </xsl:when>
                        <xsl:when test="@tip = 'dubla'">
                          <strong>Elite Double:</strong> Camerele Double sunt ideale pentru cupluri sau călătorii de afaceri, oferind un confort sporit, un pat king-size ultra-confortabil, mobilier modern și o vedere relaxantă, care asigură liniștea atât de mult dorită.
                        </xsl:when>
                        <xsl:otherwise>
                          <strong>Business Single:</strong> Camerele Single oferă intimitate și liniște perfectă pentru călătorii individuali, fiind dotate cu un pat confortabil, birou de lucru și facilități moderne, ideale pentru reculegere.
                        </xsl:otherwise>
                      </xsl:choose>
                    </p>

                    <div class="room-footer">
                      <div class="room-price">
                        <span class="price-val" data-base="{pret}"><xsl:value-of select="pret"/></span>
                        <span class="currency-unit"> RON</span>
                        <span> / noapte</span>
                      </div>
                      <div>
                        <xsl:choose>
                          <xsl:when test="@disponibila = 'da'">
                            <span class="status-badge available">Disponibilă</span>
                          </xsl:when>
                          <xsl:otherwise>
                            <span class="status-badge occupied">Ocupată</span>
                          </xsl:otherwise>
                        </xsl:choose>
                      </div>
                    </div>
                    
                    <!-- Buton inteligent de rezervare instantanee -->
                    <xsl:if test="@disponibila = 'da'">
                      <button class="btn-primary select-room-btn" data-id="{@id}" style="padding: 10px 16px; font-size: 0.8rem; margin-top: 15px; width: 100%; font-weight:600; text-transform:uppercase; letter-spacing:0.05em;">Detalii și Rezervare</button>
                    </xsl:if>
                  </div>
                </div>
              </xsl:for-each>
            </div>
          </section>

          <!-- 3. PAGINA RESTAURANT & BAR (Meniu Complet Catalan) -->
          <section id="restaurant-page" class="page-section">
            <div class="section-title">
              <h2>Meniu Restaurant &amp; Bar</h2>
            </div>
            
            <div class="booking-section" style="margin-bottom: 50px; margin-top: 0;">
              <p style="font-size: 1.15rem; text-align: center; color: var(--primary); margin-bottom: 40px; font-family: var(--font-serif); font-style: italic; max-width: 800px; margin-left: auto; margin-right: auto; line-height: 1.8;">
                "<xsl:value-of select="hotel/restaurant/prezentare"/>"
              </p>
              
              <div class="rooms-grid">
                <xsl:for-each select="hotel/restaurant/meniu/preparat">
                  <div class="room-card" style="border-left: 4px solid var(--primary);">
                    <div class="room-info">
                      <div class="room-header">
                        <h3 style="color: var(--text-main); font-family: var(--font-serif); font-size: 1.3rem; font-weight: 600;"><xsl:value-of select="denumire"/></h3>
                        <span class="room-number" style="background-color: rgba(197,168,128,0.15); border-color: var(--primary); color: var(--primary); font-size:0.75rem;"><xsl:value-of select="@categorie"/></span>
                      </div>
                      <p style="color: var(--text-muted); font-size: 0.9rem; margin-bottom: 20px; flex-grow: 1; font-weight: 300;">
                        <xsl:value-of select="ingrediente"/>
                      </p>
                      <div class="room-footer" style="border-top: 1px dashed var(--border); padding-top: 10px;">
                        <div class="room-price" style="font-size: 1.25rem;">
                          <span class="price-val" data-base="{pret}"><xsl:value-of select="pret"/></span>
                          <span class="currency-unit"> RON</span>
                        </div>
                      </div>
                    </div>
                  </div>
                </xsl:for-each>
              </div>
            </div>
          </section>

          <!-- 4. PAGINA PERSONAL (Inspirat de Aplicatia 3) -->
          <section id="personal-page" class="page-section">
            <div class="section-title">
              <h2>Echipa Noastră de Profesioniști</h2>
            </div>
            
            <div class="staff-table-container" style="margin-bottom: 40px;">
              <table>
                <thead>
                  <tr>
                    <th>Departament</th>
                    <th>Nume Angajat</th>
                    <th>Funcție</th>
                  </tr>
                </thead>
                <tbody>
                  <xsl:for-each select="hotel/personal/departament">
                    <xsl:variable name="deptName" select="@denumire"/>
                    <xsl:for-each select="angajat">
                      <tr>
                        <td><strong><xsl:value-of select="$deptName"/></strong></td>
                        <td><xsl:value-of select="nume"/> <xsl:text> </xsl:text> <xsl:value-of select="prenume"/></td>
                        <td><xsl:value-of select="functie"/></td>
                      </tr>
                    </xsl:for-each>
                  </xsl:for-each>
                </tbody>
              </table>
            </div>
          </section>

          <!-- 5. PAGINA REZERVARI -->
          <section id="rezervare-noua-page" class="page-section">
            <div class="booking-section" style="margin-top: 0;">
              <div class="section-title" style="margin-top: 0; margin-bottom: 30px;">
                <h2>Rezervă o Cameră Premium</h2>
              </div>
              
              <form id="hotel-booking-form">
                <div class="booking-form-grid">
                  <div class="form-group">
                    <label for="nume-input">Nume</label>
                    <input type="text" id="nume-input" required="required" placeholder="Popescu"/>
                  </div>
                  <div class="form-group">
                    <label for="prenume-input">Prenume</label>
                    <input type="text" id="prenume-input" required="required" placeholder="Ionut"/>
                  </div>
                  <div class="form-group">
                    <label for="telefon-input">Telefon</label>
                    <input type="tel" id="telefon-input" required="required" placeholder="07xxxxxxxx"/>
                  </div>
                  <div class="form-group">
                    <label for="varsta-input">Vârstă</label>
                    <input type="number" id="varsta-input" min="18" max="100" required="required" placeholder="30"/>
                  </div>
                  <div class="form-group">
                    <label for="sex-select">Sex</label>
                    <select id="sex-select" required="required">
                      <option value="M">Masculin</option>
                      <option value="F">Feminin</option>
                    </select>
                  </div>
                  <div class="form-group">
                    <label for="camera-select">Alege Camera Disponibilă</label>
                    <select id="camera-select" required="required">
                      <option value="">Alege o cameră...</option>
                      <xsl:for-each select="hotel/camere/camera[@disponibila='da']">
                        <option value="{@id}" data-price="{pret}">
                          Camera <xsl:value-of select="numar"/> (<xsl:value-of select="@tip"/>) - <xsl:value-of select="pret"/> RON
                        </option>
                      </xsl:for-each>
                    </select>
                  </div>
                  <div class="form-group">
                    <label for="date-input">Dată Check-In</label>
                    <input type="date" id="date-input" min="2026-02-01" max="2030-05-31" required="required"/>
                  </div>
                  <div class="form-group">
                    <label for="nopti-input">Număr Nopți</label>
                    <input type="number" id="nopti-input" min="1" max="30" value="1" required="required"/>
                  </div>
                </div>

                <div class="form-actions">
                  <div class="price-summary">
                    Preț estimat total: <span id="total-price-val">0.00</span><span id="booking-currency-unit"> RON</span> <br/>
                    <span style="font-size: 0.85rem; color: var(--text-muted);">
                      Echivalent: <span id="eur-price-val" style="font-size: 1rem; color: var(--secondary);">0.00</span> EUR | 
                      <span id="usd-price-val" style="font-size: 1rem; color: var(--secondary);">0.00</span> USD
                    </span>
                  </div>
                  <button type="submit" class="btn-primary">Finalizează Rezervarea</button>
                </div>
              </form>
            </div>
          </section>

          <!-- 6. PAGINA CONTACT (Harta incorporata) -->
          <section id="contact-page" class="page-section">
            <div class="section-title">
              <h2>Contact &amp; Localizare</h2>
            </div>
            <div class="booking-section" style="display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 30px; margin-bottom: 50px; margin-top: 0;">
              <div>
                <h3 style="color: var(--primary); margin-bottom: 15px; font-family: var(--font-serif);"><xsl:value-of select="hotel/@nume"/></h3>
                <p style="margin-bottom: 10px;"><strong>Adresă:</strong> Avinguda Vila de Blanes, 70, 17310 Lloret de Mar, Girona, Spania</p>
                <p style="margin-bottom: 10px;"><strong>Coordonate:</strong> 41.7000° N, 2.8458° E</p>
                <p style="margin-bottom: 10px;"><strong>Telefon:</strong> +34 972 36 00 00</p>
                <p style="margin-bottom: 10px;"><strong>Email:</strong> contact@grandhorizonresort.com</p>
                <p style="margin-bottom: 15px; color: var(--text-muted);">Vă așteptăm în însorita stațiune Lloret de Mar din Costa Brava pentru o vacanță de neuitat la malul mării Mediterane.</p>
              </div>
              <div style="border: 1px solid var(--border); border-radius: 8px; overflow: hidden; height: 300px;">
                <iframe src="https://maps.google.com/maps?q=41.7000,2.8458&amp;z=15&amp;output=embed" width="100%" height="100%" style="border:0;" allowfullscreen="" loading="lazy"></iframe>
              </div>
            </div>
          </section>

          <!-- 7. PAGINA TERMENI SI CONDITII -->
          <section id="termeni-page" class="page-section">
            <div class="section-title">
              <h2>Termeni &amp; Condiții</h2>
            </div>
            <div class="booking-section" style="margin-top: 0; margin-bottom: 50px;">
              <h3 style="color: var(--primary); margin-bottom: 20px;">Reguli Generale de Rezervare și Cazare</h3>
              <div style="max-height: 400px; overflow-y: scroll; border: 1px solid var(--border); padding: 30px; border-radius: 8px; background-color: var(--bg-input); font-size: 0.95rem; color: var(--text-muted); text-align: left; line-height:1.8;">
                <h4 style="color: var(--text-main); margin-bottom: 10px;">1. Politica de Check-In și Check-Out</h4>
                <p style="margin-bottom: 15px;">Ora oficială de check-in este începând cu 14:00, iar ora de check-out este până la 12:00. Solicitările de early check-in sau late check-out sunt supuse disponibilității și pot fi taxate suplimentar.</p>
                
                <h4 style="color: var(--text-main); margin-bottom: 10px;">2. Politica de Anulare a Rezervărilor</h4>
                <p style="margin-bottom: 15px;">Anularea gratuită este permisă cu până la 48 de ore înainte de data sosirii. În caz de anulare tardivă sau neprezentare (no-show), se va percepe contravaloarea primei nopți de cazare.</p>
                
                <h4 style="color: var(--text-main); margin-bottom: 10px;">3. Regulamentul Intern al Hotelului</h4>
                <p style="margin-bottom: 15px;">Fumatul este strict interzis în toate camerele și spațiile închise ale resortului, fiind permis doar în zonele special amenajate în exterior. Oaspeții au obligația de a respecta liniștea în intervalul orar 22:00 - 08:00.</p>
                
                <h4 style="color: var(--text-main); margin-bottom: 10px;">4. Garanții și Plăți</h4>
                <p style="margin-bottom: 15px;">La momentul efectuării check-in-ului, este necesară prezentarea unui act de identitate valabil și a unui card de credit sau a unei garanții cash pentru cheltuieli suplimentare.</p>
              </div>
            </div>
          </section>

        </main>

        <!-- Footer Global cu Cookie, GDPR, ANPC, adresa si legaturi -->
        <footer class="footer-gdpr">
          <div class="container footer-content">
            <div class="footer-section">
              <h4>Despre Noi</h4>
              <p><strong><xsl:value-of select="hotel/@nume"/></strong> - Lloret de Mar, Spania.</p>
              <p>Un refugiu luxos care combină arhitectura minimalistă cu peisajele idilice din Costa Brava, creat special pentru relaxarea și liniștea ta.</p>
            </div>
            
            <div class="footer-section">
              <h4>Linkuri Utile</h4>
              <ul class="footer-links-list">
                <li><a href="#home">Home</a></li>
                <li><a href="#camere">Camere premium</a></li>
                <li><a href="#restaurant">Restaurantul Fine Dining</a></li>
                <li><a href="#termeni">Politica GDPR și Protecția Datelor</a></li>
                <li><a href="#termeni">Politica de utilizare Cookies</a></li>
              </ul>
            </div>
            
            <div class="footer-section">
              <h4>Protecția Consumatorilor (ANPC RO)</h4>
              <p>În conformitate cu reglementările universitare românești, vă punem la dispoziție linkurile către Autoritatea Națională pentru Protecția Consumatorilor:</p>
              <div class="anpc-badges">
                <a href="https://anpc.ro" target="_blank" class="anpc-badge">ANPC - Site Oficial</a>
                <a href="https://ec.europa.eu/consumers/odr" target="_blank" class="anpc-badge">SOL - Litigii Online</a>
                <a href="https://anpc.ro/ce-este-sal/" target="_blank" class="anpc-badge">SAL - Litigii Alternative</a>
              </div>
            </div>
          </div>
          
          <div class="container footer-bottom">
            <p>&amp;copy; 2026 <xsl:value-of select="hotel/@nume"/>. Toate drepturile rezervate. | Adresă: Avinguda Vila de Blanes, 70, 17310 Lloret de Mar, Girona, Spania</p>
          </div>
        </footer>

        <!-- Toast Notification -->
        <div id="notification-toast" class="notification"></div>

        <!-- Injectare Curs Valutar pentru JS din XML -->
        <script>
          window.exchangeRates = {
            <xsl:for-each select="hotel/curs_valutar/moneda">
              "<xsl:value-of select="@cod"/>": <xsl:value-of select="."/><xsl:if test="position() != last()">,</xsl:if>
            </xsl:for-each>
          };
        </script>
        
        <!-- Importare script JS -->
        <script src="hotel.js"></script>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
