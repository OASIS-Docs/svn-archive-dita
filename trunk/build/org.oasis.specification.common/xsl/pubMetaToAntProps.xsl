<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs" version="2.0">

  <xsl:output method="xml" indent="yes"/>

  <xsl:variable name="version"
      select="
        /*[contains(@class, ' bookmap/bookmap ')]
        /*[contains(@class, ' bookmap/bookmeta')]
        /*[contains(@class, ' topic/prodinfo ')]
        /*[contains(@class, ' topic/vrmlist ')]
        /*[contains(@class, ' topic/vrm ')]/@version"/>
    <xsl:variable name="scope"
      select="
        /*[contains(@class, ' bookmap/bookmap ')]
        /*[contains(@class, ' bookmap/booktitle')]
        /*[contains(@class, ' bookmap/booktitlealt ')][matches(@outputclass, 'specificationScope')]"/>
    <xsl:variable name="prefix"
      select="
      /*[contains(@class, ' bookmap/bookmap ')]
      /*[contains(@class, ' bookmap/booktitle')]
      /*[contains(@class, ' bookmap/booktitlealt ')][matches(@outputclass, 'specificationPrefix')]"/>

  <xsl:template match="/">
    <args>
      <oasis>
        <!-- Will be available as ant property args.oasis.bookmeta.version -->
        <bookmeta>
          <version>
            <xsl:value-of select="$version"/>
          </version>
        <!-- Will be available as ant property args.oasis.bookmeta.scope -->
          <level>
            <xsl:call-template name="createSpecLevel"/>
          </level>

          <!-- Will be available as ant property args.oasis.bookmeta.scope -->
          <prefix>
            <xsl:value-of select="$prefix"/>
          </prefix>
          <!-- Will be available as ant property args.oasis.bookmeta.scope -->
          <scope>
            <xsl:value-of select="$scope"/></scope>
        <outputfilebasename>
            <xsl:text>dita-v</xsl:text>
            <xsl:value-of select="$version"/>
            <xsl:text>-</xsl:text>
            <xsl:call-template name="createSpecLevel"/>
            <xsl:if test="$scope != ''">
              <xsl:text>-</xsl:text>
              <xsl:value-of select="$scope"/>
            </xsl:if>
          </outputfilebasename>
        </bookmeta>
      </oasis>
    </args>
  </xsl:template>
<xsl:template name="createSpecLevel">
    <xsl:variable name="rawLevel"
      select="
      /*[contains(@class, ' bookmap/bookmap ')]
      /*[contains(@class, ' bookmap/booktitle')]
      /*[contains(@class, ' bookmap/booktitlealt ')][matches(@outputclass, 'specificationLevel')]"/>
    <xsl:choose>
      <xsl:when test="($rawLevel castable as xs:double) and number($rawLevel) > 0">
        <xsl:value-of select="$prefix"/>
        <xsl:number value="number($rawLevel)" format="01"/>
      </xsl:when>
      <xsl:when test="($rawLevel castable as xs:double) and number($rawLevel) = 0">
        <xsl:value-of select="$prefix"/>
      </xsl:when>
      <xsl:otherwise>ERROR: specificationLevel must be a number</xsl:otherwise>
    </xsl:choose>
  </xsl:template>

</xsl:stylesheet>
