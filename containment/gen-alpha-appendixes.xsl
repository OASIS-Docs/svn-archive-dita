<?xml version="1.0"?>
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
  exclude-result-prefixes="xs xd rng rnga relpath str ditaarch rngfunc local rng2ditadtd"
  version="2.0">

  <xsl:param name="debug" select="false()"/>

  <xsl:param name="xml-input-directory" select="''"/>
  <xsl:param name="generate-in-directory" select="''"/>

  <!--<xsl:param name="appendix-directory" select="'contentmodels/'"/>-->
  <xsl:param name="appendix-prefix" select="'cm'"/>
  <xsl:param name="key-prefix" select="'cmod'"/>

  <xsl:param name="alpha" select="'a b c d e f g h i j k l m n o p q r s t u v w x y z'"/>

  <xsl:variable name="xmlDocs-base" as="document-node()">
    <xsl:document>
      <allmodels> 
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'basemap.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'basetopic.rng-models.xml'))"/>
      </allmodels>
    </xsl:document>
  </xsl:variable>
  <xsl:variable name="xmlDocs-tc" as="document-node()">
    <xsl:document>
      <allmodels> 
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'bookmap.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'classifyMap.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'concept.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'ditabase.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'generalTask.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'glossentry.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'glossgroup.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'machineryTask.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'map.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'reference.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'subjectScheme.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'task.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'topic.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'troubleshooting.rng-models.xml'))"/>
      </allmodels>
    </xsl:document>
  </xsl:variable>
  <xsl:variable name="xmlDocs-learning" as="document-node()">
    <xsl:document>
      <allmodels> 
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'learningAssessment.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'learningBookmap.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'learningContent.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'learningGroupMap.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'learningMap.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'learningObjectMap.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'learningOverview.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'learningPlan.rng-models.xml'))"/>
        <xsl:apply-templates mode="copy-original-docs" select="document(concat($xml-input-directory,'learningSummary.rng-models.xml'))"/>
      </allmodels>
    </xsl:document>
  </xsl:variable>


  <xsl:output 
    method="xml"
    indent="no"
    doctype-public="-//OASIS//DTD DITA Reference//EN"
    doctype-system="reference.dtd"
  />
  <xsl:output name="models"
    method="xml"
    indent="yes"
  />
  <xsl:output name="ditamap"
    method="xml"
    indent="yes"
    doctype-public="-//OASIS//DTD DITA Map//EN"
    doctype-system="map.dtd"
  />

  <xsl:template match="/" mode="copy-original-docs">
    <xsl:apply-templates mode="copy-original-docs"/>
  </xsl:template>
  <xsl:template match="*|text()|@*" mode="copy-original-docs">
    <xsl:copy>
      <xsl:apply-templates select="*|text()|@*" mode="copy-original-docs"/>
    </xsl:copy>
  </xsl:template>
  <xsl:template match="contains" mode="copy-original-docs">
    <xsl:copy>
      <xsl:if test="starts-with(.,'(text data or')">
        <xsl:attribute name="mixed">true</xsl:attribute>
      </xsl:if>
      <xsl:apply-templates select="*|text()|@*" mode="copy-original-docs"/>
    </xsl:copy>
  </xsl:template>
  <xsl:template match="element" mode="copy-original-docs">
    <xsl:copy>
      <xsl:copy-of select="parent::*/@module"/>
      <xsl:attribute name="pkg">
        <xsl:choose>
          <xsl:when test="parent::*/@id='basemap' or parent::*/@id='basetopic'">base</xsl:when>
          <xsl:when test="contains(parent::*/@id,'learning')">learning</xsl:when>
          <xsl:otherwise>TC</xsl:otherwise>
        </xsl:choose>
      </xsl:attribute>
      <xsl:apply-templates select="*|text()|@*" mode="copy-original-docs"/>
    </xsl:copy>
  </xsl:template>
  <xsl:template match="xref" mode="copy-original-docs">
    <xsl:copy>
      <xsl:apply-templates select="@*" mode="copy-original-docs"/>
      <xmlelement><xsl:apply-templates select="*|text()" mode="copy-original-docs"/></xmlelement>
    </xsl:copy>
  </xsl:template>


  <xsl:template match="/">

    <xsl:variable name="xmlDocs-tcpackage" as="document-node()">
      <xsl:document>
        <allmodels> 
          <xsl:copy-of select="$xmlDocs-base/allmodels/*"/>
          <xsl:copy-of select="$xmlDocs-tc/allmodels/*"/>
        </allmodels>
      </xsl:document>
    </xsl:variable>
    <xsl:variable name="xmlDocs-fullpackage" as="document-node()">
      <xsl:document>
        <allmodels> 
          <xsl:copy-of select="$xmlDocs-base/allmodels/*"/>
          <xsl:copy-of select="$xmlDocs-tc/allmodels/*"/>
          <xsl:copy-of select="$xmlDocs-learning/allmodels/*"/>
        </allmodels>
      </xsl:document>
    </xsl:variable>

    <xsl:message> ++++ Getting started... ++++ </xsl:message>
    <xsl:if test="$debug">
      <xsl:message> ++++ write out all-models-merged.xml... ++++ </xsl:message>
      <xsl:result-document href="{$xml-input-directory}debug/merged-base.xml" format="models">
        <xsl:copy-of select="$xmlDocs-base"/>
      </xsl:result-document>
      <xsl:result-document href="{$xml-input-directory}debug/merged-tc.xml" format="models">
        <xsl:copy-of select="$xmlDocs-tcpackage"/>
      </xsl:result-document>
      <xsl:result-document href="{$xml-input-directory}debug/merged-learning.xml" format="models">
        <xsl:copy-of select="$xmlDocs-fullpackage"/>
      </xsl:result-document>
    </xsl:if>
    <xsl:message> ++++ Now merge and mangle, drop duplicates... ++++ </xsl:message>

    <xsl:variable name="drop-dups-basepkg" as="element()">
      <allmodels>
        <xsl:apply-templates select="$xmlDocs-base" mode="drop-duplicates"/>
      </allmodels>
    </xsl:variable>
    <xsl:variable name="drop-dups-tcpkg" as="element()">
      <allmodels>
        <xsl:apply-templates select="$xmlDocs-tcpackage" mode="drop-duplicates"/>
      </allmodels>
    </xsl:variable>
    <xsl:variable name="drop-dups-fullpkg" as="element()">
      <allmodels>
        <xsl:apply-templates select="$xmlDocs-fullpackage" mode="drop-duplicates"/>
      </allmodels>
    </xsl:variable>
    <xsl:if test="$debug">
      <xsl:message> ++++ write out consolidate-base.xml ++++ </xsl:message>
      <xsl:result-document href="{$xml-input-directory}debug/consolidate-base.xml" format="models">
        <xsl:copy-of select="$drop-dups-basepkg"/>
      </xsl:result-document>
      <xsl:message> ++++ write out consolidate-tc.xml ++++ </xsl:message>
      <xsl:result-document href="{$xml-input-directory}debug/consolidate-tc.xml" format="models">
        <xsl:copy-of select="$drop-dups-tcpkg"/>
      </xsl:result-document>
      <xsl:message> ++++ write out consolidate-learning.xml ++++ </xsl:message>
      <xsl:result-document href="{$xml-input-directory}debug/consolidate-learning.xml" format="models">
        <xsl:copy-of select="$drop-dups-fullpkg"/>
      </xsl:result-document>
    </xsl:if>

    <xsl:message> ++++ Generate base map </xsl:message>
    <xsl:call-template name="generate-TOC">
      <xsl:with-param name="elements" as="element()" select="root($drop-dups-basepkg)"/>
      <xsl:with-param name="package">base</xsl:with-param>
      <xsl:with-param name="package-shortname">base</xsl:with-param>
    </xsl:call-template>
    <xsl:message> ++++ Generate TC map </xsl:message>
    <xsl:call-template name="generate-TOC">
      <xsl:with-param name="elements" as="element()" select="root($drop-dups-tcpkg)"/>
      <xsl:with-param name="package">technical content</xsl:with-param>
      <xsl:with-param name="package-shortname">tc</xsl:with-param>
    </xsl:call-template>
    <xsl:message> ++++ Generate Learning map </xsl:message>
    <xsl:call-template name="generate-TOC">
      <xsl:with-param name="elements" as="element()" select="root($drop-dups-fullpkg)"/>
      <xsl:with-param name="package">learning and training</xsl:with-param>
      <xsl:with-param name="package-shortname">lt</xsl:with-param>
    </xsl:call-template>

    <xsl:message> ++++ Generate CommonNavLibraryTable </xsl:message>
    <xsl:call-template name="generate-sections-for-langref">
      <xsl:with-param name="elements" as="element()" select="root($drop-dups-fullpkg)"/>
    </xsl:call-template>

    <xsl:message> ++++ Generate base appendix files </xsl:message>
    <xsl:call-template name="generate-appendix">
      <xsl:with-param name="elements" as="element()" select="root($drop-dups-basepkg)"/>
      <xsl:with-param name="package">base</xsl:with-param>
      <xsl:with-param name="package-shortname">base</xsl:with-param>
    </xsl:call-template>
    <xsl:message> ++++ Generate TC appendix files </xsl:message>
    <xsl:call-template name="generate-appendix">
      <xsl:with-param name="elements" as="element()" select="root($drop-dups-tcpkg)"/>
      <xsl:with-param name="package">technical content</xsl:with-param>
      <xsl:with-param name="package-shortname">tc</xsl:with-param>
    </xsl:call-template>
    <xsl:message> ++++ Generate Learning appendix files </xsl:message>
    <xsl:call-template name="generate-appendix">
      <xsl:with-param name="elements" as="element()" select="root($drop-dups-fullpkg)"/>
      <xsl:with-param name="package">learning and training</xsl:with-param>
      <xsl:with-param name="package-shortname">lt</xsl:with-param>
    </xsl:call-template>


    <xsl:message> ++++ DONE... ++++ </xsl:message>
  </xsl:template>

  <xsl:template match="allmodels|models" mode="drop-duplicates">
    <xsl:apply-templates mode="#current"/>
  </xsl:template>

  <xsl:key name="elements" match="element" use="@name"/>

  <xsl:template match="element" mode="drop-duplicates">
    <!--<xsl:message> + DEBUG: MATCHING <xsl:value-of select="@name"/></xsl:message>-->
    <xsl:if test="generate-id(.)=generate-id((key('elements',@name))[1])">
      <!--<xsl:message> + DEBUG: first time <xsl:value-of select="@name"/> appears; process</xsl:message>-->
      <element name="{@name}">
        <xsl:if test="key('elements',@name)/@pkg='base'"><xsl:attribute name="basepkg">yes</xsl:attribute></xsl:if>
        <xsl:if test="key('elements',@name)/@pkg='TC'"><xsl:attribute name="tcpkg">yes</xsl:attribute></xsl:if>
        <xsl:if test="key('elements',@name)/@pkg='learning'"><xsl:attribute name="learningpkg">yes</xsl:attribute></xsl:if>
        <!--<usedin>
          <xsl:for-each select="key('elements',@name)">
            <xsl:sort select="../@id"/>
            <xref type="reference" keyref="models-{../@id}/{@name}" href="../contentmodels/{$appendix-prefix}{../@id}.dita#{$appendix-prefix}{../@id}/{@name}">
              <xsl:value-of select="@module"/>
              <desc/>
            </xref>
            <xsl:if test="position()!=last()">, </xsl:if>
          </xsl:for-each>
        </usedin>-->
        <xsl:for-each select="key('elements',@name)">
          <xsl:sort select="../@id"/>
          <xsl:variable name="thiscontains" select="normalize-space(contains)"/>
          <xsl:if test="generate-id(.)=generate-id((key('elements',@name))[normalize-space(contains)=$thiscontains][1])">
            <contains>
              <doctypes>
                <xsl:for-each select="(key('elements',@name))[normalize-space(contains)=$thiscontains]">
                  <xsl:value-of select="@module"/>
                  <xsl:if test="position()!=last()">, </xsl:if>
                </xsl:for-each>
              </doctypes>
              <model>
                <xsl:copy-of select="contains/@mixed"/>
                <xsl:copy-of select="(contains/*|contains/text())"/>
              </model>
            </contains>
          </xsl:if>
        </xsl:for-each>
        <xsl:for-each select="key('elements',@name)">
          <xsl:variable name="thiscontained" select="normalize-space(contained-by)"/>
          <xsl:variable name="matchbasetopic">
          </xsl:variable>
          <xsl:if test="generate-id(.)=generate-id((key('elements',@name))[normalize-space(contained-by)=$thiscontained][1])">
            <contained-by>
              <doctypes>
                <xsl:for-each select="(key('elements',@name))[normalize-space(contained-by)=$thiscontained]">
                  <xsl:value-of select="@module"/>
                  <xsl:if test="position()!=last()">, </xsl:if>
                </xsl:for-each>
              </doctypes>
              <model><xsl:copy-of select="(contained-by/*|contained-by/text())"/></model>
            </contained-by>
          </xsl:if>
        </xsl:for-each>
      </element>
    </xsl:if>
  </xsl:template>

  <!-- Return "yes" if newmodel is a superset of basemodel; otherwise "no" -->
  <xsl:template name="is-superset-of-base">
    <xsl:param name="basemodel" as="element()">
      <model/>
    </xsl:param>
    <xsl:param name="newmodel" as="element()">
      <model/>
    </xsl:param>
    <xsl:variable name="base-has-mismatch">
      <xsl:for-each select="$basemodel//xref">
        <xsl:if test="not($newmodel//xref[@keyref=current()/@keyref])">not-superset</xsl:if>
      </xsl:for-each>
    </xsl:variable>
    <xsl:choose>
      <xsl:when test="contains($base-has-mismatch,'not-superset')">no</xsl:when>
      <xsl:otherwise>yes</xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template name="generate-TOC">
    <xsl:param name="elements" as="element()"/>
    <xsl:param name="package">base</xsl:param>
    <xsl:param name="package-shortname">base</xsl:param>
    <xsl:message> ++++ write out <xsl:value-of select="concat($generate-in-directory,'contentmodels-',$package-shortname,'.ditamap')"/> ++++ </xsl:message>
    <xsl:result-document href="{$generate-in-directory}contentmodels-{$package-shortname}.ditamap" format="ditamap">
      <map xml:lang="en-us">
        <title>Content models for <xsl:value-of select="$package"/> package</title>
        <topicref href="{$appendix-prefix}{$package-shortname}.dita" keys="cm">
          <xsl:for-each select="tokenize($alpha,' ')">
            <xsl:if test="$elements//element[starts-with(@name,current())]">
              <topicref href="{$appendix-prefix}{$package-shortname}{.}.dita" keys="{$key-prefix}{.}"/>
            </xsl:if>
          </xsl:for-each>
        </topicref>
        <xsl:message> ***** For DITA 1.3 base: generate empty keys for G, W, Y.</xsl:message>
        <xsl:message> ***** Those three have elements in TechCom/LT packages but not base.</xsl:message>
        <!-- Empty keys prevent message about unresolved keys when processing the common Nav Table -->
        <xsl:if test="$package='base'">
          <topicref keys="cmodg"/>
          <topicref keys="cmodw"/>
          <topicref keys="cmody"/>
        </xsl:if>
      </map>
    </xsl:result-document>
  </xsl:template>

  <!-- Currently only generating one copy for full package, extra elements are ignored -->
  <xsl:template name="generate-sections-for-langref">
    <xsl:param name="elements" as="element()"/>
    <xsl:param name="package">full</xsl:param>
    <xsl:param name="package-shortname">full</xsl:param>
    <xsl:result-document href="{$generate-in-directory}commonNavLibraryTable.dita">
      <reference id="models" xml:lang="en-us">
        <title>All the content model sections</title>
        <refbody/>
        <xsl:for-each select="$elements//element">
          <xsl:variable name="firstletter" select="substring(@name,1,1)"/>
          <reference id="contentmodel-{@name}">
            <title/>
            <refbody>
              <section id="contains" otherprops="contains containedby">
                <title>Content models</title>
                <p>See <xref
                    keyref="{$key-prefix}{$firstletter}/{@name}" type="reference">appendix<desc/></xref> for information about this element in OASIS document type shells.</p>
              </section>
            </refbody>
          </reference>
        </xsl:for-each>
      </reference>
    </xsl:result-document>
  </xsl:template>

  <xsl:template name="generate-appendix">
    <xsl:param name="elements" as="element()"/>
    <xsl:param name="package">base</xsl:param>
    <xsl:param name="package-shortname">base</xsl:param>
    <xsl:result-document href="{$generate-in-directory}{$appendix-prefix}{$package-shortname}.dita">
      <reference id="{$appendix-prefix}{$package-shortname}" xml:lang="en-us">
        <title>Content models for <xsl:value-of select="$package"/> package</title>
        <shortdesc>For each element in the <xsl:value-of select="$package"/> package, this section
presents the content model and a list of parent elements that can contain that element.</shortdesc>
        <refbody>
        </refbody>
      </reference>
    </xsl:result-document>

    <xsl:for-each select="tokenize($alpha,' ')">
      <xsl:if test="$elements//element[starts-with(@name,current())]">
        <xsl:result-document href="{$generate-in-directory}{$appendix-prefix}{$package-shortname}{.}.dita">
          <reference id="{$appendix-prefix}{$package-shortname}{.}" xml:lang="en-us">
            <title><xsl:value-of select="translate(.,'abcdefghijklmnopqrstuvwxyz','ABCDEFGHIJKLMNOPQRSTUVWXYZ')"/> elements</title>
            <shortdesc>Content models for elements beginning with "<xsl:value-of select="."/>".</shortdesc>
            <refbody>
              <xsl:for-each select="$elements//element[starts-with(@name,current())]">
                <xsl:sort select="@name"/>
                <xsl:apply-templates select="." mode="output-as-table-sections">
                  <xsl:with-param name="package" select="$package"/>
                  <xsl:with-param name="package-shortname" select="$package-shortname"/>
                </xsl:apply-templates>
              </xsl:for-each>
            </refbody>
          </reference>
        </xsl:result-document>
      </xsl:if>
    </xsl:for-each>
  </xsl:template>


  <!-- Output the "contains" section for elements that do not allow text; no compression at this point. -->
  <xsl:template match="*" mode="ordered-contains-models">
    <xsl:param name="package">base</xsl:param>
    <xsl:param name="package-shortname">base</xsl:param>
    <xsl:param name="onletter" select="substring(@name,1,1)"/>
    <xsl:for-each select="contains">
      <strow>
        <stentry><xsl:value-of select="doctypes"/></stentry>
        <stentry>
          <xsl:apply-templates select="(model/*|model/text())" mode="content-in-appendix-tables">
            <xsl:with-param name="package" select="$package"/>
            <xsl:with-param name="package-shortname" select="$package-shortname"/>
            <xsl:with-param name="onletter" select="$onletter"/>
          </xsl:apply-templates>
        </stentry>
      </strow>
    </xsl:for-each>
  </xsl:template>

  <!-- Compress models with mixed content. -->
  <xsl:template match="*" mode="compress-contains-models">
    <xsl:param name="package">base</xsl:param>
    <xsl:param name="package-shortname">base</xsl:param>
    <xsl:param name="onletter" select="substring(@name,1,1)"/>
    <!-- Always start with base map / base topic, if include this element -->
    <xsl:for-each select="contains[contains(doctypes,'Base topic') or contains(doctypes,'Base map')]">
      <strow>
        <stentry><xsl:value-of select="doctypes"/></stentry>
        <stentry>
          <xsl:apply-templates select="(model/*|model/text())" mode="content-in-appendix-tables">
            <xsl:with-param name="package" select="$package"/>
            <xsl:with-param name="package-shortname" select="$package-shortname"/>
            <xsl:with-param name="onletter" select="$onletter"/>
          </xsl:apply-templates>
        </stentry>
      </strow>
    </xsl:for-each>

    <!-- Next move on to TC map and TC topic -->
    <xsl:apply-templates select="." mode="compress-contains-TC-map-and-topic">
      <xsl:with-param name="package" select="$package"/>
      <xsl:with-param name="package-shortname" select="$package-shortname"/>
      <xsl:with-param name="onletter" select="$onletter"/>
    </xsl:apply-templates>

    <!-- Now, other maps -->
    <xsl:apply-templates select="." mode="compress-contains-maps">
      <xsl:with-param name="package" select="$package"/>
      <xsl:with-param name="package-shortname" select="$package-shortname"/>
      <xsl:with-param name="onletter" select="$onletter"/>
    </xsl:apply-templates>

    <!-- Now, other TC topics except machinery / troubleshooting -->
    <xsl:apply-templates select="." mode="compress-contains-other-tc-topics">
      <xsl:with-param name="package" select="$package"/>
      <xsl:with-param name="package-shortname" select="$package-shortname"/>
      <xsl:with-param name="onletter" select="$onletter"/>
    </xsl:apply-templates>

    <!-- Now, machinery / troubleshooting -->
    <xsl:apply-templates select="." mode="compress-contains-tasks">
      <xsl:with-param name="package" select="$package"/>
      <xsl:with-param name="package-shortname" select="$package-shortname"/>
      <xsl:with-param name="onletter" select="$onletter"/>
    </xsl:apply-templates>

    <!-- Finally, all remaining topics -->
    <xsl:apply-templates select="." mode="compress-contains-other-topics">
      <xsl:with-param name="package" select="$package"/>
      <xsl:with-param name="package-shortname" select="$package-shortname"/>
      <xsl:with-param name="onletter" select="$onletter"/>
    </xsl:apply-templates>

  </xsl:template>

  <xsl:template match="*" mode="compress-contains-TC-map-and-topic">
    <xsl:param name="package">base</xsl:param>
    <xsl:param name="package-shortname">base</xsl:param>
    <xsl:param name="onletter" select="substring(@name,1,1)"/>

    <xsl:for-each select="contains[not(contains(doctypes,'Base topic') or contains(doctypes,'Base map'))]
                                  [contains(doctypes,'Topic (technical content)') or contains(doctypes,'Map (technical content)')]">
      <xsl:variable name="superset-of-basetopic"><xsl:call-template name="compare-contains-to-basetopic"/></xsl:variable>
      <xsl:variable name="superset-of-basemap"><xsl:call-template name="compare-contains-to-basemap"/></xsl:variable>
      <xsl:variable name="basetopic-subset">
        <xsl:if test="model/@mixed and contains(doctypes,'Topic ') and $superset-of-basetopic='superset'">
          <xsl:text>(Everything in Base topic, plus </xsl:text>
          <xsl:call-template name="get-model-subset">
            <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contains[contains(doctypes,'Base topic')]/model"/></xsl:with-param>
            <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
            <xsl:with-param name="separator"> or </xsl:with-param>
          </xsl:call-template>
          <xsl:text>) (zero to many)</xsl:text>
        </xsl:if>
      </xsl:variable>
      <xsl:variable name="basemap-subset">
        <xsl:if test="model/@mixed and contains(doctypes,'Map ') and $superset-of-basemap='superset'">
          <xsl:text>(Everything in Base map, plus </xsl:text>
          <xsl:call-template name="get-model-subset">
            <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contains[contains(doctypes,'Base map')]/model"/></xsl:with-param>
            <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
            <xsl:with-param name="separator"> or </xsl:with-param>
          </xsl:call-template>
          <xsl:text>) (zero to many)</xsl:text>
        </xsl:if>
      </xsl:variable>

      <strow>
        <stentry><xsl:value-of select="doctypes"/></stentry>
        <stentry>
          <xsl:choose>
            <xsl:when test="contains(doctypes,'Topic ') and $superset-of-basetopic='superset' and 
                            normalize-space($basetopic-subset)!='' and string-length($basetopic-subset) &lt; string-length(model)">
              <xsl:apply-templates select="$basetopic-subset" mode="content-in-appendix-tables">
                <xsl:with-param name="package" select="$package"/>
                <xsl:with-param name="package-shortname" select="$package-shortname"/>
                <xsl:with-param name="onletter" select="$onletter"/>
              </xsl:apply-templates>
            </xsl:when>
            <xsl:when test="contains(doctypes,'Map ') and $superset-of-basemap='superset' and 
                            normalize-space($basemap-subset)!='' and string-length($basemap-subset) &lt; string-length(model)">
              <xsl:apply-templates select="$basemap-subset" mode="content-in-appendix-tables">
                <xsl:with-param name="package" select="$package"/>
                <xsl:with-param name="package-shortname" select="$package-shortname"/>
                <xsl:with-param name="onletter" select="$onletter"/>
              </xsl:apply-templates>
            </xsl:when>
            <xsl:otherwise>
              <xsl:apply-templates select="(model/*|model/text())" mode="content-in-appendix-tables">
                <xsl:with-param name="package" select="$package"/>
                <xsl:with-param name="package-shortname" select="$package-shortname"/>
                <xsl:with-param name="onletter" select="$onletter"/>
              </xsl:apply-templates>
            </xsl:otherwise>
          </xsl:choose>
        </stentry>
      </strow>
    </xsl:for-each>
  </xsl:template>

  <xsl:template match="*" mode="compress-contains-maps">
    <xsl:param name="package">base</xsl:param>
    <xsl:param name="package-shortname">base</xsl:param>
    <xsl:param name="onletter" select="substring(@name,1,1)"/>
    <xsl:for-each select="contains[not(contains(doctypes,'Base topic') or contains(doctypes,'Base map'))]
                                  [not(contains(doctypes,'Topic (technical content)') or contains(doctypes,'Map (technical content)'))]
                                  [contains(doctypes,'Classify map') or contains(doctypes,'Bookmap') or 
                                   contains(doctypes,'Subject scheme') or contains(doctypes,'Learning bookmap') or 
                                   contains(doctypes,'Learning group map') or contains(doctypes,'Learning object map') or
                                   contains(doctypes,'Learning map')]">
      <xsl:variable name="superset-of-basemap"><xsl:call-template name="compare-contains-to-basemap"/></xsl:variable>
      <xsl:variable name="superset-of-tcmap"><xsl:call-template name="compare-contains-to-tcmap"/></xsl:variable>
      <xsl:variable name="basemap-subset">
        <xsl:if test="model/@mixed and $superset-of-basemap='superset'">
          <xsl:text>(Everything in Base map, plus </xsl:text>
          <xsl:call-template name="get-model-subset">
            <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contains[contains(doctypes,'Base map')]/model"/></xsl:with-param>
            <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
            <xsl:with-param name="separator"> or </xsl:with-param>
          </xsl:call-template>
          <xsl:text>) (zero to many)</xsl:text>
        </xsl:if>
      </xsl:variable>
      <xsl:variable name="tcmap-subset">
        <xsl:if test="model/@mixed and $superset-of-tcmap='superset'">
          <xsl:text>(Everything in Map (technical content), plus </xsl:text>
          <xsl:call-template name="get-model-subset">
            <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contains[contains(doctypes,'Map (technical content)')]/model"/></xsl:with-param>
            <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
            <xsl:with-param name="separator"> or </xsl:with-param>
          </xsl:call-template>
          <xsl:text>) (zero to many)</xsl:text>
        </xsl:if>
      </xsl:variable>
      <strow>
        <stentry><xsl:value-of select="doctypes"/></stentry>
        <stentry>
          <xsl:choose>
            <xsl:when test="$superset-of-tcmap='superset' and normalize-space($tcmap-subset)!= '' and
                            string-length($tcmap-subset) &lt; string-length(model)">
              <xsl:apply-templates select="$tcmap-subset" mode="content-in-appendix-tables">
                <xsl:with-param name="package" select="$package"/>
                <xsl:with-param name="package-shortname" select="$package-shortname"/>
                <xsl:with-param name="onletter" select="$onletter"/>
              </xsl:apply-templates>
            </xsl:when>
            <xsl:when test="$superset-of-basemap='superset' and normalize-space($basemap-subset)!= '' and
                            string-length($basemap-subset) &lt; string-length(model)">
              <xsl:apply-templates select="$basemap-subset" mode="content-in-appendix-tables">
                <xsl:with-param name="package" select="$package"/>
                <xsl:with-param name="package-shortname" select="$package-shortname"/>
                <xsl:with-param name="onletter" select="$onletter"/>
              </xsl:apply-templates>
            </xsl:when>
            <xsl:otherwise>
              <xsl:apply-templates select="(model/*|model/text())" mode="content-in-appendix-tables">
                <xsl:with-param name="package" select="$package"/>
                <xsl:with-param name="package-shortname" select="$package-shortname"/>
                <xsl:with-param name="onletter" select="$onletter"/>
              </xsl:apply-templates>
            </xsl:otherwise>
          </xsl:choose>
        </stentry>
      </strow>
    </xsl:for-each>
  </xsl:template>

  <!-- Tech comm topics, except machinery task and troubleshooting -->
  <xsl:template match="*" mode="compress-contains-other-tc-topics">
    <xsl:param name="package">base</xsl:param>
    <xsl:param name="package-shortname">base</xsl:param>
    <xsl:param name="onletter" select="substring(@name,1,1)"/>
    <xsl:for-each select="contains[not(contains(doctypes,'Base topic') or contains(doctypes,'Base map'))]
                                  [not(contains(doctypes,'Topic (technical content)') or contains(doctypes,'Map (technical content)'))]
                                  [not(contains(doctypes,'Classify map') or contains(doctypes,'Bookmap') or 
                                       contains(doctypes,'Subject scheme') or contains(doctypes,'Learning bookmap') or 
                                       contains(doctypes,'Learning group map') or contains(doctypes,'Learning object map') or
                                       contains(doctypes,'Learning map'))]
                                  [contains(doctypes,'Task') or contains(doctypes,'General task') or
                                   contains(doctypes,'Concept') or contains(doctypes,'Reference') or
                                   contains(doctypes,'Ditabase') or contains(doctypes,'Glossary')]">
      <xsl:variable name="superset-of-basetopic"><xsl:call-template name="compare-contains-to-basetopic"/></xsl:variable>
      <xsl:variable name="superset-of-tctopic"><xsl:call-template name="compare-contains-to-tctopic"/></xsl:variable>
      <xsl:variable name="basetopic-subset">
        <xsl:if test="model/@mixed and $superset-of-basetopic='superset'">
          <xsl:text>(Everything in Base topic, plus </xsl:text>
          <xsl:call-template name="get-model-subset">
            <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contains[contains(doctypes,'Base topic')]/model"/></xsl:with-param>
            <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
            <xsl:with-param name="separator"> or </xsl:with-param>
          </xsl:call-template>
          <xsl:text>) (zero to many)</xsl:text>
        </xsl:if>
      </xsl:variable>
      <xsl:variable name="tctopic-subset">
        <xsl:if test="model/@mixed and $superset-of-tctopic='superset'">
          <xsl:text>(Everything in Topic (technical content), plus </xsl:text>
          <xsl:call-template name="get-model-subset">
            <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contains[contains(doctypes,'Topic (technical content)')]/model"/></xsl:with-param>
            <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
            <xsl:with-param name="separator"> or </xsl:with-param>
          </xsl:call-template>
          <xsl:text>) (zero to many)</xsl:text>
        </xsl:if>
      </xsl:variable>
      <strow>
        <stentry><xsl:value-of select="doctypes"/></stentry>
        <stentry>
          <xsl:choose>
            <xsl:when test="$superset-of-tctopic='superset' and normalize-space($tctopic-subset)!='' and 
                            string-length($tctopic-subset) &lt; string-length(model)">
              <xsl:apply-templates select="$tctopic-subset" mode="content-in-appendix-tables">
                <xsl:with-param name="package" select="$package"/>
                <xsl:with-param name="package-shortname" select="$package-shortname"/>
                <xsl:with-param name="onletter" select="$onletter"/>
              </xsl:apply-templates>
            </xsl:when>
            <xsl:when test="$superset-of-basetopic='superset' and  normalize-space($basetopic-subset)!='' and 
                            string-length($basetopic-subset) &lt; string-length(model)">
              <xsl:apply-templates select="$basetopic-subset" mode="content-in-appendix-tables">
                <xsl:with-param name="package" select="$package"/>
                <xsl:with-param name="package-shortname" select="$package-shortname"/>
                <xsl:with-param name="onletter" select="$onletter"/>
              </xsl:apply-templates>
            </xsl:when>
            <xsl:otherwise>
              <xsl:apply-templates select="(model/*|model/text())" mode="content-in-appendix-tables">
                <xsl:with-param name="package" select="$package"/>
                <xsl:with-param name="package-shortname" select="$package-shortname"/>
                <xsl:with-param name="onletter" select="$onletter"/>
              </xsl:apply-templates>
            </xsl:otherwise>
          </xsl:choose>
        </stentry>
      </strow>
    </xsl:for-each>
  </xsl:template>

  <xsl:template match="*" mode="compress-contains-tasks">
    <xsl:param name="package">base</xsl:param>
    <xsl:param name="package-shortname">base</xsl:param>
    <xsl:param name="onletter" select="substring(@name,1,1)"/>
    <xsl:for-each select="contains[not(contains(doctypes,'Base topic') or contains(doctypes,'Base map'))]
                                  [not(contains(doctypes,'Topic (technical content)') or contains(doctypes,'Map (technical content)'))]
                                  [not(contains(doctypes,'Classify map') or contains(doctypes,'Bookmap') or 
                                       contains(doctypes,'Subject scheme') or contains(doctypes,'Learning bookmap') or 
                                       contains(doctypes,'Learning group map') or contains(doctypes,'Learning object map') or
                                       contains(doctypes,'Learning map'))]
                                  [not(contains(doctypes,'Task') or contains(doctypes,'General task') or
                                       contains(doctypes,'Concept') or contains(doctypes,'Reference') or
                                       contains(doctypes,'Ditabase') or contains(doctypes,'Glossary'))]
                                  [contains(doctypes,'Machinery task') or contains(doctypes,'Troubleshooting')]">
      <xsl:variable name="superset-of-basetopic"><xsl:call-template name="compare-contains-to-basetopic"/></xsl:variable>
      <xsl:variable name="superset-of-tctopic"><xsl:call-template name="compare-contains-to-tctopic"/></xsl:variable>
      <xsl:variable name="superset-of-task"><xsl:call-template name="compare-contains-to-task"/></xsl:variable>
      <xsl:variable name="basetopic-subset">
        <xsl:if test="model/@mixed and $superset-of-basetopic='superset'">
          <xsl:text>(Everything in Base topic, plus </xsl:text>
          <xsl:call-template name="get-model-subset">
            <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contains[contains(doctypes,'Base topic')]/model"/></xsl:with-param>
            <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
            <xsl:with-param name="separator"> or </xsl:with-param>
          </xsl:call-template>
          <xsl:text>) (zero to many)</xsl:text>
        </xsl:if>
      </xsl:variable>
      <xsl:variable name="tctopic-subset">
        <xsl:if test="model/@mixed and $superset-of-tctopic='superset'">
          <xsl:text>(Everything in Topic (technical content), plus </xsl:text>
          <xsl:call-template name="get-model-subset">
            <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contains[contains(doctypes,'Topic (technical content)')]/model"/></xsl:with-param>
            <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
            <xsl:with-param name="separator"> or </xsl:with-param>
          </xsl:call-template>
          <xsl:text>) (zero to many)</xsl:text>
        </xsl:if>
      </xsl:variable>
      <!--<xsl:if test="ancestor::element/@name='data'"><xsl:message>Working on data "contains" in <xsl:value-of select="doctypes"/></xsl:message></xsl:if>
      <xsl:if test="ancestor::element/@name='data'"><xsl:message>++ model for Task was: <xsl:value-of select="../contains[contains(doctypes,'Task')]/model"/></xsl:message></xsl:if>
      <xsl:if test="ancestor::element/@name='data'"><xsl:message>++ model for this is: <xsl:value-of select="model"/></xsl:message></xsl:if>-->
      <xsl:variable name="task-subset">
        <xsl:if test="model/@mixed and $superset-of-task='superset'">
          <xsl:text>(Everything in Task, plus </xsl:text>
          <xsl:call-template name="get-model-subset">
            <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contains[contains(doctypes,'Task')]/model"/></xsl:with-param>
            <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
            <xsl:with-param name="separator"> or </xsl:with-param>
          </xsl:call-template>
          <xsl:text>) (zero to many)</xsl:text>
        </xsl:if>
      </xsl:variable>
      <strow>
        <stentry><xsl:value-of select="doctypes"/></stentry>
        <stentry>
          <xsl:choose>
            <xsl:when test="$superset-of-task='superset' and normalize-space($task-subset)!='' and
                            string-length($task-subset) &lt; string-length(model)">
              <xsl:if test="ancestor::element/@name='data'"><xsl:message>++ It's a task subset</xsl:message></xsl:if>
              <xsl:if test="ancestor::element/@name='data'"><xsl:message>++ subset as text: <xsl:value-of select="$task-subset"/></xsl:message></xsl:if>
              <xsl:apply-templates select="$task-subset" mode="content-in-appendix-tables">
                <xsl:with-param name="package" select="$package"/>
                <xsl:with-param name="package-shortname" select="$package-shortname"/>
                <xsl:with-param name="onletter" select="$onletter"/>
              </xsl:apply-templates>
            </xsl:when>
            <xsl:when test="$superset-of-tctopic='superset' and normalize-space($tctopic-subset)!='' and
                            string-length($tctopic-subset) &lt; string-length(model)">
              <xsl:apply-templates select="$tctopic-subset" mode="content-in-appendix-tables">
                <xsl:with-param name="package" select="$package"/>
                <xsl:with-param name="package-shortname" select="$package-shortname"/>
                <xsl:with-param name="onletter" select="$onletter"/>
              </xsl:apply-templates>
            </xsl:when>
            <xsl:when test="$superset-of-basetopic='superset' and  normalize-space($basetopic-subset)!='' and
                            string-length($basetopic-subset) &lt; string-length(model)">
              <xsl:apply-templates select="$basetopic-subset" mode="content-in-appendix-tables">
                <xsl:with-param name="package" select="$package"/>
                <xsl:with-param name="package-shortname" select="$package-shortname"/>
                <xsl:with-param name="onletter" select="$onletter"/>
              </xsl:apply-templates>
            </xsl:when>
            <xsl:otherwise>
              <xsl:apply-templates select="(model/*|model/text())" mode="content-in-appendix-tables">
                <xsl:with-param name="package" select="$package"/>
                <xsl:with-param name="package-shortname" select="$package-shortname"/>
                <xsl:with-param name="onletter" select="$onletter"/>
              </xsl:apply-templates>
            </xsl:otherwise>
          </xsl:choose>
        </stentry>
      </strow>
    </xsl:for-each>
  </xsl:template>

  <xsl:template match="*" mode="compress-contains-other-topics">
    <xsl:param name="package">base</xsl:param>
    <xsl:param name="package-shortname">base</xsl:param>
    <xsl:param name="onletter" select="substring(@name,1,1)"/>
    <xsl:for-each select="contains[not(contains(doctypes,'Base topic') or contains(doctypes,'Base map'))]
                                  [not(contains(doctypes,'Topic (technical content)') or contains(doctypes,'Map (technical content)'))]
                                  [not(contains(doctypes,'Classify map') or contains(doctypes,'Bookmap') or 
                                       contains(doctypes,'Subject scheme') or contains(doctypes,'Learning bookmap') or 
                                       contains(doctypes,'Learning group map') or contains(doctypes,'Learning object map') or
                                       contains(doctypes,'Learning map'))]
                                  [not(contains(doctypes,'Task') or contains(doctypes,'General task') or
                                       contains(doctypes,'Concept') or contains(doctypes,'Reference') or
                                       contains(doctypes,'Ditabase') or contains(doctypes,'Glossary'))]
                                  [not(contains(doctypes,'Machinery task') or contains(doctypes,'Troubleshooting'))]">
      <xsl:variable name="superset-of-basetopic"><xsl:call-template name="compare-contains-to-basetopic"/></xsl:variable>
      <xsl:variable name="superset-of-tctopic"><xsl:call-template name="compare-contains-to-tctopic"/></xsl:variable>
      <xsl:variable name="basetopic-subset">
        <xsl:if test="model/@mixed and $superset-of-basetopic='superset'">
          <xsl:text>(Everything in Base topic, plus </xsl:text>
          <xsl:call-template name="get-model-subset">
            <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contains[contains(doctypes,'Base topic')]/model"/></xsl:with-param>
            <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
            <xsl:with-param name="separator"> or </xsl:with-param>
          </xsl:call-template>
          <xsl:text>) (zero to many)</xsl:text>
        </xsl:if>
      </xsl:variable>
      <xsl:variable name="tctopic-subset">
        <xsl:if test="model/@mixed and $superset-of-tctopic='superset'">
          <xsl:text>(Everything in Topic (technical content), plus </xsl:text>
          <xsl:call-template name="get-model-subset">
            <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contains[contains(doctypes,'Topic (technical content)')]/model"/></xsl:with-param>
            <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
            <xsl:with-param name="separator"> or </xsl:with-param>
          </xsl:call-template>
          <xsl:text>) (zero to many)</xsl:text>
        </xsl:if>
      </xsl:variable>
      <strow>
        <stentry><xsl:value-of select="doctypes"/></stentry>
        <stentry>
          <xsl:choose>
            <xsl:when test="$superset-of-tctopic='superset' and normalize-space($tctopic-subset)!='' and
                            string-length($tctopic-subset) &lt; string-length(model)">
              <xsl:apply-templates select="$tctopic-subset" mode="content-in-appendix-tables">
                <xsl:with-param name="package" select="$package"/>
                <xsl:with-param name="package-shortname" select="$package-shortname"/>
                <xsl:with-param name="onletter" select="$onletter"/>
              </xsl:apply-templates>
            </xsl:when>
            <xsl:when test="$superset-of-basetopic='superset' and normalize-space($basetopic-subset)!='' and
                            string-length($basetopic-subset) &lt; string-length(model)">
              <xsl:apply-templates select="$basetopic-subset" mode="content-in-appendix-tables">
                <xsl:with-param name="package" select="$package"/>
                <xsl:with-param name="package-shortname" select="$package-shortname"/>
                <xsl:with-param name="onletter" select="$onletter"/>
              </xsl:apply-templates>
            </xsl:when>
            <xsl:otherwise>
              <xsl:apply-templates select="(model/*|model/text())" mode="content-in-appendix-tables">
                <xsl:with-param name="package" select="$package"/>
                <xsl:with-param name="package-shortname" select="$package-shortname"/>
                <xsl:with-param name="onletter" select="$onletter"/>
              </xsl:apply-templates>
            </xsl:otherwise>
          </xsl:choose>
        </stentry>
      </strow>
    </xsl:for-each>
  </xsl:template>

  <xsl:template match="*" mode="output-as-table-sections">
    <xsl:param name="package">base</xsl:param>
    <xsl:param name="package-shortname">base</xsl:param>
    <xsl:param name="onletter" select="substring(@name,1,1)"/>
    <section id="{@name}">
      <title>Content models for <ph>
       <xref keyref="{@name}" type="reference">
         <xmlelement><xsl:value-of select="@name"/></xmlelement>
         <desc><xsl:value-of select="@name"/> element reference topic</desc>
       </xref></ph></title>
      <simpletable relcolwidth="6* 21*" keycol="1" outputclass="models">
        <sthead>
          <stentry>In this document type</stentry>
          <stentry><xmlelement><xsl:value-of select="@name"/></xmlelement> contains</stentry>
        </sthead>
        <!--<xsl:if test="@name='data'"><xsl:message>WORKING ON CONTAINS FOR data ELEMENT</xsl:message></xsl:if>-->
        <xsl:choose>
          <xsl:when test="contains/model/@mixed">
            <!--<xsl:if test="@name='data'"><xsl:message>++ Model is mixed</xsl:message></xsl:if>-->
            <xsl:apply-templates select="." mode="compress-contains-models">
              <xsl:with-param name="package" select="$package"/>
              <xsl:with-param name="package-shortname" select="$package-shortname"/>
              <xsl:with-param name="onletter" select="$onletter"/>
            </xsl:apply-templates>
          </xsl:when>
          <xsl:otherwise>
            <xsl:apply-templates select="." mode="ordered-contains-models">
              <xsl:with-param name="package" select="$package"/>
              <xsl:with-param name="package-shortname" select="$package-shortname"/>
              <xsl:with-param name="onletter" select="$onletter"/>
            </xsl:apply-templates>
          </xsl:otherwise>
        </xsl:choose>
      </simpletable>

      <simpletable relcolwidth="6* 21*" keycol="1" outputclass="models">
        <sthead>
          <stentry>In this document type</stentry>
          <stentry><xmlelement><xsl:value-of select="@name"/></xmlelement> is contained by</stentry>
        </sthead>

        <xsl:for-each select="contained-by[contains(doctypes,'Base topic') or contains(doctypes,'Base map')]">
          <strow>
            <stentry><xsl:value-of select="doctypes"/></stentry>
            <stentry>
              <xsl:apply-templates select="(model/*|model/text())" mode="content-in-appendix-tables">
                <xsl:with-param name="package" select="$package"/>
                <xsl:with-param name="package-shortname" select="$package-shortname"/>
                <xsl:with-param name="onletter" select="$onletter"/>
              </xsl:apply-templates>
            </stentry>
          </strow>
        </xsl:for-each>

        <xsl:for-each select="contained-by[not(contains(doctypes,'Base topic') or contains(doctypes,'Base map'))]
                                          [contains(doctypes,'Topic (technical content)') or contains(doctypes,'Map (technical content)')]">
          <xsl:variable name="superset-of-basetopic"><xsl:call-template name="compare-contained-by-to-basetopic"/></xsl:variable>
          <xsl:variable name="superset-of-basemap"><xsl:call-template name="compare-contained-by-to-basemap"/></xsl:variable>
          <xsl:variable name="basetopic-subset">
            <xsl:if test="contains(doctypes,'Topic ') and $superset-of-basetopic='superset'">
              <xsl:text>Everything in Base topic, plus: </xsl:text>
              <xsl:call-template name="get-model-subset">
                <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contained-by[contains(doctypes,'Base topic')]/model"/></xsl:with-param>
                <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
              </xsl:call-template>
            </xsl:if>
          </xsl:variable>
          <xsl:variable name="basemap-subset">
            <xsl:if test="contains(doctypes,'Map ') and $superset-of-basemap='superset'">
              <xsl:text>Everything in Base map, plus: </xsl:text>
              <xsl:call-template name="get-model-subset">
                <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contained-by[contains(doctypes,'Base map')]/model"/></xsl:with-param>
                <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
              </xsl:call-template>
            </xsl:if>
          </xsl:variable>

          <strow>
            <stentry><xsl:value-of select="doctypes"/></stentry>
            <stentry>
              <xsl:choose>
                <xsl:when test="contains(doctypes,'Topic ') and $superset-of-basetopic='superset' and string-length($basetopic-subset) &lt; string-length(model)">
                  <xsl:apply-templates select="$basetopic-subset" mode="content-in-appendix-tables">
                    <xsl:with-param name="package" select="$package"/>
                    <xsl:with-param name="package-shortname" select="$package-shortname"/>
                    <xsl:with-param name="onletter" select="$onletter"/>
                  </xsl:apply-templates>
                </xsl:when>
                <xsl:when test="contains(doctypes,'Map ') and $superset-of-basemap='superset' and string-length($basemap-subset) &lt; string-length(model)">
                  <xsl:apply-templates select="$basemap-subset" mode="content-in-appendix-tables">
                    <xsl:with-param name="package" select="$package"/>
                    <xsl:with-param name="package-shortname" select="$package-shortname"/>
                    <xsl:with-param name="onletter" select="$onletter"/>
                  </xsl:apply-templates>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:apply-templates select="(model/*|model/text())" mode="content-in-appendix-tables">
                    <xsl:with-param name="package" select="$package"/>
                    <xsl:with-param name="package-shortname" select="$package-shortname"/>
                    <xsl:with-param name="onletter" select="$onletter"/>
                  </xsl:apply-templates>
                </xsl:otherwise>
              </xsl:choose>
            </stentry>
          </strow>
        </xsl:for-each>

        <!-- All other map types -->
        <xsl:for-each select="contained-by[not(contains(doctypes,'Base topic') or contains(doctypes,'Base map'))]
                                          [not(contains(doctypes,'Topic (technical content)') or contains(doctypes,'Map (technical content)'))]
                                          [contains(doctypes,'Classify map') or contains(doctypes,'Bookmap') or 
                                           contains(doctypes,'Subject scheme') or contains(doctypes,'Learning bookmap') or 
                                           contains(doctypes,'Learning group map') or contains(doctypes,'Learning object map') or
                                           contains(doctypes,'Learning map')]">
          <xsl:variable name="superset-of-basemap"><xsl:call-template name="compare-contained-by-to-basemap"/></xsl:variable>
          <xsl:variable name="superset-of-tcmap"><xsl:call-template name="compare-contained-by-to-tcmap"/></xsl:variable>
          <xsl:variable name="basemap-subset">
            <xsl:if test="$superset-of-basemap='superset'">
              <xsl:text>Everything in Base map, plus: </xsl:text>
              <xsl:call-template name="get-model-subset">
                <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contained-by[contains(doctypes,'Base map')]/model"/></xsl:with-param>
                <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
              </xsl:call-template>
            </xsl:if>
          </xsl:variable>
          <xsl:variable name="tcmap-subset">
            <xsl:if test="$superset-of-tcmap='superset'">
              <xsl:text>Everything in Map (technical content), plus: </xsl:text>
              <xsl:call-template name="get-model-subset">
                <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contained-by[contains(doctypes,'Map (technical content)')]/model"/></xsl:with-param>
                <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
              </xsl:call-template>
            </xsl:if>
          </xsl:variable>
          <strow>
            <stentry><xsl:value-of select="doctypes"/></stentry>
            <stentry>
              <xsl:choose>
                <xsl:when test="$superset-of-tcmap='superset' and string-length($tcmap-subset) &lt; string-length(model)">
                  <xsl:apply-templates select="$tcmap-subset" mode="content-in-appendix-tables">
                    <xsl:with-param name="package" select="$package"/>
                    <xsl:with-param name="package-shortname" select="$package-shortname"/>
                    <xsl:with-param name="onletter" select="$onletter"/>
                  </xsl:apply-templates>
                </xsl:when>
                <xsl:when test="$superset-of-basemap='superset' and string-length($basemap-subset) &lt; string-length(model)">
                  <xsl:apply-templates select="$basemap-subset" mode="content-in-appendix-tables">
                    <xsl:with-param name="package" select="$package"/>
                    <xsl:with-param name="package-shortname" select="$package-shortname"/>
                    <xsl:with-param name="onletter" select="$onletter"/>
                  </xsl:apply-templates>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:apply-templates select="(model/*|model/text())" mode="content-in-appendix-tables">
                    <xsl:with-param name="package" select="$package"/>
                    <xsl:with-param name="package-shortname" select="$package-shortname"/>
                    <xsl:with-param name="onletter" select="$onletter"/>
                  </xsl:apply-templates>
                </xsl:otherwise>
              </xsl:choose>
            </stentry>
          </strow>
        </xsl:for-each>

        <!-- Tech comm topics, except machinery task and troubleshooting -->
        <xsl:for-each select="contained-by[not(contains(doctypes,'Base topic') or contains(doctypes,'Base map'))]
                                          [not(contains(doctypes,'Topic (technical content)') or contains(doctypes,'Map (technical content)'))]
                                          [not(contains(doctypes,'Classify map') or contains(doctypes,'Bookmap') or 
                                               contains(doctypes,'Subject scheme') or contains(doctypes,'Learning bookmap') or 
                                               contains(doctypes,'Learning group map') or contains(doctypes,'Learning object map') or
                                               contains(doctypes,'Learning map'))]
                                          [contains(doctypes,'Task') or contains(doctypes,'General task') or
                                           contains(doctypes,'Concept') or contains(doctypes,'Reference') or
                                           contains(doctypes,'Ditabase') or contains(doctypes,'Glossary')]">
          <xsl:variable name="superset-of-basetopic"><xsl:call-template name="compare-contained-by-to-basetopic"/></xsl:variable>
          <xsl:variable name="superset-of-tctopic"><xsl:call-template name="compare-contained-by-to-tctopic"/></xsl:variable>
          <xsl:variable name="basetopic-subset">
            <xsl:if test="$superset-of-basetopic='superset'">
              <xsl:text>Everything in Base topic, plus: </xsl:text>
              <xsl:call-template name="get-model-subset">
                <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contained-by[contains(doctypes,'Base topic')]/model"/></xsl:with-param>
                <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
              </xsl:call-template>
            </xsl:if>
          </xsl:variable>
          <xsl:variable name="tctopic-subset">
            <xsl:if test="$superset-of-tctopic='superset'">
              <xsl:text>Everything in Topic (technical content), plus: </xsl:text>
              <xsl:call-template name="get-model-subset">
                <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contained-by[contains(doctypes,'Topic (technical content)')]/model"/></xsl:with-param>
                <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
              </xsl:call-template>
            </xsl:if>
          </xsl:variable>
          <strow>
            <stentry><xsl:value-of select="doctypes"/></stentry>
            <stentry>
              <xsl:choose>
                <xsl:when test="$superset-of-tctopic='superset' and string-length($tctopic-subset) &lt; string-length(model)">
                  <xsl:apply-templates select="$tctopic-subset" mode="content-in-appendix-tables">
                    <xsl:with-param name="package" select="$package"/>
                    <xsl:with-param name="package-shortname" select="$package-shortname"/>
                    <xsl:with-param name="onletter" select="$onletter"/>
                  </xsl:apply-templates>
                </xsl:when>
                <xsl:when test="$superset-of-basetopic='superset' and string-length($basetopic-subset) &lt; string-length(model)">
                  <xsl:apply-templates select="$basetopic-subset" mode="content-in-appendix-tables">
                    <xsl:with-param name="package" select="$package"/>
                    <xsl:with-param name="package-shortname" select="$package-shortname"/>
                    <xsl:with-param name="onletter" select="$onletter"/>
                  </xsl:apply-templates>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:apply-templates select="(model/*|model/text())" mode="content-in-appendix-tables">
                    <xsl:with-param name="package" select="$package"/>
                    <xsl:with-param name="package-shortname" select="$package-shortname"/>
                    <xsl:with-param name="onletter" select="$onletter"/>
                  </xsl:apply-templates>
                </xsl:otherwise>
              </xsl:choose>
            </stentry>
          </strow>
        </xsl:for-each>

        <!-- Other task doctypes from tech comm -->
        <xsl:for-each select="contained-by[not(contains(doctypes,'Base topic') or contains(doctypes,'Base map'))]
                                          [not(contains(doctypes,'Topic (technical content)') or contains(doctypes,'Map (technical content)'))]
                                          [not(contains(doctypes,'Classify map') or contains(doctypes,'Bookmap') or 
                                               contains(doctypes,'Subject scheme') or contains(doctypes,'Learning bookmap') or 
                                               contains(doctypes,'Learning group map') or contains(doctypes,'Learning object map') or
                                               contains(doctypes,'Learning map'))]
                                          [not(contains(doctypes,'Task') or contains(doctypes,'General task') or
                                               contains(doctypes,'Concept') or contains(doctypes,'Reference') or
                                               contains(doctypes,'Ditabase') or contains(doctypes,'Glossary'))]
                                          [contains(doctypes,'Machinery task') or contains(doctypes,'Troubleshooting')]">
          <xsl:variable name="superset-of-basetopic"><xsl:call-template name="compare-contained-by-to-basetopic"/></xsl:variable>
          <xsl:variable name="superset-of-tctopic"><xsl:call-template name="compare-contained-by-to-tctopic"/></xsl:variable>
          <xsl:variable name="superset-of-task"><xsl:call-template name="compare-contained-by-to-task"/></xsl:variable>
          <xsl:variable name="basetopic-subset">
            <xsl:if test="$superset-of-basetopic='superset'">
              <xsl:text>Everything in Base topic, plus: </xsl:text>
              <xsl:call-template name="get-model-subset">
                <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contained-by[contains(doctypes,'Base topic')]/model"/></xsl:with-param>
                <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
              </xsl:call-template>
            </xsl:if>
          </xsl:variable>
          <xsl:variable name="tctopic-subset">
            <xsl:if test="$superset-of-tctopic='superset'">
              <xsl:text>Everything in Topic (technical content), plus: </xsl:text>
              <xsl:call-template name="get-model-subset">
                <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contained-by[contains(doctypes,'Topic (technical content)')]/model"/></xsl:with-param>
                <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
              </xsl:call-template>
            </xsl:if>
          </xsl:variable>
          <xsl:variable name="task-subset">
            <xsl:if test="$superset-of-task='superset'">
              <xsl:text>Everything in Task, plus: </xsl:text>
              <xsl:call-template name="get-model-subset">
                <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contained-by[contains(doctypes,'Task')]/model"/></xsl:with-param>
                <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
              </xsl:call-template>
            </xsl:if>
          </xsl:variable>
          <strow>
            <stentry><xsl:value-of select="doctypes"/></stentry>
            <stentry>
              <xsl:choose>
                <xsl:when test="$superset-of-task='superset' and string-length($task-subset) &lt; string-length(model)">
                  <xsl:apply-templates select="$task-subset" mode="content-in-appendix-tables">
                    <xsl:with-param name="package" select="$package"/>
                    <xsl:with-param name="package-shortname" select="$package-shortname"/>
                    <xsl:with-param name="onletter" select="$onletter"/>
                  </xsl:apply-templates>
                </xsl:when>
                <xsl:when test="$superset-of-tctopic='superset' and string-length($tctopic-subset) &lt; string-length(model)">
                  <xsl:apply-templates select="$tctopic-subset" mode="content-in-appendix-tables">
                    <xsl:with-param name="package" select="$package"/>
                    <xsl:with-param name="package-shortname" select="$package-shortname"/>
                    <xsl:with-param name="onletter" select="$onletter"/>
                  </xsl:apply-templates>
                </xsl:when>
                <xsl:when test="$superset-of-basetopic='superset' and string-length($basetopic-subset) &lt; string-length(model)">
                  <xsl:apply-templates select="$basetopic-subset" mode="content-in-appendix-tables">
                    <xsl:with-param name="package" select="$package"/>
                    <xsl:with-param name="package-shortname" select="$package-shortname"/>
                    <xsl:with-param name="onletter" select="$onletter"/>
                  </xsl:apply-templates>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:apply-templates select="(model/*|model/text())" mode="content-in-appendix-tables">
                    <xsl:with-param name="package" select="$package"/>
                    <xsl:with-param name="package-shortname" select="$package-shortname"/>
                    <xsl:with-param name="onletter" select="$onletter"/>
                  </xsl:apply-templates>
                </xsl:otherwise>
              </xsl:choose>
            </stentry>
          </strow>
        </xsl:for-each>

        <!-- Other topic types -->
        <xsl:for-each select="contained-by[not(contains(doctypes,'Base topic') or contains(doctypes,'Base map'))]
                                          [not(contains(doctypes,'Topic (technical content)') or contains(doctypes,'Map (technical content)'))]
                                          [not(contains(doctypes,'Classify map') or contains(doctypes,'Bookmap') or 
                                               contains(doctypes,'Subject scheme') or contains(doctypes,'Learning bookmap') or 
                                               contains(doctypes,'Learning group map') or contains(doctypes,'Learning object map') or
                                               contains(doctypes,'Learning map'))]
                                          [not(contains(doctypes,'Task') or contains(doctypes,'General task') or
                                               contains(doctypes,'Concept') or contains(doctypes,'Reference') or
                                               contains(doctypes,'Ditabase') or contains(doctypes,'Glossary'))]
                                          [not(contains(doctypes,'Machinery task') or contains(doctypes,'Troubleshooting'))]">
          <xsl:variable name="superset-of-basetopic"><xsl:call-template name="compare-contained-by-to-basetopic"/></xsl:variable>
          <xsl:variable name="superset-of-tctopic"><xsl:call-template name="compare-contained-by-to-tctopic"/></xsl:variable>
          <xsl:variable name="basetopic-subset">
            <xsl:if test="$superset-of-basetopic='superset'">
              <xsl:text>Everything in Base topic, plus: </xsl:text>
              <xsl:call-template name="get-model-subset">
                <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contained-by[contains(doctypes,'Base topic')]/model"/></xsl:with-param>
                <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
              </xsl:call-template>
            </xsl:if>
          </xsl:variable>
          <xsl:variable name="tctopic-subset">
            <xsl:if test="$superset-of-tctopic='superset'">
              <xsl:text>Everything in Topic (technical content), plus: </xsl:text>
              <xsl:call-template name="get-model-subset">
                <xsl:with-param name="basemodel" as="element()"><xsl:copy-of select="../contained-by[contains(doctypes,'Topic (technical content)')]/model"/></xsl:with-param>
                <xsl:with-param name="newmodel" as="element()"><xsl:copy-of select="model"/></xsl:with-param>
              </xsl:call-template>
            </xsl:if>
          </xsl:variable>
          <strow>
            <stentry><xsl:value-of select="doctypes"/></stentry>
            <stentry>
              <xsl:choose>
                <xsl:when test="$superset-of-tctopic='superset' and string-length($tctopic-subset) &lt; string-length(model)">
                  <xsl:apply-templates select="$tctopic-subset" mode="content-in-appendix-tables">
                    <xsl:with-param name="package" select="$package"/>
                    <xsl:with-param name="package-shortname" select="$package-shortname"/>
                    <xsl:with-param name="onletter" select="$onletter"/>
                  </xsl:apply-templates>
                </xsl:when>
                <xsl:when test="$superset-of-basetopic='superset' and string-length($basetopic-subset) &lt; string-length(model)">
                  <xsl:apply-templates select="$basetopic-subset" mode="content-in-appendix-tables">
                    <xsl:with-param name="package" select="$package"/>
                    <xsl:with-param name="package-shortname" select="$package-shortname"/>
                    <xsl:with-param name="onletter" select="$onletter"/>
                  </xsl:apply-templates>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:apply-templates select="(model/*|model/text())" mode="content-in-appendix-tables">
                    <xsl:with-param name="package" select="$package"/>
                    <xsl:with-param name="package-shortname" select="$package-shortname"/>
                    <xsl:with-param name="onletter" select="$onletter"/>
                  </xsl:apply-templates>
                </xsl:otherwise>
              </xsl:choose>
            </stentry>
          </strow>
        </xsl:for-each>
      </simpletable>
    </section>
  </xsl:template>

  <xsl:template name="get-model-subset">
    <xsl:param name="basemodel" as="element()"/>
    <xsl:param name="newmodel" as="element()"/>
    <xsl:param name="separator">, </xsl:param>
    <xsl:variable name="collect-subset" as="element()">
      <e>
        <xsl:for-each select="$newmodel//xref">
          <xsl:if test="not($basemodel//xref[@keyref=current()/@keyref])"><xsl:copy-of select="."/></xsl:if>
        </xsl:for-each>
      </e>
    </xsl:variable>
    <xsl:for-each select="$collect-subset//xref">
      <xsl:copy-of select="."/>
      <xsl:if test="not(position()=last())"><xsl:value-of select="$separator"/></xsl:if>
    </xsl:for-each>
  </xsl:template>

  <xsl:template name="compare-contained-by-to-basetopic">
    <xsl:variable name="check-basetopic">
      <xsl:choose>
        <xsl:when test="contains(doctypes,'Base topic')">no</xsl:when>
        <xsl:when test="../contained-by[contains(doctypes,'Base topic')]">yes</xsl:when>
        <xsl:otherwise>no</xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
    <xsl:variable name="superset-of-basetopic">
      <xsl:if test="$check-basetopic='yes'">
        <xsl:call-template name="is-superset-of-base">
          <xsl:with-param name="basemodel" as="element()">
            <xsl:copy-of select="../contained-by[contains(doctypes,'Base topic')]/model"/>
          </xsl:with-param>
          <xsl:with-param name="newmodel" as="element()">
            <xsl:copy-of select="model"/>
          </xsl:with-param>
        </xsl:call-template>
      </xsl:if>
    </xsl:variable>
    <xsl:if test="$superset-of-basetopic='yes'">superset</xsl:if>
  </xsl:template>

  <xsl:template name="compare-contains-to-basetopic">
    <xsl:variable name="check-basetopic">
      <xsl:choose>
        <xsl:when test="contains(doctypes,'Base topic')">no</xsl:when>
        <xsl:when test="../contains[contains(doctypes,'Base topic')]">yes</xsl:when>
        <xsl:otherwise>no</xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
    <xsl:variable name="superset-of-basetopic">
      <xsl:if test="$check-basetopic='yes'">
        <xsl:call-template name="is-superset-of-base">
          <xsl:with-param name="basemodel" as="element()">
            <xsl:copy-of select="../contains[contains(doctypes,'Base topic')]/model"/>
          </xsl:with-param>
          <xsl:with-param name="newmodel" as="element()">
            <xsl:copy-of select="model"/>
          </xsl:with-param>
        </xsl:call-template>
      </xsl:if>
    </xsl:variable>
    <xsl:if test="$superset-of-basetopic='yes'">superset</xsl:if>
  </xsl:template>

  <xsl:template name="compare-contained-by-to-basemap">
    <xsl:variable name="check-basemap">
      <xsl:choose>
        <xsl:when test="contains(doctypes,'Base map')">no</xsl:when>
        <xsl:when test="not(contains(doctypes,'map') or contains(doctypes,'Map') or contains(doctypes,'scheme'))">no</xsl:when>
        <xsl:when test="../contained-by[contains(doctypes,'Base map')]">yes</xsl:when>
        <xsl:otherwise>no</xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
    <xsl:variable name="superset-of-basemap">
      <xsl:if test="$check-basemap='yes'">
        <xsl:call-template name="is-superset-of-base">
          <xsl:with-param name="basemodel" as="element()">
            <xsl:copy-of select="../contained-by[contains(doctypes,'Base map')]/model"/>
          </xsl:with-param>
          <xsl:with-param name="newmodel" as="element()">
            <xsl:copy-of select="model"/>
          </xsl:with-param>
        </xsl:call-template>
      </xsl:if>
    </xsl:variable>
    <xsl:if test="$superset-of-basemap='yes'">superset</xsl:if>
  </xsl:template>

  <xsl:template name="compare-contains-to-basemap">
    <xsl:variable name="check-basemap">
      <xsl:choose>
        <xsl:when test="contains(doctypes,'Base map')">no</xsl:when>
        <xsl:when test="not(contains(doctypes,'map') or contains(doctypes,'Map') or contains(doctypes,'scheme'))">no</xsl:when>
        <xsl:when test="../contains[contains(doctypes,'Base map')]">yes</xsl:when>
        <xsl:otherwise>no</xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
    <xsl:variable name="superset-of-basemap">
      <xsl:if test="$check-basemap='yes'">
        <xsl:call-template name="is-superset-of-base">
          <xsl:with-param name="basemodel" as="element()">
            <xsl:copy-of select="../contains[contains(doctypes,'Base map')]/model"/>
          </xsl:with-param>
          <xsl:with-param name="newmodel" as="element()">
            <xsl:copy-of select="model"/>
          </xsl:with-param>
        </xsl:call-template>
      </xsl:if>
    </xsl:variable>
    <xsl:if test="$superset-of-basemap='yes'">superset</xsl:if>
  </xsl:template>

  <xsl:template name="compare-contained-by-to-tctopic">
    <xsl:variable name="check-tctopic">
      <xsl:choose>
        <xsl:when test="contains(doctypes,'Topic (technical content)') or contains(doctypes,'Base topic')">no</xsl:when>
        <xsl:when test="../contained-by[contains(doctypes,'Topic (technical content)')]">yes</xsl:when>
        <xsl:otherwise>no</xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
    <xsl:variable name="superset-of-tctopic">
      <xsl:if test="$check-tctopic='yes'">
        <xsl:call-template name="is-superset-of-base">
          <xsl:with-param name="basemodel" as="element()">
            <xsl:copy-of select="../contained-by[contains(doctypes,'Topic (technical content)')]/model"/>
          </xsl:with-param>
          <xsl:with-param name="newmodel" as="element()">
            <xsl:copy-of select="model"/>
          </xsl:with-param>
        </xsl:call-template>
      </xsl:if>
    </xsl:variable>
    <xsl:if test="$superset-of-tctopic='yes'">superset</xsl:if>
  </xsl:template>

  <xsl:template name="compare-contains-to-tctopic">
    <xsl:variable name="check-tctopic">
      <xsl:choose>
        <xsl:when test="contains(doctypes,'Topic (technical content)') or contains(doctypes,'Base topic')">no</xsl:when>
        <xsl:when test="../contains[contains(doctypes,'Topic (technical content)')]">yes</xsl:when>
        <xsl:otherwise>no</xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
    <xsl:variable name="superset-of-tctopic">
      <xsl:if test="$check-tctopic='yes'">
        <xsl:call-template name="is-superset-of-base">
          <xsl:with-param name="basemodel" as="element()">
            <xsl:copy-of select="../contains[contains(doctypes,'Topic (technical content)')]/model"/>
          </xsl:with-param>
          <xsl:with-param name="newmodel" as="element()">
            <xsl:copy-of select="model"/>
          </xsl:with-param>
        </xsl:call-template>
      </xsl:if>
    </xsl:variable>
    <xsl:if test="$superset-of-tctopic='yes'">superset</xsl:if>
  </xsl:template>

  <xsl:template name="compare-contained-by-to-tcmap">
    <xsl:variable name="check-tcmap">
      <xsl:choose>
        <xsl:when test="contains(doctypes,'Map (technical content)') or contains(doctypes,'Base map')">no</xsl:when>
        <xsl:when test="not(contains(doctypes,'map') or contains(doctypes,'Map') or contains(doctypes,'scheme'))">no</xsl:when>
        <xsl:when test="../contained-by[contains(doctypes,'Map (technical content)')]">yes</xsl:when>
        <xsl:otherwise>no</xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
    <xsl:variable name="superset-of-tcmap">
      <xsl:if test="$check-tcmap='yes'">
        <xsl:call-template name="is-superset-of-base">
          <xsl:with-param name="basemodel" as="element()">
            <xsl:copy-of select="../contained-by[contains(doctypes,'Map (technical content)')]/model"/>
          </xsl:with-param>
          <xsl:with-param name="newmodel" as="element()">
            <xsl:copy-of select="model"/>
          </xsl:with-param>
        </xsl:call-template>
      </xsl:if>
    </xsl:variable>
    <xsl:if test="$superset-of-tcmap='yes'">superset</xsl:if>
  </xsl:template>

  <xsl:template name="compare-contains-to-tcmap">
    <xsl:variable name="check-tcmap">
      <xsl:choose>
        <xsl:when test="contains(doctypes,'Map (technical content)') or contains(doctypes,'Base map')">no</xsl:when>
        <xsl:when test="not(contains(doctypes,'map') or contains(doctypes,'Map') or contains(doctypes,'scheme'))">no</xsl:when>
        <xsl:when test="../contains[contains(doctypes,'Map (technical content)')]">yes</xsl:when>
        <xsl:otherwise>no</xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
    <xsl:variable name="superset-of-tcmap">
      <xsl:if test="$check-tcmap='yes'">
        <xsl:call-template name="is-superset-of-base">
          <xsl:with-param name="basemodel" as="element()">
            <xsl:copy-of select="../contains[contains(doctypes,'Map (technical content)')]/model"/>
          </xsl:with-param>
          <xsl:with-param name="newmodel" as="element()">
            <xsl:copy-of select="model"/>
          </xsl:with-param>
        </xsl:call-template>
      </xsl:if>
    </xsl:variable>
    <xsl:if test="$superset-of-tcmap='yes'">superset</xsl:if>
  </xsl:template>

  <xsl:template name="compare-contained-by-to-task">
    <xsl:variable name="check-tasktopic">
      <xsl:if test="contains(doctypes,'Troubleshooting') or contains(doctypes,'Machinery task')">
        <xsl:choose>
          <xsl:when test="contains(doctypes,'Task')">no</xsl:when>
          <xsl:when test="../contained-by[contains(doctypes,'Task')]">yes</xsl:when>
          <xsl:otherwise>no</xsl:otherwise>
        </xsl:choose>
      </xsl:if>
    </xsl:variable>
    <xsl:variable name="superset-of-task">
      <xsl:if test="$check-tasktopic='yes'">
        <xsl:call-template name="is-superset-of-base">
          <xsl:with-param name="basemodel" as="element()">
            <xsl:copy-of select="../contained-by[contains(doctypes,'Task')]/model"/>
          </xsl:with-param>
          <xsl:with-param name="newmodel" as="element()">
            <xsl:copy-of select="model"/>
          </xsl:with-param>
        </xsl:call-template>
      </xsl:if>
    </xsl:variable>
    <xsl:if test="$superset-of-task='yes'">superset</xsl:if>
  </xsl:template>

  <xsl:template name="compare-contains-to-task">
    <xsl:variable name="check-tasktopic">
      <xsl:if test="contains(doctypes,'Troubleshooting') or contains(doctypes,'Machinery task')">
        <xsl:choose>
          <xsl:when test="contains(doctypes,'Task')">no</xsl:when>
          <xsl:when test="../contains[contains(doctypes,'Task')]">yes</xsl:when>
          <xsl:otherwise>no</xsl:otherwise>
        </xsl:choose>
      </xsl:if>
    </xsl:variable>
    <xsl:variable name="superset-of-task">
      <xsl:if test="$check-tasktopic='yes'">
        <xsl:call-template name="is-superset-of-base">
          <xsl:with-param name="basemodel" as="element()">
            <xsl:copy-of select="../contains[contains(doctypes,'Task')]/model"/>
          </xsl:with-param>
          <xsl:with-param name="newmodel" as="element()">
            <xsl:copy-of select="model"/>
          </xsl:with-param>
        </xsl:call-template>
      </xsl:if>
    </xsl:variable>
    <xsl:if test="$superset-of-task='yes'">superset</xsl:if>
  </xsl:template>

  <xsl:template match="contains|contained-by" mode="content-in-appendix-tables">
    <xsl:param name="package">base</xsl:param>
    <xsl:param name="package-shortname">base</xsl:param>
    <xsl:param name="onletter" select="substring(@name,1,1)"/>
    <xsl:apply-templates select="@*|*|text()" mode="content-in-appendix-tables">
      <xsl:with-param name="package" select="$package"/>
      <xsl:with-param name="package-shortname" select="$package-shortname"/>
      <xsl:with-param name="onletter" select="$onletter"/>
    </xsl:apply-templates>
  </xsl:template>
  <xsl:template match="*|text()|@*" mode="content-in-appendix-tables">
    <xsl:param name="package">base</xsl:param>
    <xsl:param name="package-shortname">base</xsl:param>
    <xsl:param name="onletter" select="substring(@name,1,1)"/>
    <xsl:copy>
      <xsl:apply-templates select="@*|*|text()" mode="content-in-appendix-tables">
        <xsl:with-param name="package" select="$package"/>
        <xsl:with-param name="package-shortname" select="$package-shortname"/>
        <xsl:with-param name="onletter" select="$onletter"/>
      </xsl:apply-templates>
    </xsl:copy>
  </xsl:template>
  <xsl:template match="xref" mode="content-in-appendix-tables">
    <xsl:param name="package">base</xsl:param>
    <xsl:param name="package-shortname">base</xsl:param>
    <xsl:param name="onletter" select="substring(@name,1,1)"/>
    <xsl:param name="thisletter" select="substring(@keyref,1,1)"/>
    <!-- In appendix, on xref, take @keyref and swap to href -->
    <xref type="section">
      <xsl:attribute name="href">
        <xsl:if test="$onletter!=$thisletter">
          <!-- Redirect to proper file -->
          <xsl:value-of select="concat($appendix-prefix,$package-shortname,$thisletter,'.dita')"/>
        </xsl:if>
        <xsl:value-of select="concat('#',$appendix-prefix,$package-shortname,$thisletter)"/>
        <xsl:text>/</xsl:text>
        <xsl:value-of select="@keyref"/>
      </xsl:attribute>
      <xsl:apply-templates select="*|text()" mode="content-in-appendix-tables"/>
      <desc></desc>
    </xref>
  </xsl:template>

</xsl:stylesheet>
