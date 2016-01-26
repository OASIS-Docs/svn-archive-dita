<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="2.0"
  xmlns:fo="http://www.w3.org/1999/XSL/Format">
  <!-- XML Domain elements to FO -->

  <xsl:attribute-set name="xmlmention">
    <xsl:attribute name="font-size">
      <xsl:choose>
        <xsl:when test="ancestor::*[contains(@class, ' topic/title ') or contains(@class, ' topic/dt ')]"
          >inherit</xsl:when>
        <xsl:otherwise>95%</xsl:otherwise>
      </xsl:choose>
    </xsl:attribute>
    <xsl:attribute name="font-family">
      <xsl:choose>
        <xsl:when test="ancestor::*[contains(@class, ' topic/title ') or contains(@class, ' topic/dt ')]"
          >inherit</xsl:when>
        <xsl:otherwise>Monospaced</xsl:otherwise>
      </xsl:choose>
    </xsl:attribute>
  </xsl:attribute-set>

  <xsl:template match="*[contains(@class, ' xml-d/xmlelement ')]" priority="10">
    <fo:inline xsl:use-attribute-sets="xmlmention">
      <xsl:call-template name="outputElementWithPrefixAndSuffix">
        <xsl:with-param name="prefix">&lt;</xsl:with-param>
        <xsl:with-param name="suffix">&gt;</xsl:with-param>
      </xsl:call-template>
    </fo:inline>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' xml-d/xmlatt ')]" priority="10">
    <fo:inline xsl:use-attribute-sets="xmlmention">
      <xsl:call-template name="outputElementWithPrefixAndSuffix">
        <xsl:with-param name="prefix">@</xsl:with-param>
        <xsl:with-param name="suffix"/>
      </xsl:call-template>
    </fo:inline>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' xml-d/textentity ')]" priority="10">
    <fo:inline xsl:use-attribute-sets="xmlmention">
      <xsl:call-template name="outputElementWithPrefixAndSuffix">
        <xsl:with-param name="prefix">&amp;</xsl:with-param>
        <xsl:with-param name="suffix">;</xsl:with-param>
      </xsl:call-template>
    </fo:inline>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' xml-d/parameterentity ')]" priority="10">
    <fo:inline xsl:use-attribute-sets="xmlmention">
      <xsl:call-template name="outputElementWithPrefixAndSuffix">
        <xsl:with-param name="prefix">%</xsl:with-param>
        <xsl:with-param name="suffix">;</xsl:with-param>
      </xsl:call-template>
    </fo:inline>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' xml-d/numcharref ')]" priority="10">
    <fo:inline xsl:use-attribute-sets="xmlmention">
      <xsl:call-template name="outputElementWithPrefixAndSuffix">
        <xsl:with-param name="prefix">&amp;#</xsl:with-param>
        <xsl:with-param name="suffix">;</xsl:with-param>
      </xsl:call-template>
    </fo:inline>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' xml-d/xmlnsname ')]" priority="10">
    <fo:inline xsl:use-attribute-sets="xmlmention">
      <xsl:apply-templates/>
    </fo:inline>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' xml-d/xmlpi ')]" priority="10">
    <fo:inline xsl:use-attribute-sets="xmlmention">
      <xsl:call-template name="outputElementWithPrefixAndSuffix">
        <xsl:with-param name="prefix">&lt;?</xsl:with-param>
        <xsl:with-param name="suffix">?&gt;</xsl:with-param>
      </xsl:call-template>
    </fo:inline>
  </xsl:template>


  <xsl:template match="*[contains(@class, ' markup-d/markupname ')]" priority="9">
    <fo:inline xsl:use-attribute-sets="xmlmention">
      <xsl:apply-templates/>
    </fo:inline>
  </xsl:template>

  <xsl:template name="outputElementWithPrefixAndSuffix">
    <xsl:param name="prefix" required="yes"/>
    <xsl:param name="suffix" required="yes"/>
    <xsl:for-each select="node() | text()">
      <xsl:choose>
        <!-- <suitesol:flagging-inside> is the element that populates the fo:inline
          color and background color for flagging. -->
        <xsl:when test="name(.) = 'suitesol:flagging-inside'">
          <xsl:apply-templates select="."/>
        </xsl:when>
        <!-- Flagging is active: Output prefix after alt-text. -->
        <xsl:when test="name(preceding-sibling::*[1]) = 'suitesol:flagging-inside' and self::text()">
          <xsl:apply-templates select="."/>
          <xsl:value-of select="$prefix"/>
        </xsl:when>
        <!-- Flagging is active: Output prefix before alt-text. -->
        <xsl:when
          test="
            position() = last() and
            name(preceding-sibling::*[position() = last()]) = 'suitesol:flagging-inside' and
            self::text()">
          <xsl:value-of select="$suffix"/>
          <xsl:apply-templates select="."/>
        </xsl:when>
        <!-- No flagging: . occupies both the first position and the last position.
          Output prefix, node, suffix. -->
        <xsl:when test="position() = 1 and position() = last()">
          <xsl:value-of select="$prefix"/>
          <xsl:apply-templates select="."/>
          <xsl:value-of select="$suffix"/>
        </xsl:when>
        <!-- No flagging: first position. Output prefix, then node -->
        <xsl:when test="position() = 1">
          <xsl:value-of select="$prefix"/>
          <xsl:apply-templates select="."/>
        </xsl:when>
        <!-- No flagging: last position. Output node, then suffix -->
        <xsl:when test="position() = last()">
          <xsl:apply-templates select="."/>
          <xsl:value-of select="$suffix"/>
        </xsl:when>
        <xsl:otherwise>
          <xsl:apply-templates select="."/>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:for-each>
  </xsl:template>

</xsl:stylesheet>
