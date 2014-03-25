<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:xd="http://www.oxygenxml.com/ns/doc/xsl"
  xmlns:rng="http://relaxng.org/ns/structure/1.0"
  xmlns:rnga="http://relaxng.org/ns/compatibility/annotations/1.0"
  xmlns:rng2ditadtd="http://dita.org/rng2ditadtd"
  xmlns:relpath="http://dita2indesign/functions/relpath"
  xmlns:a="http://relaxng.org/ns/compatibility/annotations/1.0"
  xmlns:str="http://local/stringfunctions"
  xmlns:ditaarch="http://dita.oasis-open.org/architecture/2005/"
  xmlns:dita="http://dita.oasis-open.org/architecture/2005/"
  xmlns:rngfunc="http://dita.oasis-open.org/dita/rngfunctions"
  xmlns:local="http://local-functions"
  exclude-result-prefixes="xs xd rng rnga relpath a str ditaarch dita rngfunc local rng2ditadtd"
  version="2.0">
  <!-- =======================
       Mode referencedModules
       ======================= -->
  
  <xsl:template match="rng:grammar" mode="getReferencedModules">
    <xsl:param name="doDebug" as="xs:boolean" tunnel="yes" select="false()"/>
    <xsl:apply-templates select="rng:include | rng:div" mode="#current" >
      <xsl:with-param name="doDebug" as="xs:boolean" tunnel="yes" select="false()"/>
    </xsl:apply-templates>
  </xsl:template>

  <xsl:template match="rng:include" mode="getReferencedModules">
    <xsl:param name="doDebug" as="xs:boolean" tunnel="yes" select="false()"/>
    <xsl:param name="origModule" as="document-node()" tunnel="yes" select="root(.)"/>
    <xsl:param name="modulesToProcess" as="document-node()*" tunnel="yes"/>

    <xsl:if test="$doDebug">
      <xsl:message> + [DEBUG] getReferencedModules: origModule="<xsl:value-of select="document-uri($origModule)"/>"</xsl:message>
      <xsl:message> + [DEBUG] getReferencedModules: href="<xsl:value-of select="@href"/>"</xsl:message>
    </xsl:if>

    <xsl:variable name="rngModule" as="document-node()?" select="document(@href, $origModule)" />
    <xsl:choose>
      <xsl:when test="$rngModule">
        <xsl:variable name="gatheredModule" 
          select="$modulesToProcess[string(/*/@origURI) = string(document-uri($rngModule))]" as="document-node()?"
        />
        <xsl:choose>
          <xsl:when test="$gatheredModule">
            <xsl:if test="$doDebug">
              <xsl:message> + [DEBUG] getReferencedModules: Found referenced module <xsl:value-of select="$gatheredModule/*/@origURI"/></xsl:message>
            </xsl:if>
            <xsl:sequence select="$gatheredModule"/>
            <xsl:apply-templates select="$gatheredModule/*" mode="#current">
              <xsl:with-param name="origModule" select="$rngModule" as="document-node()" tunnel="yes"/>
            </xsl:apply-templates>
          </xsl:when>
          <xsl:otherwise>
            <xsl:variable name="moduleUri" select="string(document-uri($rngModule))" as="xs:string"/>
            <xsl:choose>
              <xsl:when test="ends-with($moduleUri, 'Mod.rng')">
                <xsl:message> - [ERROR] getReferencedModules: Failed to find gathered module for referenced module "<xsl:value-of select="$moduleUri"/>"</xsl:message>
              </xsl:when>
              <xsl:otherwise>
                <!-- Not a DITA module, ignore it -->
              </xsl:otherwise>
            </xsl:choose>
          </xsl:otherwise>
        </xsl:choose>
      </xsl:when>
      <xsl:otherwise>
        <xsl:message> - [WARN] getReferencedModules: Failed to resolve reference to module for href "<xsl:value-of select="@href"/> relative to URI "<xsl:value-of select="document-uri($origModule)"/>".</xsl:message>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
</xsl:stylesheet>