<?xml version="1.0" encoding="UTF-8"?>

<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    xmlns:xml="http://www.w3.org/XML/1998/namespace">

    <xsl:output method="html" encoding="UTF-8" indent="yes"/>

    <xsl:variable name="tei-ns" select="'http://www.tei-c.org/ns/1.0'"/>

    <xsl:template match="/">

        <html lang="it">

            <head>
                <meta charset="UTF-8"/>

                <title>La Farfalla — Edizione Digitale</title>

                <style>
                    * { box-sizing: border-box; }
                    html { scroll-behavior: smooth; }
                    body { margin: 0; padding: 0; background: #f1f1f1; color: #222; font-family: Georgia, "Times New Roman", serif; }

                    /* HEADER */
                    header { background: #9b8b72; color: white; padding: 24px 35px; }
                    header h1 { margin: 0 0 8px 0; font-size: 30px; font-weight: normal; }
                    .sottotitolo-header { font-size: 13px; letter-spacing: 1.5px; color: #ddd; margin-bottom: 22px; }
                    .sottotitolo-header span { padding: 0 5px; }
                    .autore { margin-bottom: 18px; color: #ddd; font-size: 15px; }

                    /* LEGENDA */
                    .legenda { display: flex; flex-wrap: wrap; align-items: center; gap: 8px; background: white; color: #222; margin-top: 15px; padding: 12px 15px; border-radius: 6px; }
                    .legenda-titolo { font-weight: bold; margin-right: 6px; }
                    .legenda-item { padding: 5px 10px; border-radius: 4px; font-size: 14px; }
                    .legenda-persona { background: #ffe0e0; color: #9b1c1c; }
                    .legenda-luogo { background: #dff0ff; color: #075985; }
                    .legenda-org { background: #e5f5df; color: #27632a; }
                    .legenda-opera { background: #fff1cc; color: #8a5a00; }
                    .legenda-straniero { background: #eadcff; color: #6036a3; }

                    /* CONTENITORE */
                    .contenitore { width: 100%; max-width: 1700px; margin: 0 auto; padding: 25px; display: flex; gap: 25px; align-items: flex-start; }

                    /* FACSIMILE */
                    .facsimile { width: 28%; max-width: 500px; flex-shrink: 0; background: white; padding: 10px; box-shadow: 0 2px 8px rgba(0,0,0,.15); position: sticky; top: 20px; }
                    .facsimile img { display: block; width: 100%; height: auto; margin-bottom: 10px; }
                    .didascalia { padding: 8px 4px 2px 4px; color: #666; text-align: center; font-size: 13px; }

                    /* TESTO */
                    .testo { width: 72%; min-width: 0; background: white; padding: 25px; box-shadow: 0 2px 8px rgba(0,0,0,.10); }
                    .colonne { display: flex; align-items: flex-start; gap: 20px; }
                    .colonna-sinistra, .colonna-destra { width: 50%; min-width: 0; }
                    .colonna-sinistra { padding-right: 18px; border-right: 1px solid #ccc; }
                    .colonna-destra { padding-left: 2px; }
                    .testo-singolo { max-width: 900px; margin: 0 auto; }

                    /* BLOCCHI TESTUALI */
                    .blocco { margin: 0 0 40px 0; }

                    /* RIGHE */
                    .riga { display: block; margin: 0; padding: 0; min-height: 0.3em; line-height: 0.5; }
                    .linea-testo { display: block; margin-bottom: 2px; }
                    .linea-rientrata { display: inline-block; margin-left: 25px; }

                    /* TITOLO */
                    .titolo-sezione { display: block; width: 100%; text-align: center; margin: 0 0 15px 0; font-size: 20px; font-weight: bold; }
                    .gothic { font-family: "Old English Text MT", "UnifrakturCook", "Fraktur", serif; }
                    .titolo-sezione.titolo-grande { font-size: 35px; letter-spacing: 15px; }
                    .titolo-large { font-size: 1.8em; letter-spacing: 2px; text-align: center; margin-top: 25px; border-top: 2px solid #333; padding-top: 10px; }

                    /* PARAGRAFI BIBLIOGRAFIA */
                    .paragrafo-biblio { text-align: left; text-indent: 0; margin-bottom: 20px; padding-left: 20px; line-height: 1.4; }
                    .testo-corsivo { font-style: italic; }
                    .sezione-separatore { text-align: center; font-size: 1.2em; margin: 15px 0; color: #555; }

                    /* ENTITÀ */
                    .persona, .luogo, .organizzazione, .opera { padding: 1px 3px; border-radius: 3px; cursor: pointer; }
                    .persona { background: #ffe0e0; color: #9b1c1c; }
                    .luogo { background: #dff0ff; color: #075985; }
                    .organizzazione { background: #e5f5df; color: #27632a; }
                    .opera { background: #fff1cc; color: #8a5a00; }
                    .straniero { color: #6036a3; }
                    .corsivo { font-style: italic; }
                    .titolo-opera { font-style: normal !important; font-weight: bold; }
                    p.indent { text-indent: 1.5em; }
                    p.indent &gt; span.riga:first-child { display: inline !important; }

                    /* FORME ORIGINALI E NORMALIZZATE (BIBLIOGRAFIA) */
                    .choice { position: relative; display: inline-block; cursor: help; }
                    .choice .orig {
                        display: inline;
                        text-decoration: underline;
                        text-decoration-style: dotted;
                        text-decoration-color: #a68b6a;
                        text-underline-offset: 3px;
                    }
                    .choice .reg {
                        display: none;
                        position: absolute;
                        bottom: 135%;
                        left: 50%;
                        transform: translateX(-50%);
                        z-index: 10;
                        padding: 5px 9px;
                        background: #f5f0e7;
                        color: #594a3c;
                        border: 1px solid #d8cbb8;
                        border-radius: 3px;
                        font-size: 0.85em;
                        font-style: italic;
                        white-space: nowrap;
                        box-shadow: 0 3px 8px rgba(50, 35, 20, 0.10);
                    }
                    .choice:hover .reg { display: block; }

                    /* ABBREVIAZIONI ED ESPANSIONI (BIBLIOGRAFIA) */
                    .abbreviation { position: relative; display: inline-block; cursor: help; }
                    .abbreviation .abbr { font-style: italic; border-bottom: 1px dotted #a68b6a; }
                    .abbreviation .expan {
                        display: none;
                        position: absolute;
                        bottom: 135%;
                        left: 50%;
                        transform: translateX(-50%);
                        z-index: 10;
                        padding: 5px 9px;
                        background: #f5f0e7;
                        color: #594a3c;
                        border: 1px solid #d8cbb8;
                        border-radius: 3px;
                        font-size: 0.85em;
                        font-style: normal;
                        white-space: nowrap;
                        box-shadow: 0 3px 8px rgba(50, 35, 20, 0.10);
                    }
                    .abbreviation:hover .expan { display: block; }

                    /* NUMERO PAGINA */
                    .numero-pagina { display: block; text-align: center; margin-bottom: 20px; font-size: 14px; color: #555; }

                    /* SEPARATORI GRAFICI */
                    .separatore { text-align: center; margin: 8px 0; font-size: 13px; letter-spacing: 2px; color: #333; }
                    .separatore-documenti { border: none; border-top: 3px solid #9b8b72; max-width: 1100px; margin: 60px auto; }

                    /* POPUP */
                    .overlay { display: none; position: fixed; z-index: 999; inset: 0; background: rgba(0,0,0,.45); }
                    .info-box { display: none; position: fixed; z-index: 1000; left: 50%; top: 50%; transform: translate(-50%, -50%); width: 430px; max-width: 90%; max-height: 75vh; overflow-y: auto; background: white; padding: 25px; border-radius: 8px; box-shadow: 0 5px 30px rgba(0,0,0,.35); }
                    .info-box h3 { margin: 0 0 15px 0; color: #333; }
                    .info-box p { line-height: 1.5; margin: 0 0 10px 0; }
                    .chiudi { float: right; cursor: pointer; font-size: 22px; font-weight: bold; color: #555; }

                    /* POESIE */
                    .poem { font-style: italic; margin-top: 10px; }
                    .stanza { display: block; margin-bottom: 25px; }
                    .verse { display: block; margin: 0; text-align: left; font-size: 14px; }

                    /* CAPOLETTERA */
                    .dropcap { float: left; font-size: 50px; line-height: 40px; margin-right: 8px; }
                    .dropcap-grande { float: left; font-size: 80px; line-height: 70px; margin-right: 8px; }

                    /* NOTE */
                    .notes { font-style: normal; font-size: 12px; margin-top: 15px; }
                    .note { margin-bottom: 10px; }

                    /* ELEMENTI GRAFICI */
                    .graphic { text-align: center; margin: 25px 0; }
                    .graphic img { max-width: 50%; height: auto; display: block; margin: 0 auto; }
                    .graphic figcaption { max-width: 75%; margin: 12px auto 0; padding-top: 9px; border-top: 1px solid #ddd; color: #888; font-family: Georgia, serif; font-size: 12px; font-style: italic; line-height: 1.6; text-align: center; }
                    .ornament { text-align: center; margin: 8px 0 12px 0; }
                    .rule { border-top: 1px solid black; margin: 20px 0; }
                    .byline { text-align: right; margin-top: 10px; margin-bottom: 10px; }

                    /* PRESENTAZIONE DELLA RIVISTA */
                    .presentazione-rivista { max-width: 1100px; margin: 30px auto 35px; padding: 25px 35px; background-color: #faf9f6; border-left: 3px solid #9b8b72; }
                    .presentazione-rivista h2 { font-family: Georgia, serif; font-size: 23px; font-weight: normal; margin: 0 0 18px 0; color: #333; }
                    .presentazione-rivista p { font-size: 15px; line-height: 1.8; text-align: justify; color: #444; margin-bottom: 16px; }

                    /* TITOLO DELLA SINGOLA PAGINA */
                    .titolo-documento { max-width: 1100px; margin: 35px auto 30px; padding: 20px 35px; border-bottom: 1px solid #ccc; }
                    .etichetta-documento { font-size: 11px; letter-spacing: 2px; color: #95846b; }
                    .titolo-documento h2 { font-family: Georgia, serif; font-size: 30px; font-weight: normal; margin: 12px 0; color: #333; }
                    .autore-documento { font-size: 14px; color: #666; }
                </style>
            </head>
            <body>

                <!-- HEADER -->
                <header>
                    <h1>La Farfalla</h1>
                    <div class="sottotitolo-header">
                        Periodico fondato da Angelo Sommaruga
                        <span>·</span>
                        1876
                    </div>
                </header>

                <!-- PRESENTAZIONE DELLA RIVISTA -->
                <section class="presentazione-rivista">
                    <h2>La rivista</h2>

                    <p>
                        Fondata a Cagliari da Angelo Sommaruga,
                        <em>La Farfalla</em> fu pubblicata per la prima
                        volta il 27 febbraio 1876, con periodicità
                        quindicinale. Si presentava ai lettori come una
                        rivista «semplice, pulita, senza fregi e senza
                        fronzoli», caratterizzata da un'impostazione
                        grafica essenziale e quasi del tutto priva di
                        quegli elementi decorativi che avrebbero
                        contraddistinto le riviste successive.
                    </p>

                    <p>
                        Tra i principali collaboratori figuravano,
                        oltre a Giarelli, autore della maggior parte
                        degli articoli, Ottone Bacaredda, Felice
                        Cameroni, Paolo Valera, Ferdinando Fontana,
                        Cesario Testa, Domenico Milelli e Remigio Zena.
                    </p>

                    <p>
                        Nel 1877 Sommaruga si trasferì nuovamente
                        a Milano, portando con sé la rivista.
                        Il primo numero milanese, pubblicato il
                        30 settembre dello stesso anno, presentava
                        una nuova veste grafica, anticipatrice dello
                        stile Liberty: la testata era arricchita da
                        un disegno di Tranquillo Cremona, raffigurante
                        una graziosa fanciulla, inserito tra le prime
                        due lettere del titolo.
                    </p>
                </section>

                <!-- 1. PRIMO DOCUMENTO: VERISMO -->
                <xsl:for-each select="document('Farfalla_1879_10_10_Verismo.xml')/tei:TEI">
                    <section class="titolo-documento">
                        <span class="etichetta-documento">
                            PAGINA OGGETTO DELL'EDIZIONE DIGITALE
                        </span>

                        <h2>
                            <xsl:value-of select="normalize-space(tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title)"/>
                        </h2>

                        <div class="autore-documento">
                            <strong>Autore:</strong>
                            <xsl:text> </xsl:text>
                            <xsl:value-of select="normalize-space(tei:teiHeader/tei:fileDesc/tei:sourceDesc/tei:biblStruct/tei:analytic/tei:author)"/>
                        </div>

                        <div class="legenda">
                            <span class="legenda-titolo">Legenda:</span>
                            <span class="legenda-item legenda-persona">Persona</span>
                            <span class="legenda-item legenda-luogo">Luogo</span>
                            <span class="legenda-item legenda-org">Organizzazione</span>
                            <span class="legenda-item legenda-opera">Opera / pubblicazione</span>
                            <span class="legenda-item legenda-straniero">Lingua straniera</span>
                        </div>
                    </section>

                    <div class="contenitore">
                        <div class="facsimile">
                            <xsl:for-each select="tei:facsimile/tei:surface">
                                <img>
                                    <xsl:attribute name="src">
                                        <xsl:value-of select="tei:graphic/@url"/>
                                    </xsl:attribute>
                                    <xsl:attribute name="alt">
                                        <xsl:text>Facsimile - </xsl:text>
                                        <xsl:value-of select="normalize-space(ancestor::tei:TEI/tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title)"/>
                                    </xsl:attribute>
                                </img>
                            </xsl:for-each>
                            <div class="didascalia">
                                Facsimile della pagina originale.
                            </div>
                        </div>

                        <div class="testo">
                            <div class="colonne">
                                <div class="colonna-sinistra">
                                    <xsl:apply-templates select="tei:text/tei:body/tei:div/node()[self::tei:div[@facs='#zone_col1_block1' or @facs='#zone_col1_block2' or @facs='#zone_col1_block3' or @facs='#zone_col1_block4' or @facs='#zone_col1_block5' or @facs='#zone_col1_block6'] or self::tei:metamark[@type='sectionDivider']]"/>
                                </div>

                                <div class="colonna-destra">
                                    <xsl:apply-templates select="tei:text/tei:body/tei:div/tei:div[starts-with(@facs, '#zone_col2_block')]"/>
                                </div>
                            </div>
                        </div>
                    </div>
                </xsl:for-each>

                <hr class="separatore-documenti"/>

                <!-- 2. SECONDO DOCUMENTO: EMILIO ZOLA -->
                <xsl:for-each select="document('Farfalla_1879_9_6_Emiliozola.xml')/tei:TEI">
                    <section class="titolo-documento">
                        <span class="etichetta-documento">
                            PAGINA OGGETTO DELL'EDIZIONE DIGITALE
                        </span>

                        <h2>
                            <xsl:value-of select="normalize-space(tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title)"/>
                        </h2>

                        <div class="autore-documento">
                            <strong>Autore:</strong>
                            <xsl:text> </xsl:text>
                            <xsl:value-of select="normalize-space(tei:teiHeader/tei:fileDesc/tei:sourceDesc/tei:biblStruct/tei:analytic/tei:author)"/>
                        </div>

                        <div class="legenda">
                            <span class="legenda-titolo">Legenda:</span>
                            <span class="legenda-item legenda-persona">Persona</span>
                            <span class="legenda-item legenda-luogo">Luogo</span>
                            <span class="legenda-item legenda-org">Organizzazione</span>
                            <span class="legenda-item legenda-opera">Opera / pubblicazione</span>
                            <span class="legenda-item legenda-straniero">Lingua straniera</span>
                        </div>
                    </section>

                    <div class="contenitore">
                        <div class="facsimile">
                            <xsl:for-each select="tei:facsimile/tei:surface">
                                <img>
                                    <xsl:attribute name="src">
                                        <xsl:value-of select="tei:graphic/@url"/>
                                    </xsl:attribute>
                                    <xsl:attribute name="alt">
                                        <xsl:text>Facsimile - </xsl:text>
                                        <xsl:value-of select="normalize-space(ancestor::tei:TEI/tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title)"/>
                                    </xsl:attribute>
                                </img>
                            </xsl:for-each>
                            <div class="didascalia">
                                Facsimile della pagina originale.
                            </div>
                        </div>

                        <div class="testo">
                            <div class="colonne">
                                <div class="colonna-sinistra">
                                    <xsl:apply-templates select="tei:text/tei:body/tei:div/node()[self::tei:div[@facs='#zone_col1_block1' or @facs='#zone_col1_block2' or @facs='#zone_col1_block3' or @facs='#zone_col1_block4' or @facs='#zone_col1_block5' or @facs='#zone_col1_block6'] or self::tei:metamark[@type='sectionDivider']]"/>
                                </div>

                                <div class="colonna-destra">
                                    <xsl:apply-templates select="tei:text/tei:body/tei:div/tei:div[starts-with(@facs, '#zone_col2_block')]"/>
                                </div>
                            </div>
                        </div>
                    </div>
                </xsl:for-each>

                <hr class="separatore-documenti"/>

                <!-- 3. TERZO DOCUMENTO: BIBLIOGRAFIA -->
                <xsl:for-each select="document('Farfalla_1877_3_5_Bibliografia.xml')/tei:TEI">
                    <section class="titolo-documento">
                        <span class="etichetta-documento">
                            PAGINA OGGETTO DELL'EDIZIONE DIGITALE
                        </span>

                        <h2>
                            <xsl:value-of select="normalize-space(tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title[@type='main'])"/>
                            <xsl:if test="tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title[@type='subtitle']">
                                <xsl:text> — </xsl:text>
                                <xsl:value-of select="normalize-space(tei:teiHeader/tei:fileDesc/tei:titleStmt/tei:title[@type='subtitle'])"/>
                            </xsl:if>
                        </h2>
                    </section>

                    <div class="contenitore">
                        <div class="facsimile">
                            <xsl:for-each select="tei:facsimile/tei:surface">
                                <img>
                                    <xsl:attribute name="src">
                                        <xsl:value-of select="tei:graphic/@url"/>
                                    </xsl:attribute>
                                    <xsl:attribute name="alt">
                                        <xsl:text>Facsimile - </xsl:text>
                                        <xsl:value-of select="tei:graphic/@url"/>
                                    </xsl:attribute>
                                </img>
                            </xsl:for-each>
                            <div class="didascalia">
                                Facsimile delle pagine originali.
                            </div>
                        </div>

                        <div class="testo">
                            <div class="testo-singolo">
                                <xsl:apply-templates select="tei:text/tei:body/tei:div[@type='bibliography']" mode="biblio"/>
                            </div>
                        </div>
                    </div>
                </xsl:for-each>

                <!-- OVERLAY -->
                <div id="overlay" class="overlay" onclick="chiudiInfo()"></div>

                <!-- POPUP -->
                <div id="infoBox" class="info-box">
                    <span class="chiudi" onclick="chiudiInfo()">×</span>
                    <h3 id="infoTitolo"></h3>
                    <div id="infoTesto"></div>
                </div>

                <!-- JAVASCRIPT -->
                <script type="text/javascript">
                    function mostraInfo(titolo, testo) {
                        document.getElementById("infoTitolo").textContent = titolo;
                        document.getElementById("infoTesto").innerHTML = testo;
                        document.getElementById("infoBox").style.display = "block";
                        document.getElementById("overlay").style.display = "block";
                    }

                    function caricaLista(file, elemento, id, tipo) {
                        fetch(file)
                            .then(function(response) {
                                if (!response.ok) {
                                    throw new Error("Impossibile caricare " + file);
                                }
                                return response.text();
                            })
                            .then(function(data) {
                                var parser = new DOMParser();
                                var xml = parser.parseFromString(data, "text/xml");
                                var elementi = xml.getElementsByTagNameNS("http://www.tei-c.org/ns/1.0", elemento);

                                for (var i = 0; i &lt; elementi.length; i++) {
                                    var xmlId = elementi[i].getAttributeNS("http://www.w3.org/XML/1998/namespace", "id");

                                    if (xmlId === id) {
                                        var nomeElemento = elementi[i].getElementsByTagNameNS(
                                            "http://www.tei-c.org/ns/1.0",
                                            elemento === "person"
                                                ? "persName"
                                                : elemento === "place"
                                                    ? "placeName"
                                                    : elemento === "org"
                                                        ? "orgName"
                                                        : "title"
                                        )[0];

                                        var note = elementi[i].getElementsByTagNameNS("http://www.tei-c.org/ns/1.0", "note");
                                        var titolo = nomeElemento ? nomeElemento.textContent.trim() : id;
                                        var testo = "";

                                        for (var j = 0; j &lt; note.length; j++) {
                                            testo += "&lt;p&gt;" + note[j].textContent.trim() + "&lt;/p&gt;";
                                        }

                                        if (testo === "") {
                                            testo = "Nessuna informazione disponibile.";
                                        }

                                        mostraInfo(titolo, testo);
                                        return;
                                    }
                                }

                                mostraInfo(tipo, "Nessuna informazione disponibile.");
                            })
                            .catch(function(error) {
                                mostraInfo("Errore", error.message);
                            });
                    }

                    function mostraInfoPersona(id) {
                        caricaLista("coverlessListPerson.xml", "person", id, "Persona");
                    }

                    function mostraInfoLuogo(id) {
                        caricaLista("coverlessListPlace.xml", "place", id, "Luogo");
                    }

                    function mostraInfoOrg(id) {
                        caricaLista("coverlessListOrganization.xml", "org", id, "Organizzazione");
                    }

                    function mostraInfoBibl(id) {
                        var idNormalizzato = id === "assomoir" ? "assommoir" : id;
                        caricaLista("coverlessListWork.xml", "bibl", idNormalizzato, "Opera / pubblicazione");
                    }

                    function chiudiInfo() {
                        document.getElementById("infoBox").style.display = "none";
                        document.getElementById("overlay").style.display = "none";
                    }

                    document.addEventListener("keydown", function(event) {
                        if (event.key === "Escape") {
                            chiudiInfo();
                        }
                    });
                </script>
            </body>
        </html>
    </xsl:template>

    <!-- ========================================================= -->
    <!-- TEMPLATE MODALITÀ BIBLIOGRAFIA (mode="biblio")            -->
    <!-- ========================================================= -->
    <xsl:template match="tei:div[@type='bibliography']" mode="biblio">
        <div class="sezione-bibliografia">
            <xsl:apply-templates mode="biblio"/>
        </div>
    </xsl:template>

    <xsl:template match="tei:div[@type='bibliography']/tei:head" mode="biblio">
        <h3 class="titolo-large">
            <xsl:apply-templates mode="biblio"/>
        </h3>
    </xsl:template>

    <xsl:template match="tei:p" mode="biblio">
        <p class="paragrafo-biblio">
            <xsl:apply-templates mode="biblio"/>
        </p>
    </xsl:template>

    <xsl:template match="tei:foreign[@rend='italic']" mode="biblio">
        <span class="testo-corsivo straniero">
            <xsl:apply-templates mode="biblio"/>
        </span>
    </xsl:template>

    <xsl:template match="tei:lb" mode="biblio">
        <span class="linea-testo">
            <xsl:apply-templates mode="biblio"/>
        </span>
    </xsl:template>

    <xsl:template match="tei:lb[@rend='line-indented']" mode="biblio">
        <br/>
        <span class="linea-rientrata"></span>
    </xsl:template>

    <xsl:template match="tei:metamark[@function='sectionDivider']" mode="biblio">
        <div class="sezione-separatore">
            <xsl:apply-templates mode="biblio"/>
        </div>
    </xsl:template>

    <xsl:template match="tei:term" mode="biblio">
        <span class="termine-tecnico">
            <xsl:apply-templates mode="biblio"/>
        </span>
    </xsl:template>

    <xsl:template match="tei:choice[tei:orig and tei:reg]" mode="biblio">
        <span class="choice">
            <span class="orig">
                <xsl:apply-templates select="tei:orig" mode="biblio"/>
            </span>
            <span class="reg">
                <xsl:apply-templates select="tei:reg" mode="biblio"/>
            </span>
        </span>
    </xsl:template>

    <xsl:template match="tei:choice[tei:abbr and tei:expan]" mode="biblio">
        <span class="abbreviation">
            <span class="abbr">
                <xsl:apply-templates select="tei:abbr" mode="biblio"/>
            </span>
            <span class="expan">
                <xsl:apply-templates select="tei:expan" mode="biblio"/>
            </span>
        </span>
    </xsl:template>

    <xsl:template match="tei:persName" mode="biblio">
        <xsl:apply-templates select="."/>
    </xsl:template>

    <xsl:template match="tei:placeName" mode="biblio">
        <xsl:apply-templates select="."/>
    </xsl:template>

    <xsl:template match="tei:orgName" mode="biblio">
        <xsl:apply-templates select="."/>
    </xsl:template>

    <xsl:template match="tei:title[@ref]" mode="biblio">
        <xsl:apply-templates select="."/>
    </xsl:template>

    <xsl:template match="text()" mode="biblio">
        <xsl:value-of select="."/>
    </xsl:template>

    <!-- ========================================================= -->
    <!-- TEMPLATE STANDARD (VERISMO & EMILIO ZOLA)                -->
    <!-- ========================================================= -->

    <!-- DIV -->
    <xsl:template match="tei:div">
        <div class="blocco">
            <xsl:apply-templates/>
        </div>
    </xsl:template>

    <!-- CB -->
    <xsl:template match="tei:cb"/>

    <!-- PB -->
    <xsl:template match="tei:pb"/>

    <!-- FW -->
    <xsl:template match="tei:fw">
        <span class="numero-pagina">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <!-- LB -->
    <xsl:template match="tei:lb">
        <span class="riga">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <!-- PERSONE -->
    <xsl:template match="tei:persName">
        <xsl:variable name="id" select="substring-after(@ref, '#')"/>
        <span class="persona" onclick="mostraInfoPersona('{$id}')">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <!-- LUOGHI -->
    <xsl:template match="tei:placeName">
        <xsl:variable name="id" select="substring-after(@ref, '#')"/>
        <span class="luogo" onclick="mostraInfoLuogo('{$id}')">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <!-- ORGANIZZAZIONI -->
    <xsl:template match="tei:orgName">
        <xsl:variable name="id" select="substring-after(@ref, '#')"/>
        <span class="organizzazione" onclick="mostraInfoOrg('{$id}')">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <!-- TITOLI -->
    <xsl:template match="tei:title[@ref]">
        <xsl:variable name="id" select="substring-after(@ref, '#')"/>
        <span class="opera" onclick="mostraInfoBibl('{$id}')">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <!-- FOREIGN -->
    <xsl:template match="tei:foreign">
        <span class="straniero">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <!-- HI ITALIC -->
    <xsl:template match="tei:hi[@rend='italic']">
        <span class="corsivo">
            <xsl:if test="@xml:lang">
                <xsl:attribute name="class">corsivo straniero</xsl:attribute>
            </xsl:if>
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <!-- HEAD -->
    <xsl:template match="tei:head">
        <h2 class="titolo-sezione">
            <xsl:apply-templates/>
        </h2>
    </xsl:template>

    <!-- SEPARATORI GRAFICI -->
    <xsl:template match="tei:metamark[@type='sectionDivider']">
        <div class="separatore">
            <xsl:apply-templates/>
        </div>
    </xsl:template>

    <!-- NAME -->
    <xsl:template match="tei:name">
        <span>
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <!-- TESTO SEMPLICE -->
    <xsl:template match="text()">
        <xsl:value-of select="."/>
    </xsl:template>

    <!-- CAPOLETTERA -->
    <xsl:template match="tei:hi[@rend='dropcap']">
        <span class="dropcap">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <xsl:template match="tei:hi[@rend='dropcap-large']">
        <span class="dropcap-grande">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <!-- TITOLI SPECIALI -->
    <xsl:template match="tei:head[@rend='gothic']">
        <span class="titolo-sezione gothic">
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <xsl:template match="tei:head[@rend='large']">
        <h2 class="titolo-sezione titolo-grande">
            <xsl:apply-templates/>
        </h2>
    </xsl:template>

    <!-- NOTE -->
    <xsl:template match="tei:div[@type='notes']">
        <div class="notes">
            <xsl:apply-templates/>
        </div>
    </xsl:template>

    <xsl:template match="tei:note">
        <div class="note">
            <xsl:apply-templates/>
        </div>
    </xsl:template>

    <!-- FIGURE -->
    <xsl:template match="tei:figure[tei:graphic]">
        <figure class="graphic">
            <img>
                <xsl:attribute name="src">
                    <xsl:value-of select="tei:graphic/@url"/>
                </xsl:attribute>
                <xsl:attribute name="alt">
                    <xsl:value-of select="tei:figDesc"/>
                </xsl:attribute>
            </img>
            <xsl:if test="tei:figDesc">
                <figcaption>
                    <xsl:value-of select="tei:figDesc"/>
                </figcaption>
            </xsl:if>
        </figure>
    </xsl:template>

    <xsl:template match="tei:figure[@type='ornament']">
        <div class="ornament">
            <span>✦✦✦</span>
        </div>
    </xsl:template>

    <xsl:template match="tei:milestone[@unit='rule']">
        <div class="rule"></div>
    </xsl:template>

    <xsl:template match="tei:byline">
        <div class="byline">
            <xsl:apply-templates/>
        </div>
    </xsl:template>

    <!-- PARAGRAFI -->
    <xsl:template match="tei:p">
        <p>
            <xsl:attribute name="class">
                <xsl:if test="contains(@rend, 'first-line-indented') or contains(@rend, 'line-indented')">indent </xsl:if>
                <xsl:if test="contains(@rend, 'italic')">corsivo </xsl:if>
            </xsl:attribute>
            <xsl:apply-templates/>
        </p>
    </xsl:template>

    <xsl:template match="tei:title">
        <span>
            <xsl:if test="normalize-space(.) = &quot;Fisiologia dell'adulterio&quot;">
                <xsl:attribute name="class">titolo-opera</xsl:attribute>
            </xsl:if>
            <xsl:apply-templates/>
        </span>
    </xsl:template>

    <!-- STANZE DI POESIA -->
    <xsl:template match="tei:lg">
        <div class="stanza">
            <xsl:apply-templates/>
        </div>
    </xsl:template>

    <!-- VERSI -->
    <xsl:template match="tei:l">
        <div class="verse">
            <xsl:apply-templates/>
        </div>
    </xsl:template>

    <!-- SECTION DIVIDER -->
    <xsl:template match="tei:metamark[@function='sectionDivider']">
        <hr class="section-divider"/>
    </xsl:template>

    <!-- CITAZIONI -->
    <xsl:template match="tei:q">
        <q>
            <xsl:apply-templates/>
        </q>
    </xsl:template>

</xsl:stylesheet>