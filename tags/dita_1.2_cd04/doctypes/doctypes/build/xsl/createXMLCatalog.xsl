<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
      xmlns:xs="http://www.w3.org/2001/XMLSchema"
      xmlns:cat="urn:oasis:names:tc:entity:xmlns:xml:catalog"
      exclude-result-prefixes="xs cat"
      version="2.0">
  
  <xsl:output indent="yes"/>
  
  <xsl:template match="/">
    <xsl:copy>
      <xsl:apply-templates select="*|comment()"/>
      </xsl:copy>
  </xsl:template>
  
  <xsl:template match="cat:catalog">
    <xsl:copy>
      <xsl:apply-templates select="cat:group|*|comment()"/>
      </xsl:copy>
  </xsl:template>
  
   <xsl:template match="cat:group">
       
          <xsl:apply-templates>
            <xsl:with-param name="base" select="@xml:base"/>
          </xsl:apply-templates>
        
   </xsl:template>
  
  <xsl:template match="comment()">
    <xsl:text disable-output-escaping="yes">&lt;!--</xsl:text>
    <xsl:value-of select="."/>
    <xsl:text disable-output-escaping="yes">-->
    </xsl:text>
  </xsl:template>
  
  <xsl:template match="cat:system">
    <xsl:param name="base" />
    <xsl:copy>
           <xsl:copy-of select="@*"/>
           <xsl:attribute name="xml:base">
             <xsl:value-of select="$base"/>
           </xsl:attribute>
          <xsl:apply-templates/>
        </xsl:copy>
  </xsl:template>
  
  <xsl:template match="cat:uri">
    <xsl:param name="base" />
    <xsl:copy>
           <xsl:copy-of select="@*"/>
           <xsl:attribute name="xml:base">
             <xsl:value-of select="$base"/>
           </xsl:attribute>
          <xsl:apply-templates/>
        </xsl:copy>
  </xsl:template>
  
   <xsl:template match="cat:public">
    <xsl:param name="base" />
    <xsl:copy>
           <xsl:copy-of select="@*"/>
           <xsl:attribute name="xml:base">
             <xsl:value-of select="$base"/>
           </xsl:attribute>
          <xsl:apply-templates/>
        </xsl:copy>
  </xsl:template>

</xsl:stylesheet>
