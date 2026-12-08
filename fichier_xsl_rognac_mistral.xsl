<?xml version="1.0" encoding="UTF-8"?>
<!--
  Feuille de style XSLT 1.0
  Transforme l'édition TEI (double encodage orig/reg + abbr/expan)
  en une page HTML unique présentant :
    - l'édition semi-diplomatique (formes originales, sauts de ligne) ;
    - l'édition courante (formes normalisées, lignes fondues) ;
  avec bascule JavaScript entre les deux, et index des personnes
  et des lieux générés automatiquement à partir du teiHeader.

  Utilisation :
    xsltproc edition.xsl edition.xml > index.html
    ou : saxon -s:edition.xml -xsl:edition.xsl -o:index.html
-->
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:tei="http://www.tei-c.org/ns/1.0"
  exclude-result-prefixes="tei">

  <xsl:output method="html" encoding="UTF-8" indent="yes"
    doctype-system="about:legacy-compat"/>

  <!-- ==================== PAGE ==================== -->
  <xsl:template match="/">
    <html lang="fr">
      <head>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title><xsl:apply-templates select="//tei:titleStmt/tei:title"/></title>
        <style>
          :root { font-family: Georgia, "Times New Roman", serif; color: #1f2937; background: #f8f6f2; }
          body { max-width: 60rem; margin: 0 auto; padding: 2rem 1rem; line-height: 1.6; }
          header.site { text-align: center; border-bottom: 2px solid #92400e; padding-bottom: 1rem; margin-bottom: 1.5rem; }
          h1 { font-size: 1.5rem; color: #92400e; margin: 0 0 .3rem; }
          h2 { font-size: 1.15rem; color: #92400e; border-bottom: 1px solid #d6c7b0; padding-bottom: .2rem; }
          .toggle { text-align: center; margin: 1rem 0 2rem; }
          .toggle button { font-family: inherit; font-size: 1rem; padding: .45rem 1.2rem; margin: 0 .3rem;
            border: 1px solid #92400e; background: #fff; color: #92400e; cursor: pointer; border-radius: 4px; }
          .toggle button.on { background: #92400e; color: #fff; }
          body.courant .diplo { display: none; }
          body.courant .lb { display: none; }
          body.courant .courant { display: inline; }
          body.diplo .courant { display: none; }
          .diplo, .courant { display: inline; }
          .act { position: relative; border-left: 3px solid #d6c7b0; padding-left: 11rem; margin: 0 0 1.6rem; }
          .act h3 { margin: 0 0 .3rem; font-size: 1rem; color: #6b7280; font-weight: normal; }
          .marge { position: absolute; left: 0; top: 0; width: 9.5rem; font-style: italic; color: #6b7280;
            font-size: .9rem; border-right: 1px solid #e5ddd0; padding-right: .6rem; }
          .fw { text-align: right; color: #6b7280; font-size: .9rem; }
          .head-folio { text-align: center; font-style: italic; margin-bottom: 1.5rem; }
          .timbre { color: #6b7280; font-size: .9em; }
          .pers, .place { color: #1d4ed8; text-decoration: none; border-bottom: 1px dotted #1d4ed8; }
          .pers:hover, .place:hover { background: #dbeafe; }
          ul.index { list-style: none; padding-left: 0; }
          ul.index li { padding: .15rem 0; }
          .note-ed { font-size: .9rem; color: #6b7280; }
          footer { margin-top: 3rem; border-top: 1px solid #d6c7b0; padding-top: 1rem; font-size: .85rem; color: #6b7280; }
          .parallel { display: flex; gap: 1.5rem; align-items: flex-start; }
          .facsimile { flex: 0 0 26rem; position: sticky; top: 1rem; }
          .facsimile img { width: 100%; display: block; border: 1px solid #d6c7b0; background: #fff; }
          .facsimile .caption { font-size: .85rem; color: #6b7280; margin-top: .4rem; }
          #texte { flex: 1; min-width: 0; }
          @media (max-width: 48rem) {
            .parallel { flex-direction: column; }
            .facsimile { position: static; width: 100%; flex: none; }
            .act { padding-left: 0; }
            .marge { position: static; width: auto; border-right: none; margin-bottom: .3rem; }
          }
        </style>
      </head>
      <body class="diplo">
        <header class="site">
          <h1><xsl:apply-templates select="//tei:titleStmt/tei:title"/></h1>
          <p class="note-ed">Transcription : <xsl:value-of select="//tei:respStmt/tei:name"/></p>
          <div class="toggle">
            <button type="button" id="btn-diplo" class="on"
              onclick="setEdition('diplo')">Édition semi-diplomatique</button>
            <button type="button" id="btn-courant"
              onclick="setEdition('courant')">Édition courante</button>
          </div>
        </header>

        <div class="parallel">
          <xsl:if test="//tei:facsimile/tei:surface">
            <aside class="facsimile">
              <img src="{//tei:facsimile/tei:surface/@url}"
                alt="{//tei:facsimile/tei:surface/tei:desc}"/>
              <p class="caption"><xsl:value-of select="//tei:facsimile/tei:surface/tei:desc"/></p>
            </aside>
          </xsl:if>
          <section id="texte">
            <xsl:apply-templates select="//tei:teiHeader/tei:fileDesc//tei:msDesc"/>
            <xsl:apply-templates select="//tei:body/tei:div[@type='folio']"/>
          </section>
        </div>

        <section id="index">
          <h2>Index des personnes</h2>
          <ul class="index">
            <xsl:for-each select="//tei:particDesc//tei:person">
              <xsl:sort select="tei:persName[@type='orig']"/>
              <li id="idx-{@xml:id}">
                <xsl:apply-templates select="tei:persName[@type='orig']/text()"/>
                <xsl:if test="tei:roleName[@type='occupation']">
                  <xsl:text>, </xsl:text><xsl:value-of select="tei:roleName[@type='occupation']"/>
                </xsl:if>
                <xsl:if test="tei:event/tei:desc">
                  <span class="note-ed"> — <xsl:value-of select="tei:event/tei:desc"/></span>
                </xsl:if>
                <xsl:if test="tei:note">
                  <span class="note-ed"> — <xsl:value-of select="tei:note"/></span>
                </xsl:if>
              </li>
            </xsl:for-each>
          </ul>
          <h2>Index des lieux</h2>
          <ul class="index">
            <xsl:for-each select="//tei:settingDesc//tei:place">
              <xsl:sort select="tei:placeName"/>
              <li id="idx-{@xml:id}">
                <xsl:value-of select="tei:placeName"/>
                <span class="note-ed"> — <xsl:value-of select="tei:desc"/></span>
              </li>
            </xsl:for-each>
          </ul>
        </section>

        <footer>
          <p>Double édition semi-diplomatique et courante. L'édition semi-diplomatique
          conserve la graphie et les abréviations de l'original ; l'édition courante
          les développe et normalise. Codage TEI P5, feuille XSLT 1.0.</p>
        </footer>

        <script>
          function setEdition(mode) {
            document.body.className = mode;
            document.getElementById('btn-diplo').classList.toggle('on', mode === 'diplo');
            document.getElementById('btn-courant').classList.toggle('on', mode === 'courant');
          }
        </script>
      </body>
    </html>
  </xsl:template>

  <!-- ==================== MANUSCRIT ==================== -->
  <xsl:template match="tei:msDesc">
    <p class="fw"><xsl:value-of select="tei:msIdentifier/tei:settlement"/>,
    <xsl:value-of select="tei:msIdentifier/tei:repository"/> —
    <xsl:value-of select="tei:msIdentifier/tei:idno"/></p>
  </xsl:template>

  <!-- Folio -->
  <xsl:template match="tei:div[@type='folio']">
    <div class="head-folio">
      <xsl:apply-templates select="tei:fw[@type='folio-number']"/>
      <xsl:apply-templates select="tei:head[@type='folio-title']"/>
    </div>
    <xsl:apply-templates select="tei:div[@type='act']"/>
    <xsl:if test="tei:note[@xml:id]">
      <p class="note-ed"><xsl:value-of select="tei:note[@xml:id]//tei:p"/></p>
    </xsl:if>
  </xsl:template>

  <xsl:template match="tei:head[@type='folio-title']">
    <span class="courant"><xsl:text>[</xsl:text></span>
    <xsl:apply-templates/>
    <span class="courant"><xsl:text>]</xsl:text></span>
  </xsl:template>

  <!-- Acte -->
  <xsl:template match="tei:div[@type='act']">
    <section class="act" id="{@xml:id}">
      <aside class="marge">
        <xsl:apply-templates select="tei:note[@type='marge']/node()"/>
      </aside>
      <h3>Acte n° <xsl:value-of select="@n"/> — <xsl:value-of select="tei:head/tei:date"/></h3>
      <xsl:apply-templates select="tei:p"/>
    </section>
  </xsl:template>

  <!-- Ligne : affichée seulement en mode semi-diplomatique -->
  <xsl:template match="tei:lb">
    <br class="lb"/>
  </xsl:template>

  <!-- Double lecture : orig/reg et abbr/expan -->
  <xsl:template match="tei:choice">
    <span class="ch">
      <span class="diplo"><xsl:apply-templates select="tei:orig | tei:abbr"/></span>
      <span class="courant"><xsl:apply-templates select="tei:reg | tei:expan"/></span>
    </span>
  </xsl:template>

  <!-- Timbres, paraphe -->
  <xsl:template match="tei:figure">
    <span class="timbre">[<xsl:value-of select="tei:figDesc"/>]</span>
  </xsl:template>

  <!-- Noms propres avec renvoi à l'index (id d'ancrage : idx-<identifiant>) -->
  <xsl:template match="tei:persName | tei:placeName">
    <xsl:variable name="ref" select="substring-after(@ref, '#')"/>
    <a class="{local-name()}">
      <xsl:attribute name="href">
        <xsl:if test="$ref">
          <xsl:value-of select="concat('#idx-', $ref)"/>
        </xsl:if>
      </xsl:attribute>
      <xsl:apply-templates/>
    </a>
  </xsl:template>

  <!-- Filet de folio (numéro) -->
  <xsl:template match="tei:fw[@type='folio-number']">
    <span class="timbre">Folio <xsl:value-of select="."/> — </span>
  </xsl:template>

  <xsl:template match="tei:roleName">
    <span class="courant"></span><xsl:apply-templates/>
  </xsl:template>

</xsl:stylesheet>