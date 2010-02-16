<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" exclude-result-prefixes="xs" version="2.0">
    <!-- this identity transform allows certain private/unnecessary data to be stripped.
        As delivered in the sidsc2regdata DITAOT plugin, this transform is always called
        Author: seth park
        Copyright OASIS 2010
    -->
    <xsl:variable name="design-name">
        <xsl:choose>
            <xsl:when test="//sidsc-design/@ip-name">
                <xsl:value-of select="concat(//sidsc-design/@ip-name,'.ditamap')"/>
            </xsl:when>
            <xsl:otherwise>
                <xsl:text>sidsc-design.ditamap</xsl:text>
            </xsl:otherwise>
        </xsl:choose>
    </xsl:variable>
    <xsl:template name="copy" match="@* | node()">
        <xsl:result-document doctype-public="-//OASIS//DTD SIDSC Design//EN"
            doctype-system="sidsc-design.dtd" method="xml" indent="yes" href="{$design-name}">
            <xsl:copy copy-namespaces="no">
                <xsl:copy-of
                    select="@*[not(name(.)='class')][not(name(.)='xtrf')][not(name(.)='xtrc')][not(name(.)='ditaarch:DITAArchVersion')][not(name(.)='xmlns:ditaarch')][not(name(.)='domains')][not(name(.)='xml:space')] | node()"
                />
            </xsl:copy>
        </xsl:result-document>
    </xsl:template>
</xsl:stylesheet>
