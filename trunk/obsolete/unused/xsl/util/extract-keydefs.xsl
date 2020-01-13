<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs"
  version="2.0">
  
  <xsl:param name="scope" select="'peer'" as="xs:string"/>
  <xsl:param name="urlPrefix" select="'../'" as="xs:string"/>
  
  <xsl:output
    doctype-public="-//OASIS//DTD DITA 1.2 Map//EN"
    doctype-system="map.dtd"
    indent="yes"
  />
  <xsl:template match="/">
    <map>
      <xsl:apply-templates select="//*[contains(@class, ' map/topicref ')][@keys != '']"/>
    </map>
  </xsl:template>
  
  <xsl:template match="*[contains(@class, ' map/topicref ')][@keys != '']">
    <keydef>
      <xsl:sequence select="@keys"/>
      <xsl:attribute name="href" select="concat($urlPrefix, @href)"/>
      <xsl:attribute name="scope" select="$scope"/>
      <!-- NOTE: using @navtitle because 1.5 Toolkit appears to want @navtitle -->
      <xsl:sequence select="@navtitle"/>
      <xsl:if test="not(@navtitle)">
        <xsl:attribute name="navtitle" select="string(@keys)"/>
      </xsl:if>
    </keydef>
  </xsl:template>
  
</xsl:stylesheet>
