<?xml version="1.0"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:import href="xsl/dita2xhtml.xsl"/>

  <xsl:variable name="topic-id-anchor" select="/*/@id|/dita/*[1]/@id"/>

  <xsl:template name="processFTR">
    <!-- Add user's running footing XHTML code snippet if requested to -->
    <xsl:if test="string-length($FTRFILE)>0">
      <xsl:apply-templates select="document($FTRFILE,/)" mode="fix-ftr"/>
    </xsl:if>
    <xsl:text>
</xsl:text>
  </xsl:template>

  <xsl:template match="*|text()|@*" mode="fix-ftr">
    <xsl:copy>
      <xsl:apply-templates select="@*|text()|*" mode="fix-ftr"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="a/@href[normalize-space(../text())='main page']" mode="fix-ftr">
    <xsl:attribute name="href">
      <xsl:value-of select="."/>
      <xsl:text>#</xsl:text>
      <xsl:value-of select="$topic-id-anchor"/>
    </xsl:attribute>
  </xsl:template>
  
<!--  <xsl:template match="*[contains(@class, ' topic/link ')]/*[contains(@class,
    ' topic/desc ')]" name="topic.link_desc"/>-->
  

</xsl:stylesheet>
