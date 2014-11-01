<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:xd="http://www.oxygenxml.com/ns/doc/xsl"
  xmlns:rng="http://relaxng.org/ns/structure/1.0"
  xmlns:rnga="http://relaxng.org/ns/compatibility/annotations/1.0"
  xmlns:rng2ditadtd="http://dita.org/rng2ditadtd"
  xmlns:relpath="http://dita2indesign/functions/relpath"
  xmlns:str="http://local/stringfunctions"
  xmlns:ditaarch="http://dita.oasis-open.org/architecture/2005/"
  xmlns:rngfunc="http://dita.oasis-open.org/dita/rngfunctions"
  xmlns:local="http://local-functions"
  xmlns:dita="http://dita.oasis-open.org/architecture/2005/"
  exclude-result-prefixes="xs xd rng rnga relpath str ditaarch rngfunc local rng2ditadtd"
  version="2.0">
  
  <!-- Overrides to handle special cases in the DTD generation required for
       strict backward compatibility with DITA 1.2 DTDs.
    -->
      
  <xsl:template priority="10" 
    match="dita:domainsContribution[rngfunc:getModuleShortName(ancestor::rng:grammar) = 'strictTaskbody']" 
    mode="domainAttContributeEntityDecl">
    <xsl:param name="doDebug" as="xs:boolean" tunnel="yes" select="false()"/>
    <!-- OVERRIDE: Use "taskbody" for the entity name, not the module short name -->
    <xsl:variable name="domainPrefix" as="xs:string" select="'taskbody'"/>
    
    <xsl:variable name="suffix" as="xs:string"
      select="if (rngfunc:getModuleType(root(.)/*) = ('constraint')) 
      then '-constraints' 
      else '-att'"
    />
    
    <xsl:text>&#x0a;</xsl:text>
    <xsl:text>&lt;!ENTITY </xsl:text>
    <xsl:sequence select="concat($domainPrefix, $suffix)"/>
    <xsl:text>&#x0a;</xsl:text>
    <xsl:text>  "</xsl:text><xsl:value-of select="."/><xsl:text>"&#x0a;</xsl:text>
    <xsl:text>&gt;&#x0a;</xsl:text>    
  </xsl:template>
  
  <xsl:template mode="generateDomainsContributionEntityReference" priority="10"
    match="rng:grammar[rngfunc:getModuleShortName(.) = 'strictTaskbody']">
    <xsl:value-of
      select="concat(str:indent(27), 
      '&amp;', 'taskbody', '-constraints', ';', '&#x0a;')"
    />                            
  </xsl:template>
  
  <!-- no-topic-nesting needs to be a special case. IBM tooling does not handle
       entity declarations with empty replacement text.
    -->
  <xsl:template match="rng:define[@name = 'no-topic-nesting.element'][rng:element]" mode="element-decls" priority="100">
    <xsl:param name="doDebug" as="xs:boolean" tunnel="yes" select="false()"/>
    
    <xsl:message> + [DEBUG] no-topic-nesting rng:define: <xsl:value-of select="name(.), @name"/></xsl:message>
    
    <xsl:if test="$doDebug">
      <xsl:message> + [DEBUG] mode: element-decls: element-defining define, name="<xsl:value-of select="@name"/>"</xsl:message>
    </xsl:if> 
    <xsl:call-template name="no-topic-nesting-elementdecl"/>    
  </xsl:template>
  
  <xsl:template name="no-topic-nesting-elementdecl"
    match="rng:element[@name = 'no-topic-nesting']" priority="100" mode="element-decls">
    <xsl:param name="doDebug" as="xs:boolean" tunnel="yes" select="false()"/>

    <xsl:message> + [DEBUG] no-topic-nesting-elementdecl: <xsl:value-of select="name(.), @name"/></xsl:message>

    <xsl:text>
&lt;!--                    LONG NAME: No Topic nesting                -->
&lt;!ELEMENT no-topic-nesting EMPTY >

    </xsl:text>
    
  </xsl:template>

  
</xsl:stylesheet>