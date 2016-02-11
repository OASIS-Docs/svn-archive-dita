<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:xs="http://www.w3.org/2001/XMLSchema" exclude-result-prefixes="xs" version="2.0">
    <!-- this identity transform allows certain private/unnecessary data to be stripped.
        As delivered in the sidsc2regdata DITAOT plugin, this transform is always called
        Author: seth park
        Copyright OASIS 2010
    -->
    <xsl:output doctype-public="-//OASIS//DTD SIDSC Component//EN"
        doctype-system="sidsc-component.dtd" method="xml" indent="yes"/>
    <xsl:template name="copy" match="@* | node()">
        <xsl:copy copy-namespaces="no">
            <xsl:apply-templates
                select="@*[not(name(.)='class')][not(name(.)='xtrf')][not(name(.)='xtrc')][not(name(.)='ditaarch:DITAArchVersion')][not(name(.)='xmlns:ditaarch')][not(name(.)='domains')][not(name(.)='xml:space')] | node()"
            />
        </xsl:copy>
    </xsl:template>
</xsl:stylesheet>
