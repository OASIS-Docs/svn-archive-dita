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
  exclude-result-prefixes="xs xd rng rnga relpath str rngfunc local rng2ditadtd"
  version="2.0">
  
  <!-- ===========================================================
       OASIS-specific overrides to the generic XSD generation 
       process.
       
       These overrides handle special cases that cannot be handled
       through generic algorithms.
       
       ============================================================ -->
  
  <!-- ==============================
       taskbody constraint overrides
       ============================== -->
  
  <xsl:template name="generate-taskbody-content"
    >
    <xsl:param name="doDebug" as="xs:boolean" tunnel="yes" select="false()"/>
    <!-- The taskbody content for XSD has to be factored out into groups to
         then allow for constraint.
      -->
    
    <xs:group name="taskbody.content">
      <xs:sequence>
        <xs:group ref="taskPreStep"/>
        <xs:group ref="taskStep"/>
        <xs:group ref="taskPostStep"/>
      </xs:sequence>
    </xs:group>
    
    <xs:group name="taskPreStep">
      <xs:sequence>
        <xs:choice minOccurs="0" maxOccurs="unbounded">
          <xs:group ref="context" minOccurs="0"/>
          <xs:group ref="prereq"  minOccurs="0"/>
          <xs:group ref="section" minOccurs="0"/>
        </xs:choice>
      </xs:sequence>
    </xs:group>
    
    <xs:group name="taskPostStep">
      <xs:sequence>
        <xs:group ref="result"  minOccurs="0"/>
        <xs:group ref="example"  minOccurs="0" maxOccurs="unbounded"/>
        <xs:group ref="postreq"  minOccurs="0" maxOccurs="unbounded"/>  
      </xs:sequence>
    </xs:group>
    
    <xs:group name="taskStep">
      <xs:sequence>
        <xs:choice minOccurs="0" maxOccurs="1">
          <xs:group ref="steps" />
          <xs:group ref="steps-unordered" />
          <xs:group ref="steps-informal" />
        </xs:choice>
      </xs:sequence>
    </xs:group>
    
  </xsl:template>
  
  <xsl:template name="generate-taskbody-constraint">    
    <xsl:param name="doDebug" as="xs:boolean" tunnel="yes" select="false()"/>
    
    <xsl:if test="$doDebug">
      <xsl:message> + [DEBUG] generate-taskbody-constraint: taskbody.content override</xsl:message>
    </xsl:if>
    
    <!-- These groups are the content of the xs:redefine generated from the corresponding
         rng:include element.
      -->
    
      <xs:group name="taskPreStep" xmlns:xs="http://www.w3.org/2001/XMLSchema">  
        <xs:sequence>
          <xs:choice> 
            <xs:sequence>
              <xs:group ref="prereq"  minOccurs="0"/>
              <xs:group ref="context"  minOccurs="0"/>
            </xs:sequence>
          </xs:choice>
        </xs:sequence>
      </xs:group>
      
      <xs:group name="taskPostStep" xmlns:xs="http://www.w3.org/2001/XMLSchema">
        <xs:sequence>
          <xs:sequence>
            <xs:group ref="result"  minOccurs="0"/>
            <xs:group ref="example"  minOccurs="0"/>
            <xs:group ref="postreq"  minOccurs="0"/>
          </xs:sequence>
        </xs:sequence>
      </xs:group>  
      
      <xs:group name="taskStep">
        <xs:sequence>
          <xs:choice minOccurs="0" maxOccurs="1">
            <xs:group ref="steps" />
            <xs:group ref="steps-unordered" />
          </xs:choice>
        </xs:sequence>
      </xs:group>
      
      <xs:group name="task-info-types">
        <xs:choice>
          <xs:group ref="task-info-types"/>
        </xs:choice>
      </xs:group>
    
  </xsl:template>
  
  <xsl:template mode="#all" match="rng:define[@name = 'bodyatt']" priority="10">
    <!-- Suppress. Not included in the 1.2 XSDs -->
    <xsl:message> + [DEBUG] generate-group-decl-from-define: override for bodyatt </xsl:message>
  </xsl:template>
  
  <xsl:template mode="#all" match="rng:ref[@name = 'bodyatt']" priority="10">
    <!-- Suppress. Not included in the 1.2 XSDs -->
    <xsl:message> + [DEBUG] generateXsdAttributeDecls: override for rng:ref, @name=bodyatt </xsl:message>
  </xsl:template>

  <xsl:template mode="generateXsdAttributeDecls" match="rng:*[@name = 'bodyatt']">
    <!-- Suppress. Not included in the 1.2 XSDs -->
    <xsl:message> + [DEBUG] generateXsdAttributeDecls: override for rng:*, @name=bodyatt </xsl:message>
  </xsl:template>
  
  <!-- ==================================
       Glossary and glossaryMod overrides
       ================================== -->
  
  <xsl:template match="rng:grammar[rngfunc:getModuleShortName(.) = 'glossary']" mode="xsdFile" priority="100">
    <xsl:param name="doDebug" as="xs:boolean" tunnel="yes" select="false()"/>
    <xsl:param name="xsdFilename" tunnel="yes" as="xs:string" />
    <xsl:param name="xsdDir" tunnel="yes" as="xs:string" />
    
    <!-- Generate an XSD shell for a map or topci type -->
    
    <xsl:message> + [INFO] === Generating XSD shell <xsl:value-of select="$xsdFilename" />...</xsl:message>
    
    <xsl:if test="$doDebug">
      <xsl:message> + [DEBUG] xsdFile: rng:grammar: Override for glossary shell.</xsl:message>
    </xsl:if>
    
    <!-- Generate the header comment -->
    <xsl:apply-templates 
      select="(ditaarch:moduleDesc/ditaarch:headerComment[@fileType='xsdShell'], ditaarch:moduleDesc/ditaarch:headerComment[1])[1]" 
      mode="header-comment"
      >
      <xsl:with-param name="doDebug" as="xs:boolean" tunnel="yes" select="$doDebug"/>
    </xsl:apply-templates>
    
    <!-- Generate the glossary redirection shell: -->

    <xs:schema xmlns:xs="http://www.w3.org/2001/XMLSchema" elementFormDefault="qualified"
      attributeFormDefault="unqualified" xmlns:ditaarch="http://dita.oasis-open.org/architecture/2005/">
      
      <xsl:text>&#x0a;</xsl:text>
      <xsl:comment> NOTE: The glossary.xsd file was misnamed in DITA 1.1. For DITA 1.2+, it simply
    redirects to the correctly-named glossentry.xsd file.</xsl:comment>
      <xsl:text>&#x0a;</xsl:text>
      
      <xs:include schemaLocation="urn:oasis:names:tc:dita:xsd:glossentry.xsd:{$ditaVersion}"/>  
      
    </xs:schema>

  </xsl:template>  
  
  <xsl:template mode="groupFile" match="rng:grammar[rngfunc:getModuleShortName(.) = 'glossary']">
    <xsl:param name="doDebug" as="xs:boolean" tunnel="yes" select="false()"/>

    <xsl:message> + [INFO] === <xsl:value-of select="rngfunc:getModuleShortName(.)"/>: Generating Grp.xsd file...</xsl:message>
    <xsl:apply-templates 
      select="(ditaarch:moduleDesc/ditaarch:headerComment[@fileType='xsdGrp'], ditaarch:moduleDesc/ditaarch:headerComment[1])[1]" 
      mode="header-comment"
      >
      <xsl:with-param name="doDebug" as="xs:boolean" tunnel="yes" select="$doDebug"/>
    </xsl:apply-templates>
    
    <xs:schema xmlns:xs="http://www.w3.org/2001/XMLSchema">
      
      <xsl:text>&#x0a;</xsl:text>
<xsl:comment> NOTE: The glossaryGrp.xsd file was misnamed in DITA 1.1. For DITA 1.2+, it simply
    redirects to the correctly-named glossentryGrp.xsd file.
    </xsl:comment>
      <xsl:text>&#x0a;</xsl:text>
      <xs:include schemaLocation="urn:oasis:names:tc:dita:xsd:glossentryGrp.xsd:{$ditaVersion}"/>  
      
    </xs:schema>
  </xsl:template>
  
  <xsl:template mode="moduleFile" match="rng:grammar[rngfunc:getModuleShortName(.) = 'glossary']">
    <xsl:param name="doDebug" as="xs:boolean" tunnel="yes" select="false()"/>
    
    <xsl:message> + [INFO] === <xsl:value-of select="rngfunc:getModuleShortName(.)"/>: Generating Mod.xsd file...</xsl:message>
    <xsl:apply-templates 
      select="(ditaarch:moduleDesc/ditaarch:headerComment[@fileType='xsdMod'], ditaarch:moduleDesc/ditaarch:headerComment[1])[1]" 
      mode="header-comment"
      >
      <xsl:with-param name="doDebug" as="xs:boolean" tunnel="yes" select="$doDebug"/>
    </xsl:apply-templates>
    
    <xs:schema xmlns:xs="http://www.w3.org/2001/XMLSchema">
      
      <xsl:text>&#x0a;</xsl:text>
      <xsl:comment> NOTE: The glossaryMod.xsd file was misnamed in DITA 1.1. For DITA 1.2+, it simply
    redirects to the correctly-named glossentryMod.xsd file.
    </xsl:comment>
      <xsl:text>&#x0a;</xsl:text>
      <xs:include schemaLocation="urn:oasis:names:tc:dita:xsd:glossentryMod.xsd:{$ditaVersion}"/>  
      
    </xs:schema>
  </xsl:template>
  
  
  
</xsl:stylesheet>