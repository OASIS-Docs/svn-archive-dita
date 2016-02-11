<?xml version="1.0" encoding="UTF-8"?>
<!-- this transform merges the sidsc-design and all sidsc-components into one regdata root.
    As delivered in the sidsc2regdata DITAOT plugin.
    Author: seth park
    Copyright OASIS 2009
--><xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="xml" version="1.0" encoding="utf-8" indent="no" />
    <xsl:template match="/">
        <xsl:element name="sidscregdata">
            <xsl:attribute name="ip-name">
                <xsl:value-of select="/*/sidsc-design/@ip-name"/>
            </xsl:attribute>
            <xsl:copy-of select="*"/>
            <xsl:for-each select="*[contains(@class, ' map/topicref ') and contains(@type, 'sidsc-component')]">
                <xsl:copy-of select="document(@href,/)/*"/>
            </xsl:for-each>
        </xsl:element>
    </xsl:template>
</xsl:stylesheet>