<!-- To build the OASIS-numbered TOC for the XHTML output:                                    -->
<!-- 1. Generate an Eclipse help TOC from the master DITA map.                 -->
<!-- 2. Run the following command to generate output:                          -->
<!--    java -jar <saxon.jar> -o:<output TOC> -s:<input TOC> -xsl:gentoc.xsl   -->
<!--    where <saxon.jar> is the path to the Saxon jar file, and <output TOC>  -->
<!--    is path to the output file.                                            -->
<!--    For example:                                                           -->
<!--        java -jar c:\DITA-OT1.5.1-M4\lib\saxon\saxon9.jar -o:DITA1.2-spec. -->
<!--        html -s:DITA1.2-complete.xml -xsl:gentoc.xsl                       -->

<?xml version="1.0"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:variable name="newline"><xsl:text>
</xsl:text></xsl:variable>
  <xsl:output method="xhtml" encoding="utf-8" indent="no"/>

  <xsl:template match="/">
    <html>
      <body>
        <xsl:value-of select="$newline"/>
        <p class="heading1">Table of Contents</p>
        <xsl:apply-templates/>
        <xsl:value-of select="$newline"/>
      </body>
    </html>
  </xsl:template>

  <xsl:template match="topic">
    <xsl:param name="indent"/>
    <xsl:param name="ancestorcount"/>
    <xsl:variable name="appendix-prefix">
      <xsl:if test="contains(@href,'r-acknowledgments.htm') or contains(@href,'non-normative-information.htm')">Appendix </xsl:if>
    </xsl:variable>
    <xsl:variable name="thiscount" select="count(preceding-sibling::topic|self::*)"/>
    <xsl:variable name="thisNum">
      <!--<xsl:if test="not(contains(parent::*/@href,'appendices.htm'))">-->
        <xsl:value-of select="$ancestorcount"/>
      <!--</xsl:if>-->
      <xsl:choose>
        <xsl:when test="contains(@href,'r-acknowledgments.htm')">
          <xsl:text>A</xsl:text>
        </xsl:when>
        <xsl:when test="contains(@href,'non-normative-information.htm')">
          <xsl:text>B</xsl:text>
        </xsl:when>
        <xsl:when test="ancestor::topic">
          <xsl:number value="$thiscount" format="1"/>
        </xsl:when>
        <xsl:otherwise>
          <xsl:number value="$thiscount"/>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
    <xsl:value-of select="$newline"/>
    <p id="copy" name="copy" class="titlepageinfodescription">
      <xsl:value-of select="$indent"/>
      <xsl:value-of select="$appendix-prefix"/>
      <xsl:value-of select="$thisNum"/>
      <xsl:text> </xsl:text>
      <a href="{@href}">
        <xsl:if test="contains(@href,'#')">
          <xsl:attribute name="id"><xsl:value-of select="substring-after(@href,'#')"/></xsl:attribute>
        </xsl:if>
        <xsl:value-of select="@label"/>
      </a>
      <xsl:apply-templates>
        <xsl:with-param name="indent">
          <xsl:value-of select="$indent"/>
          <xsl:text>&#xA0;&#xA0;&#xA0;</xsl:text>
        </xsl:with-param>
        <xsl:with-param name="ancestorcount">
          <xsl:value-of select="$thisNum"/>
          <xsl:text>.</xsl:text>
        </xsl:with-param>
      </xsl:apply-templates>
    </p>
  </xsl:template>

  <xsl:template match="text()"/>

</xsl:stylesheet>
