<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" 
                xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:math="http://exslt.org/math"
                exclude-result-prefixes="math">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <!-- Definire variabile globale pentru cursuri valutare (Inspirat de Aplicatia 2) -->
  <xsl:variable name="eurRate" select="hotel/curs_valutar/moneda[@cod='EUR']"/>
  <xsl:variable name="usdRate" select="hotel/curs_valutar/moneda[@cod='USD']"/>

  <!-- Variabile globale pentru calcule statistice camere -->
  <xsl:variable name="totalRooms" select="count(hotel/camere/camera)"/>
  <xsl:variable name="sumPrices" select="sum(hotel/camere/camera/pret)"/>
  <xsl:variable name="avgPriceRon" select="$sumPrices div $totalRooms"/>

  <xsl:template match="/">
    <html lang="ro">
      <head>
        <meta charset="UTF-8"/>
        <title>Raport Financiar și Statistici - Grand Horizon Resort</title>
        <link rel="stylesheet" type="text/css" href="hotel.css"/>
        <style>
          .stats-container {
              background-color: var(--bg-card);
              border: 1px solid var(--border);
              border-radius: 12px;
              padding: 30px;
              margin-bottom: 30px;
          }
          .stats-grid {
              display: grid;
              grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
              gap: 20px;
              margin-top: 20px;
          }
          .formula-box {
              background-color: var(--bg-input);
              border: 1px dashed var(--primary);
              padding: 15px;
              border-radius: 6px;
              margin-top: 15px;
              font-family: monospace;
              font-size: 0.85rem;
              color: var(--primary);
          }
        </style>
      </head>
      <body>
        <!-- Header -->
        <header>
          <div class="container header-container">
            <div class="logo">
              <h1>Grand Horizon Resort</h1>
              <p>Raport Managerial &amp; Statistici Financiar-Valutare</p>
            </div>
            <nav>
              <ul>
                <li><a href="Hotel Grand Horizon Resort.html">Înapoi la Site-ul Principal</a></li>
              </ul>
            </nav>
          </div>
        </header>

        <!-- Main Content -->
        <main class="container" style="margin-top: 40px;">
          
          <div class="section-title">
            <h2>Analiză Matematică și Statistici (XSLT &amp; XPath)</h2>
          </div>

          <!-- Panou 1: Indicatori Generali de Pret -->
          <div class="stats-container">
            <h3>1. Indicatori de Tarifare și Calcule Medii</h3>
            <p style="color: var(--text-muted);">Următoarele date sunt calculate dinamic din documentul XML utilizând variabile globale, operații de diviziune și sumă.</p>
            
            <div class="stats-grid">
              <!-- Pretul Mediu in RON -->
              <div class="stat-card">
                <span class="stat-title">Preț Mediu Cameră (RON)</span>
                <span class="stat-value">
                  <xsl:value-of select="round($avgPriceRon * 100) div 100"/>
                  <span> RON</span>
                </span>
              </div>

              <!-- Pret Mediu in EUR -->
              <div class="stat-card teal-bar">
                <span class="stat-title">Preț Mediu Cameră (EUR)</span>
                <span class="stat-value">
                  <xsl:value-of select="round(($avgPriceRon div $eurRate) * 100) div 100"/>
                  <span> EUR</span>
                </span>
              </div>

              <!-- Pret Mediu in USD -->
              <div class="stat-card">
                <span class="stat-title">Preț Mediu Cameră (USD)</span>
                <span class="stat-value">
                  <xsl:value-of select="round(($avgPriceRon div $usdRate) * 100) div 100"/>
                  <span> USD</span>
                </span>
              </div>
            </div>


          </div>

          <!-- Panou 2: Extremele de Tarifare (Inspirat de math:max si math:min din Aplicatia 2) -->
          <div class="stats-container">
            <h3>2. Analiza Extremelor de Preț și Suprafețe</h3>
            <p style="color: var(--text-muted);">Determinarea minimului și maximului din seturile de date folosind sortare XSLT (echivalentul logic al funcțiilor math:min și math:max).</p>
            
            <div class="stats-grid">
              <!-- Camera cea mai ieftina -->
              <div class="stat-card">
                <span class="stat-title">Cea mai Ieftină Cameră</span>
                <span class="stat-value" style="color: var(--success);">
                  <xsl:for-each select="hotel/camere/camera">
                    <xsl:sort select="pret" data-type="number" order="ascending"/>
                    <xsl:if test="position() = 1">
                      Camera <xsl:value-of select="numar"/> - <xsl:value-of select="pret"/>
                    </xsl:if>
                  </xsl:for-each>
                  <span> RON</span>
                </span>
              </div>

              <!-- Camera cea mai scumpa -->
              <div class="stat-card teal-bar">
                <span class="stat-title">Cea mai Scumpă Cameră</span>
                <span class="stat-value" style="color: var(--danger);">
                  <xsl:for-each select="hotel/camere/camera">
                    <xsl:sort select="pret" data-type="number" order="descending"/>
                    <xsl:if test="position() = 1">
                      Camera <xsl:value-of select="numar"/> - <xsl:value-of select="pret"/>
                    </xsl:if>
                  </xsl:for-each>
                  <span> RON</span>
                </span>
              </div>

              <!-- Suprafata maxima camera -->
              <div class="stat-card">
                <span class="stat-title">Suprafață Maximă</span>
                <span class="stat-value">
                  <xsl:for-each select="hotel/camere/camera">
                    <xsl:sort select="suprafata" data-type="number" order="descending"/>
                    <xsl:if test="position() = 1">
                      <xsl:value-of select="suprafata"/>
                    </xsl:if>
                  </xsl:for-each>
                  <span> m²</span>
                </span>
              </div>
            </div>
          </div>

          <!-- Panou 3: Centralizator Rezervări cu Subtotaluri (Februarie - Mai 2026) -->
          <div class="stats-container">
            <h3>3. Centralizator Rezervări și Încasări Detaliate</h3>
            <p style="color: var(--text-muted); margin-bottom: 20px;">
              Situația rezervărilor din baza de date XML. Prețul total al fiecărei rezervări este calculat dinamic la procesare.
            </p>
            
            <div class="staff-table-container">
              <table>
                <thead>
                  <tr>
                    <th>Cod Rezervare</th>
                    <th>Nume Client</th>
                    <th>Cameră</th>
                    <th>Dată Check-In</th>
                    <th>Nopți</th>
                    <th>Preț/Noapte</th>
                    <th>Subtotal (RON)</th>
                  </tr>
                </thead>
                <tbody>
                  <xsl:for-each select="hotel/rezervari/rezervare">
                    <!-- Salvam ID-ul camerei pentru a o gasi in sectiunea camere -->
                    <xsl:variable name="roomId" select="camera_rezervata"/>
                    <!-- Gasim pretul camerei corespunzatoare -->
                    <xsl:variable name="roomPrice" select="//camera[@id = $roomId]/pret"/>
                    <xsl:variable name="nights" select="nopti"/>
                    
                    <tr>
                      <td><xsl:value-of select="@id"/></td>
                      <td><xsl:value-of select="client/nume"/><xsl:text> </xsl:text><xsl:value-of select="client/prenume"/></td>
                      <td>Camera <xsl:value-of select="//camera[@id = $roomId]/numar"/> (<xsl:value-of select="//camera[@id = $roomId]/@tip"/>)</td>
                      <td><xsl:value-of select="data_checkin"/></td>
                      <td><xsl:value-of select="$nights"/></td>
                      <td><xsl:value-of select="$roomPrice"/> RON</td>
                      <td style="color: var(--primary); font-weight: bold;">
                        <xsl:value-of select="$roomPrice * $nights"/> RON
                      </td>
                    </tr>
                  </xsl:for-each>
                </tbody>
              </table>
            </div>
          </div>
          
        </main>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
