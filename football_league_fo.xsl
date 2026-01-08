<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema"
    xmlns:fo="http://www.w3.org/1999/XSL/Format"
    xpath-default-namespace="http://hajo01.cz/czech-football-league"
    version="3.0">
    
    <xsl:output method="xml" encoding="UTF-8" indent="yes"/>
    
    <xsl:variable name="document-title">
        Katalog týmů 1. české fotbalové ligy pro sezonu <xsl:value-of select="/league/season"/>
    </xsl:variable>
    
    <xsl:template match="/">
        <fo:root language="cs" font-family="DejaVu Sans" font-size="16px">
            <fo:layout-master-set>
                <fo:simple-page-master margin="2cm"
                    master-name="first" page-height="29.7cm" page-width="21cm">
                    <fo:region-body margin="1cm"/>
                    <fo:region-before extent="0.5cm"/>
                    <fo:region-after extent="0.5cm"/>
                </fo:simple-page-master>
                <fo:simple-page-master margin="2cm"
                    master-name="rest" page-height="29.7cm" page-width="21cm">
                    <fo:region-body margin="1cm"/>
                    <fo:region-before extent="0.5cm"/>
                    <fo:region-after extent="0.5cm"/>
                </fo:simple-page-master>
            </fo:layout-master-set>
            
            <fo:page-sequence master-reference="first">
                <fo:flow flow-name="xsl-region-body">
                    <fo:block font-size="24px" space-before="5cm" font-weight="bold" text-align="center">
                        Semestrální práce 4IZ238
                    </fo:block>
                    <fo:block font-size="30px" font-weight="bold" space-before="1cm" text-align="center">
                        <xsl:value-of select="$document-title"/>
                    </fo:block>                   
                    <fo:block font-size="30px" font-weight="bold" space-before="1cm" text-align="center">
                        Ondřej Hájek
                    </fo:block>  
                </fo:flow>
            </fo:page-sequence>
            
            <fo:page-sequence master-reference="rest">
                
                <fo:static-content flow-name="xsl-region-before">
                    <fo:block text-align="right" font-size="16px">
                        <xsl:value-of select="$document-title"/>
                    </fo:block>   
                </fo:static-content>
                
                <fo:static-content flow-name="xsl-region-after">
                    <fo:block text-align="center" font-size="16px">                        
                        Strana <fo:page-number/>
                    </fo:block>
                </fo:static-content>
                
                <fo:flow flow-name="xsl-region-body">
                    <fo:block break-before="page" font-weight="bold" font-size="30px" space-after="0.8cm">
                        Obsah
                    </fo:block>
                    <fo:block>
                        <xsl:for-each select="league/team">
                            <xsl:sort select="name" data-type="text" order="ascending"/>
                            <fo:block text-align-last="justify" space-after="0.2cm" font-size="18px">
                                <fo:basic-link internal-destination="{generate-id(.)}">
                                    <xsl:value-of select="name"/>
                                </fo:basic-link>
                                <fo:leader leader-pattern="dots"/>
                                <fo:page-number-citation ref-id="{generate-id(.)}"/>
                            </fo:block>
                        </xsl:for-each>
                    </fo:block>
                    
                    <xsl:apply-templates select="league/team" mode="team">
                        <xsl:sort select="name" data-type="text" order="ascending"/>
                    </xsl:apply-templates>
                </fo:flow>            
            </fo:page-sequence>
        </fo:root>
    </xsl:template>    
    
    <xsl:template match="team" mode="team">
        <fo:block id="{generate-id(.)}" break-before="page" font-weight="bold" font-size="30px" space-after="0.5cm">
            <xsl:value-of select="name"/>
        </fo:block>
        
        <fo:block space-after="0.5cm">
            <xsl:apply-templates select="logo"/>
        </fo:block>
        
        <fo:block space-after="0.5cm" line-height="1.6">
            <fo:block>Založeno: <xsl:value-of select="founded"/></fo:block>
            <fo:block>Město: <xsl:value-of select="city"/></fo:block>
            <fo:block>Stadion: <xsl:value-of select="stadium/name"/> | kapacita: <xsl:value-of select="stadium/capacity"/></fo:block>
            <fo:block>Trenér: <xsl:value-of select="coach"/></fo:block>
        </fo:block>
        
        <xsl:apply-templates select="players"/>
        
        <xsl:apply-templates select="stadium/address"/>
    </xsl:template>   
    
    <xsl:template match="players">
        <fo:block font-weight="bold" font-size="16px" space-before="0.5cm" space-after="0.3cm">
            Hráči:
        </fo:block>
        <fo:table border="0.02cm solid black" border-collapse="collapse" font-size="14px" table-layout="fixed" width="100%">
            <fo:table-column column-width="6%"/>
            <fo:table-column column-width="13%"/>
            <fo:table-column column-width="13%"/>
            <fo:table-column column-width="15%"/>
            <fo:table-column column-width="15%"/>
            <fo:table-column column-width="13%"/>
            <fo:table-column column-width="13%"/>
            <fo:table-column column-width="12%"/>
            
            <fo:table-header>
                <fo:table-row background-color="#cccccc" font-weight="bold">
                    <fo:table-cell border="0.02cm solid black" padding="0.1cm">
                        <fo:block>#</fo:block>
                    </fo:table-cell>
                    <fo:table-cell border="0.02cm solid black" padding="0.1cm">
                        <fo:block>Jméno</fo:block>
                    </fo:table-cell>
                    <fo:table-cell border="0.02cm solid black" padding="0.1cm">
                        <fo:block>Příjmení</fo:block>
                    </fo:table-cell>
                    <fo:table-cell border="0.02cm solid black" padding="0.1cm">
                        <fo:block>Narozen</fo:block>
                    </fo:table-cell>
                    <fo:table-cell border="0.02cm solid black" padding="0.1cm">
                        <fo:block>Národnost</fo:block>
                    </fo:table-cell>
                    <fo:table-cell border="0.02cm solid black" padding="0.1cm">
                        <fo:block>Pozice</fo:block>
                    </fo:table-cell>
                    <fo:table-cell border="0.02cm solid black" padding="0.1cm">
                        <fo:block>Silnější noha</fo:block>
                    </fo:table-cell>
                    <fo:table-cell border="0.02cm solid black" padding="0.1cm">
                        <fo:block>Zápasy</fo:block>
                    </fo:table-cell>
                </fo:table-row>
            </fo:table-header>
            
            <fo:table-body>
                <xsl:apply-templates select="player">
                    <xsl:sort select="jersey_number" data-type="number"/>
                </xsl:apply-templates>
            </fo:table-body>
        </fo:table>
    </xsl:template>
    
    <xsl:template match="player">
        <fo:table-row>
            <xsl:if test="@pid = ancestor::team/captain/@pid">
                <xsl:attribute name="background-color">#ffffcc</xsl:attribute>
                <xsl:attribute name="font-weight">bold</xsl:attribute>
            </xsl:if>
            
            <fo:table-cell border="0.02cm solid black" padding="0.1cm">
                <fo:block><xsl:value-of select="jersey_number"/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="0.02cm solid black" padding="0.1cm">
                <fo:block><xsl:value-of select="first_name"/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="0.02cm solid black" padding="0.1cm">
                <fo:block><xsl:value-of select="last_name"/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="0.02cm solid black" padding="0.1cm">
                <fo:block><xsl:value-of select="date_of_birth"/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="0.02cm solid black" padding="0.1cm">
                <fo:block><xsl:value-of select="nationality"/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="0.02cm solid black" padding="0.1cm">
                <fo:block><xsl:value-of select="position"/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="0.02cm solid black" padding="0.1cm">
                <fo:block><xsl:value-of select="foot"/></fo:block>
            </fo:table-cell>
            <fo:table-cell border="0.02cm solid black" padding="0.1cm">
                <fo:block><xsl:value-of select="matches_count"/></fo:block>
            </fo:table-cell>
        </fo:table-row>
    </xsl:template>
    
    <xsl:template match="address">
        <fo:block font-size="12px" color="#6b7280" space-before="0.5cm" line-height="1.5">
            <fo:block font-weight="bold">Adresa:</fo:block>
            <fo:block>Ulice: <xsl:value-of select="street"/></fo:block>
            <xsl:if test="house_number">
                <fo:block>ČP: <xsl:value-of select="house_number"/></fo:block>
            </xsl:if>
            <fo:block>PSČ: <xsl:value-of select="postal_code"/></fo:block>
        </fo:block>
    </xsl:template>
    
    <xsl:template match="logo">
        <fo:external-graphic src="url('{.}')" content-width="5cm"/>
    </xsl:template>
</xsl:stylesheet>