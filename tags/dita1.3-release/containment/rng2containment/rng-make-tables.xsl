<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:xd="http://www.oxygenxml.com/ns/doc/xsl"
  xmlns:rng="http://relaxng.org/ns/structure/1.0" 
  xmlns:rnga="http://relaxng.org/ns/compatibility/annotations/1.0" 
  xmlns:relpath="http://dita2indesign/functions/relpath" 
  xmlns:str="http://local/stringfunctions" 
  xmlns:ditaarch="http://dita.oasis-open.org/architecture/2005/"
  xmlns:rngfunc="http://dita.oasis-open.org/dita/rngfunctions" 
  exclude-result-prefixes="xs xd rng rnga relpath str ditaarch rngfunc" 
  version="2.0">


  <!-- Use "English" or "regex" -->
  <xsl:param name="model-syntax">regex</xsl:param>

  <!-- Tokens to use within models -->
  <xsl:variable name="token-zero-to-many">
    <xsl:choose>
      <xsl:when test="$model-syntax='regex'">*</xsl:when>
      <xsl:when test="$model-syntax='English'"> (zero to many)</xsl:when>
    </xsl:choose>
  </xsl:variable>
  <xsl:variable name="token-one-to-many">
    <xsl:choose>
      <xsl:when test="$model-syntax='regex'">+</xsl:when>
      <xsl:when test="$model-syntax='English'"> (one to many)</xsl:when>
    </xsl:choose>
  </xsl:variable>
  <xsl:variable name="token-optional">
    <xsl:choose>
      <xsl:when test="$model-syntax='regex'">?</xsl:when>
      <xsl:when test="$model-syntax='English'"> (optional) </xsl:when>
    </xsl:choose>
  </xsl:variable>
  <xsl:variable name="token-or">
    <xsl:choose>
      <xsl:when test="$model-syntax='regex'"> | </xsl:when>
      <xsl:when test="$model-syntax='English'"> or </xsl:when>
    </xsl:choose>
  </xsl:variable>
  <xsl:variable name="token-followed-by">
    <xsl:choose>
      <xsl:when test="$model-syntax='regex'">, </xsl:when>
      <xsl:when test="$model-syntax='English'"> then </xsl:when>
    </xsl:choose>
  </xsl:variable>
  
  <xsl:template match="/" mode="make-tables">
    <xsl:apply-templates mode="#current"/>
  </xsl:template>
  <xsl:template match="/" mode="make-xml-rendition">
    <xsl:variable name="shortname">
      <xsl:value-of select="/rng:grammar/ditaarch:moduleDesc[1]/ditaarch:moduleMetadata/ditaarch:moduleShortName"/>
    </xsl:variable>
    <xsl:attribute name="module">
      <xsl:choose>
        <xsl:when test="$shortname='basemap'">Base map</xsl:when>
        <xsl:when test="$shortname='bookmap'">Bookmap</xsl:when>
        <xsl:when test="$shortname='classifyMap'">Classify map</xsl:when>
        <xsl:when test="$shortname='concept'">Concept</xsl:when>
        <xsl:when test="$shortname='ditabase'">Ditabase</xsl:when>
        <xsl:when test="$shortname='General Task'">General task</xsl:when>
        <xsl:when test="$shortname='Glossary Entry'">Glossary entry</xsl:when>
        <xsl:when test="$shortname='glossgroup'">Glossary group</xsl:when>
        <xsl:when test="$shortname='Machinery Task'">Machinery task</xsl:when>
        <xsl:when test="$shortname='map'">Map (technical content)</xsl:when>
        <xsl:when test="$shortname='reference'">Reference</xsl:when>
        <xsl:when test="$shortname='subjectScheme'">Subject scheme</xsl:when>
        <xsl:when test="$shortname='task'">Task</xsl:when>
        <xsl:when test="$shortname='topic'">Topic (technical content)</xsl:when>
        <xsl:when test="$shortname='troubleshooting'">Troubleshooting</xsl:when>

        <!-- need learningassessment-learning1 or -learning2? -->
        <xsl:when test="$shortname='learningAssessment'">Learning assessment</xsl:when>
        <xsl:when test="$shortname='learningBookmap'">Learning bookmap</xsl:when>
        <xsl:when test="$shortname='learningContent'">Learning content</xsl:when>
        <xsl:when test="$shortname='learningGroupMap'">Learning group map</xsl:when>
        <xsl:when test="$shortname='learningMap'">Learning map</xsl:when>
        <xsl:when test="$shortname='learningObjectMap'">Learning object map</xsl:when>
        <xsl:when test="$shortname='Learning overview'">Learning overview</xsl:when>
        <xsl:when test="$shortname='learningPlan'">Learning plan</xsl:when>
        <xsl:when test="$shortname='learningSummary'">Learning summary</xsl:when>
        <!-- Should have them all listed, but just in case... -->
        <xsl:otherwise><xsl:value-of select="$shortname"/></xsl:otherwise>
      </xsl:choose>
    </xsl:attribute>
    <xsl:attribute name="id">
      <xsl:choose>
        <xsl:when test="$shortname='Base topic'">basetopic</xsl:when>
        <xsl:when test="$shortname='classifyMap'">classifymap</xsl:when>
        <xsl:when test="$shortname='General Task'">generaltask</xsl:when>
        <xsl:when test="$shortname='Glossary Entry'">glossentry</xsl:when>
        <xsl:when test="$shortname='Machinery Task'">machinerytask</xsl:when>
        <xsl:when test="$shortname='subjectScheme'">subjectscheme</xsl:when>

        <xsl:when test="$shortname='learningAssessment'">learningassessment</xsl:when>
        <xsl:when test="$shortname='learningBookmap'">learningbookmap</xsl:when>
        <xsl:when test="$shortname='learningContent'">learningcontent</xsl:when>
        <xsl:when test="$shortname='learningGroupMap'">learninggroupmap</xsl:when>
        <xsl:when test="$shortname='learningMap'">learningmap</xsl:when>
        <xsl:when test="$shortname='learningObjectMap'">learningobjectmap</xsl:when>
        <xsl:when test="$shortname='Learning overview'">learningoverview</xsl:when>
        <xsl:when test="$shortname='learningPlan'">learningplan</xsl:when>
        <xsl:when test="$shortname='learningSummary'">learningsummary</xsl:when>
        <xsl:otherwise><xsl:value-of select="$shortname"/></xsl:otherwise>
      </xsl:choose>
    </xsl:attribute>
    <xsl:apply-templates mode="#current"/>
  </xsl:template>

  <xsl:template mode="make-tables" match="rng:grammar">
    <xsl:variable name="rootElements">
      <xsl:apply-templates select="rng:start" mode="make-tables"/>
    </xsl:variable>
    <xsl:apply-templates select="//rng:define/rng:element[@name]" mode="#current">
      <xsl:sort select="@name"/>
      <xsl:with-param name="rootElements" select="$rootElements"/>
    </xsl:apply-templates>
  </xsl:template>
  <xsl:template mode="make-xml-rendition" match="rng:grammar">
    <xsl:apply-templates select="//rng:define/rng:element[@name]" mode="#current">
      <xsl:sort select="@name"/>
    </xsl:apply-templates>
  </xsl:template>

  <xsl:template match="rng:element[@name]" mode="make-tables">
    <!-- For each unique element type, we generate a reference topic
         that contains just the contains and contained-by tables.
      -->
    
    <xsl:param name="rootElements"/>
    <xsl:variable name="tagname" as="xs:string" select="@name"/>

    <!--<xsl:message> + DEBUG working on element <xsl:value-of select="$tagname"/></xsl:message>-->
    <reference id="contentmodel-{$tagname}">
      <title>
        <xsl:sequence select="$tagname"/>
      </title>
      <refbody>
        <section id="contains">
          <title>Contains</title>
          <!--<note conref="#models/disclaimer"/>-->
          <simpletable relcolwidth="6* 21*" keycol="1" outputclass="models">
            <sthead>
              <stentry>Doctype</stentry>
              <stentry>Content model</stentry>
            </sthead>
            <strow>
              <!--<stentry><xsl:sequence select="$rootElements"/></stentry>-->
              <stentry><xsl:value-of select="/rng:grammar/ditaarch:moduleDesc[1]/ditaarch:moduleMetadata/ditaarch:moduleShortName"/></stentry>
              <stentry><xsl:apply-templates select="." mode="output-contains-as-dita"/></stentry>
            </strow>
          </simpletable>
        </section>
        <section id="containedby">
          <title>Contained by</title>
          <simpletable relcolwidth="6* 21*" keycol="1" outputclass="models">
            <sthead>
              <stentry>Doctype</stentry>
              <stentry>Content model</stentry>
            </sthead>
            <strow>
              <!--<stentry><xsl:apply-templates select="/rng:grammar/rng:start" mode="#current"/></stentry>-->
              <stentry><xsl:value-of select="/rng:grammar/ditaarch:moduleDesc[1]/ditaarch:moduleMetadata/ditaarch:moduleShortName"/></stentry>
              <stentry>
                <xsl:apply-templates select="." mode="output-contained-by-as-dita">
                  <xsl:with-param name="tagname" select="$tagname"/>
                </xsl:apply-templates>
              </stentry>
                <!--<xsl:choose>
                  <xsl:when test="not(/*/rng:define/rng:element[.//rng:element[@name = $tagname]])">
                    <xsl:text>No parent element</xsl:text>
                  </xsl:when>
                  <xsl:otherwise>
                    <xsl:for-each select="/*/rng:define/rng:element[.//rng:element[@name = $tagname]]">
                      <xsl:sort select="@name"/>
                      <xsl:if test="position() > 1">
                        <xsl:text>, </xsl:text>
                      </xsl:if>
                      <xref keyref="{@name}"><xsl:value-of select="@name"/></xref>
                    </xsl:for-each>
                  </xsl:otherwise>
                </xsl:choose>
              </stentry>-->
            </strow>
          </simpletable>
        </section>
      </refbody>
    </reference>

  </xsl:template>

  <xsl:template match="rng:element[@name]" mode="make-xml-rendition">
    <xsl:variable name="tagname" as="xs:string" select="@name"/>
    <!--<xsl:message> + DEBUG XML VERSION working on element <xsl:value-of select="$tagname"/></xsl:message>-->
    <element name="{$tagname}">
      <contains>
        <xsl:apply-templates select="." mode="output-contains-as-dita"/>
      </contains>
      <contained-by>
        <xsl:apply-templates select="." mode="output-contained-by-as-dita">
          <xsl:with-param name="tagname" select="$tagname"/>
        </xsl:apply-templates>
      </contained-by>
    </element>
  </xsl:template>

  <xsl:template match="*" mode="output-contains-as-dita">
    <xsl:variable name="this-element" as="element()">
      <rng:element>
        <xsl:copy-of select="@*"/>
        <xsl:copy-of select="*[not(name()='empty' or name()='sch:pattern') or name()='pattern']"/>
      </rng:element>
    </xsl:variable>
    <xsl:choose>
      <xsl:when test=".//rng:element/rng:anyName">Any defined element</xsl:when>
      <!--<xsl:when test="rng:empty and not(*[name()!='empty' and name()!='sch:pattern'])">EMPTY</xsl:when>-->
      <xsl:when test="not($this-element/*)">EMPTY</xsl:when>
      <xsl:otherwise><xsl:apply-templates select="$this-element" mode="generate-contains-entry"/></xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  <xsl:template match="*" mode="output-contained-by-as-dita">
    <xsl:param name="tagname" select="@name"/>
    <xsl:choose>
      <xsl:when test="not(/*/rng:define/rng:element[.//rng:element[@name = $tagname]])">
        <xsl:text>No parent element</xsl:text>
      </xsl:when>
      <xsl:otherwise>
        <xsl:for-each select="/*/rng:define/rng:element[.//rng:element[@name = $tagname]]">
          <xsl:sort select="@name"/>
          <xsl:if test="position() > 1">
            <xsl:text>, </xsl:text>
          </xsl:if>
          <xref keyref="{@name}"><xsl:value-of select="@name"/></xref>
        </xsl:for-each>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  
  <xsl:template mode="make-tables" match="rng:start">
    <xsl:apply-templates mode="get-element-type-name-for-pattern"/>
  </xsl:template>
  <xsl:template mode="make-tables" match="rng:moduleShortName">
    <xsl:value-of select="."/>
  </xsl:template>
  
  <xsl:template mode="generate-contains-entry" match="rng:element">
    <!--<xsl:message> + [DEBUG] generate-contains-entry: element="<xsl:value-of select="@name"/>"</xsl:message>-->
    <!--<xsl:apply-templates mode="construct-content-model"/>    -->
    <xsl:apply-templates select="*[1]" mode="construct-content-model-revised"/>
  </xsl:template>

  <xsl:template match="*" mode="construct-content-model-revised">
    <xsl:message>+++++++ UHOH: skipping element <xsl:value-of select="name()"/> when consturcting content model</xsl:message>
    <xsl:message>ANCESTRY: <xsl:for-each select="ancestor-or-self::*"><xsl:value-of select="name()"/> (<xsl:value-of select="@name"/>), </xsl:for-each></xsl:message>
  </xsl:template>

  <xsl:template match="rng:text" mode="output-element-name">
    <xsl:text>text data</xsl:text>
  </xsl:template>
  <xsl:template match="rng:element" mode="output-element-name">
    <xsl:variable name="tagname" select="@name" as="xs:string"/>
    <xref keyref="{$tagname}"><xsl:sequence select="$tagname"/></xref>
  </xsl:template>
  <xsl:template match="*" mode="output-element-name">
    <xsl:message>+++++++ UHOH: skipping element <xsl:value-of select="name()"/> when adding value to table</xsl:message>
    <xsl:message>ANCESTRY: <xsl:for-each select="ancestor-or-self::*"><xsl:value-of select="name()"/> (<xsl:value-of select="@name"/>), </xsl:for-each></xsl:message>
  </xsl:template>

  <xsl:template match="*" mode="add-connector-between-items">
    <xsl:if test="following-sibling::*[not(name()='empty')]">
      <xsl:choose>
        <!--<xsl:when test="parent::rng:choice"> or </xsl:when>
        <xsl:otherwise> then </xsl:otherwise>-->
        <xsl:when test="parent::rng:choice"><xsl:value-of select="$token-or"/></xsl:when>
        <xsl:otherwise><xsl:value-of select="$token-followed-by"/></xsl:otherwise>
      </xsl:choose>
    </xsl:if>
  </xsl:template>

  <!--<xsl:template match="rng:text" mode="construct-content-model-revised">
    <xsl:apply-templates select="." mode="output-element-name"/>
    <xsl:apply-templates select="." mode="add-connector-between-items"/>
    <xsl:apply-templates select="following-sibling::*[1]" mode="construct-content-model-revised"/>
  </xsl:template>-->
  <xsl:template match="rng:element|rng:text" mode="construct-content-model-revised">
    <xsl:apply-templates select="." mode="output-element-name"/>
    <xsl:apply-templates select="." mode="add-connector-between-items"/>
    <xsl:apply-templates select="following-sibling::*[1]" mode="construct-content-model-revised"/>
  </xsl:template>
  <xsl:template match="rng:choice" mode="construct-content-model-revised">
    <xsl:text>(</xsl:text>
    <xsl:choose>  <!-- Ensure root element of each foreign vocabulary appears -->
      <xsl:when test="parent::rng:zeroOrMore/parent::rng:element/@name='svg-container'">
        <xsl:text>svg:svg</xsl:text>
        <xsl:value-of select="$token-or"/>
      </xsl:when>
      <xsl:when test="parent::rng:zeroOrMore/parent::rng:element/@name='mathml'">
        <xsl:text>m:math</xsl:text>
        <xsl:value-of select="$token-or"/>
      </xsl:when>
    </xsl:choose>
    <xsl:apply-templates select="*[1]" mode="construct-content-model-revised"/>
    <xsl:text>)</xsl:text>
    <xsl:apply-templates select="." mode="add-connector-between-items"/>
    <xsl:apply-templates select="following-sibling::*[1]" mode="construct-content-model-revised"/>
  </xsl:template>

  <xsl:template match="rng:zeroOrMore" mode="construct-content-model-revised">
    <xsl:choose>
      <!-- glossentry has <zeroOrMore><empty/></zeroOrMore> -->
      <xsl:when test="*[not(name()='empty')]">
        <xsl:apply-templates mode="construct-content-model-revised"/>
        <!--<xsl:text> (zero to many)</xsl:text>-->
        <xsl:value-of select="$token-zero-to-many"/>
      </xsl:when>
      <xsl:otherwise>(<xsl:comment>No elements, empty zero-or-more group</xsl:comment>)</xsl:otherwise>
    </xsl:choose>
    <xsl:apply-templates select="." mode="add-connector-between-items"/>
    <xsl:apply-templates select="following-sibling::*[1]" mode="construct-content-model-revised"/>
  </xsl:template>
  <xsl:template match="rng:oneOrMore" mode="construct-content-model-revised">
    <xsl:param name="goto-next" select="'true'"/>
    <xsl:apply-templates mode="construct-content-model-revised"/>
    <!--<xsl:text> (one to many)</xsl:text>-->
    <xsl:value-of select="$token-one-to-many"/>
    <xsl:apply-templates select="." mode="add-connector-between-items"/>
    <xsl:apply-templates select="following-sibling::*[1]" mode="construct-content-model-revised"/>
  </xsl:template>
  <xsl:template match="rng:optional" mode="construct-content-model-revised">
    <xsl:apply-templates mode="construct-content-model-revised"/>
    <!--<xsl:text> (optional)</xsl:text>-->
    <xsl:value-of select="$token-optional"/>
    <xsl:apply-templates select="." mode="add-connector-between-items"/>
    <xsl:apply-templates select="following-sibling::*[1]" mode="construct-content-model-revised"/>
  </xsl:template>
  <xsl:template match="rng:group" mode="construct-content-model-revised">
    <xsl:text>(</xsl:text>
    <xsl:apply-templates mode="construct-content-model-revised"/>
    <xsl:text>)</xsl:text>
    <xsl:apply-templates select="." mode="add-connector-between-items"/>
    <xsl:apply-templates select="following-sibling::*[1]" mode="construct-content-model-revised"/>
  </xsl:template>

  
  <xsl:template mode="make-tables" match="text()"/>

  <!-- ============ 
    Mode construct-content-model
    
    Process references. For each <element>, generate an <xref keyref="$tagname">$tagname</tagname>.
    ===================== -->
  
  <xsl:template mode="construct-content-model" match="rng:element[@name]">
    <xsl:param name="sep" as="xs:string" tunnel="yes" select="' or '"/>
    <xsl:variable name="tagname" select="@name" as="xs:string"/>
<!--    <xsl:message> + [DEBUG] construct-content-model: tagname="<xsl:sequence select="$tagname"/>"</xsl:message>-->
    <xref keyref="{$tagname}"><xsl:sequence select="$tagname"/></xref>
    <xsl:sequence select="$sep"/>
  </xsl:template>
  
  <xsl:template mode="construct-content-model" match="text()"/>

  <xsl:template mode="construct-content-model" match="rng:define">
    <!-- Define (<group>) is a sequence -->
    <xsl:apply-templates mode="#current">
      <xsl:with-param name="sep" select="' then '"/>
    </xsl:apply-templates>
  </xsl:template>
  
  <xsl:template match="rng:ref[@name = 'any']" mode="construct-content-model resolve-refs">
    <xsl:text> any element</xsl:text>
  </xsl:template>

  <xsl:template match="rng:text" mode="construct-content-model">
    <xsl:param name="sep" as="xs:string" tunnel="yes" select="' or '"/>
    <xsl:text> text data</xsl:text>
    <xsl:sequence select="$sep"/><!-- Should always be " or " -->
  </xsl:template>

  <xsl:template mode="construct-content-model" match="rng:optional">
    <xsl:apply-templates mode="#current"/>
    <xsl:if test="count(* except (rng:ref, rng:text)) = 0">
      <!--<xsl:text> (optional)</xsl:text>-->
      <xsl:value-of select="$token-optional"/>
    </xsl:if>
  </xsl:template>

  <xsl:template mode="construct-content-model" match="rng:zeroOrMore">
    <xsl:apply-templates mode="#current"/>
    <!--<xsl:text> (any number)</xsl:text>-->
    <xsl:value-of select="$token-zero-to-many"/>
  </xsl:template>

  <xsl:template mode="construct-content-model" match="rng:choice">
    <xsl:if test="count(* except (rng:ref, rng:text)) = 0">
      <xsl:text>(</xsl:text>
    </xsl:if>
    <xsl:apply-templates mode="#current">
      <!--<xsl:with-param name="sep" select="' or '"/>-->
      <xsl:with-param name="sep" select="$token-or"/>
    </xsl:apply-templates>
    <xsl:if test="count(* except (rng:ref, rng:text)) = 0">
      <xsl:text>)</xsl:text>
    </xsl:if>
  </xsl:template>
  
  <xsl:template mode="construct-content-model" match="rng:oneOrMore">
    <xsl:apply-templates mode="#current"/>
    <!--<xsl:text> (one or more)</xsl:text>-->
    <xsl:value-of select="$token-one-to-many"/>
  </xsl:template>

</xsl:stylesheet>