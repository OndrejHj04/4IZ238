<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    exclude-result-prefixes="xs"
    xpath-default-namespace="http://hajo01.cz/czech-football-league"
    version="3.0">
    
    <xsl:output method="html" html-version="5.0" encoding="utf-8"/>
    
    <xsl:variable name="total-teams" select="count(/league/team)"/>
    <xsl:variable name="avg-capacity" select="floor(sum(/league/team/stadium/capacity) div $total-teams)"/>
    
    <xsl:template match="/">
        <xsl:result-document href="katalog.html" method="html" version="5">
            <html>
                <head>
                    <title>Česká fotbalová liga | sezona <xsl:value-of select="league/season"/></title>
                    <link rel="stylesheet" type="text/css" href="styles.css"/>
                </head>
                <body>
                    <main>
                        <xsl:call-template name="page-header" />
                        <article>
                            <h3>Týmy:</h3>
                            <table>
                                <thead>
                                    <tr>
                                        <th>#</th>
                                        <th>Tým</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <xsl:for-each select="league/team">
                                        <xsl:sort select="name" data-type="text" order="ascending"/>
                                        <tr>  
                                            <td><xsl:value-of select="position()"/></td>
                                            <td>
                                                <a href="{generate-id()}.html"><xsl:value-of select="name"/></a>
                                            </td>
                                        </tr>
                                    </xsl:for-each>
                                </tbody>
                            </table>
                            <p>Počet týmů v lize: <xsl:value-of select="$total-teams"/></p>
                            <p>Průměrná kapacita stadionu: <xsl:value-of select="$avg-capacity"/></p>
                        </article>
                        <xsl:apply-templates select="league/team" />
                    </main>
                </body>
            </html>
        </xsl:result-document>   
    </xsl:template>

    <xsl:template match="team">
        <xsl:result-document href="{generate-id()}.html" method="html" version="5">   
            <html>
                <head>
                    <title><xsl:value-of select="name"/></title>
                    <link rel="stylesheet" type="text/css" href="styles.css"/>
                </head>
                <body>
                    <xsl:call-template name="page-header" />
                    <article>
                        <div style="display: flex; justify-content: space-between; align-items: center;">
                            <h2><xsl:value-of select="name"/></h2>
                            <a href="katalog.html" class="back">zpět</a>
                        </div>
                        <img src="{logo}" alt="{name} logo" width="200" />
                        <p>Založeno: <xsl:value-of select="founded"/></p>
                        <p>Město: <xsl:value-of select="city"/></p>
                        <p>Stadion: <xsl:value-of select="stadium/name"/> | kapacita: <xsl:value-of select="stadium/capacity"/></p>
                        <p>Trenér: <xsl:value-of select="coach"/></p>
                        <xsl:apply-templates select="players"/>
                        <xsl:apply-templates select="stadium/address"/>
                    </article>
                </body>
            </html>
        </xsl:result-document>
    </xsl:template>
    
    <xsl:template name="page-header">
        <div>
            <h1>Česká fotbalová liga</h1>
            <h2>Sezona <xsl:value-of select="/league/season"/></h2>
        </div>
    </xsl:template>
    
    <xsl:template match="players">
        <h3>Hráči: </h3>
        <table>
            <thead>
                <tr>
                    <th>#</th>
                    <th>Jméno</th>
                    <th>Příjmení</th>
                    <th>Narozen</th>
                    <th>Národnost</th>
                    <th>Pozice</th>
                    <th>Silnější noha</th>
                    <th>Zápasy</th>
                </tr>
            </thead>
            <tbody>
                <xsl:apply-templates select="player">
                    <xsl:sort select="jersey_number" data-type="number"/>
                </xsl:apply-templates>
            </tbody>
        </table>
    </xsl:template>

    <xsl:template match="player">
        <tr>
            <xsl:if test="@pid = ancestor::team/captain/@pid">
                <xsl:attribute name="class">captain</xsl:attribute>
                <xsl:attribute name="title">kapitán</xsl:attribute>
            </xsl:if>
            <td><xsl:value-of select="jersey_number"/></td>
            <td><xsl:value-of select="first_name"/></td>
            <td><xsl:value-of select="last_name"/></td>
            <td><xsl:value-of select="date_of_birth"/></td>
            <td><xsl:value-of select="nationality"/></td>
            <td><xsl:value-of select="position"/></td>
            <td><xsl:value-of select="foot"/></td>
            <td><xsl:value-of select="matches_count"/></td>
        </tr>
    </xsl:template>
    
    <xsl:template match="address">
        <div class="address">
            Adresa:
            <p>Ulice: <xsl:value-of select="street"/></p>
            <xsl:if test="house_number">
                <p>ČP: <xsl:value-of select="house_number"/></p>
            </xsl:if>
            <p>PSČ: <xsl:value-of select="postal_code"/></p>
         </div>
    </xsl:template>
    
</xsl:stylesheet>