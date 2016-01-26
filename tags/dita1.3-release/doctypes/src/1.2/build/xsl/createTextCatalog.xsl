<?xml version="1.0" encoding="ASCII"?>
<xsl:stylesheet 
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
  xmlns:c="urn:oasis:names:tc:entity:xmlns:xml:catalog"
  exclude-result-prefixes="c"
  version="1.0" >
  
  <xsl:output method="text" encoding="ISO-8859-1"/>
  <xsl:variable name="newline">
<xsl:text>&#xA;</xsl:text>
  </xsl:variable>
  
  <xsl:template match="/">
    
    <xsl:apply-templates select="comment()"/>
    <xsl:apply-templates  select="c:catalog"/>
    
  </xsl:template>

  <xsl:template match="c:public|c:system" >
    
    <xsl:choose>
      <xsl:when test="local-name()='public'">
<xsl:text>PUBLIC </xsl:text>
      </xsl:when>
      <xsl:when test="local-name()='system'">
        <xsl:choose>
          <xsl:when test="starts-with(@systemId, 'urn:') or contains(@systemId,'.xsd') or contains(@systemId,'.ent')">
<xsl:text>URI </xsl:text>
          </xsl:when>
          <xsl:otherwise>
<xsl:text>SYSTEM </xsl:text>
          </xsl:otherwise>
        </xsl:choose>
      </xsl:when>
    </xsl:choose>
<xsl:text>"</xsl:text><xsl:value-of select="@publicId|@systemId"/><xsl:text>" "</xsl:text><xsl:value-of select="normalize-space(@uri)"/><xsl:text>"</xsl:text><xsl:value-of select="$newline"/>
    <xsl:if test="contains(@systemId,'1.2') or contains(@publicId,'1.2') ">
<xsl:value-of select="$newline"/>              
    </xsl:if>
  </xsl:template>
  
  <xsl:template match="c:catalog">
    
<xsl:apply-templates select="*|comment()"/>
    
  </xsl:template>
  
  <xsl:template match="c:group" >
    <xsl:choose>
      <xsl:when test="preceding-sibling::*[1]">
<xsl:value-of select="$newline"/><xsl:text>BASE "../../</xsl:text><xsl:value-of select="@xml:base"/><xsl:text>" </xsl:text><xsl:value-of select="$newline"/>        
      </xsl:when>
      <xsl:otherwise>
<xsl:text>BASE "</xsl:text><xsl:value-of select="@xml:base"/><xsl:text>" </xsl:text><xsl:value-of select="$newline"/>        
      </xsl:otherwise>
    </xsl:choose>
    <xsl:apply-templates select="*" />
  </xsl:template>
  
  <xsl:template match="comment()">
    
    <xsl:if test="not(contains(normalize-space(.), 'publicId'))">
<xsl:text>-- </xsl:text><xsl:value-of select="."/><xsl:text> --</xsl:text><xsl:value-of select="$newline"/>
    </xsl:if>
    
  </xsl:template>
  
   
</xsl:stylesheet>
