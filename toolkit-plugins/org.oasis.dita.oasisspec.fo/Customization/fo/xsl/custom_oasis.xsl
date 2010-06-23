<?xml version='1.0'?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:fo="http://www.w3.org/1999/XSL/Format" xmlns:rx="http://www.renderx.com/XSL/Extensions"
  xmlns:dita2xslfo="http://dita-ot.sourceforge.net/ns/200910/dita2xslfo"
  xmlns:exsl="http://exslt.org/common" xmlns:exslf="http://exslt.org/functions"
  xmlns:opentopic-func="http://www.idiominc.com/opentopic/exsl/function"
  extension-element-prefixes="exsl" exclude-result-prefixes="opentopic-func exslf exsl dita2xslfo"
  version="1.1">
  <!-- The following attribute sets define they presentation of content on the footer. The attribute set name corresponds to the outputclass value in the oasis cover topic. The OASIS cover topic is any topic referenced from the map with @otherprops="oasis-cover". -->
  <xsl:attribute-set name="oasis-head">
    <xsl:attribute name="color">#66116D</xsl:attribute>
    <xsl:attribute name="font-family">Arial, Helvetica, sans-serif</xsl:attribute>
    <xsl:attribute name="font-weight">bold</xsl:attribute>
    <xsl:attribute name="keep-with-next">always</xsl:attribute>
  </xsl:attribute-set>
  <xsl:attribute-set name="oasis-h2">
    <xsl:attribute name="font-size">18pt</xsl:attribute>
    <xsl:attribute name="color">#66116D</xsl:attribute>
  </xsl:attribute-set>
  <xsl:attribute-set name="cover_category_label">
    <xsl:attribute name="text-align">left</xsl:attribute>
    <xsl:attribute name="font-size">12pt</xsl:attribute>
  </xsl:attribute-set>
  <xsl:attribute-set name="cover_category_body">
    <xsl:attribute name="font-family">Arial, Helvetica, sans-serif</xsl:attribute>
    <xsl:attribute name="text-align">left</xsl:attribute>
    <xsl:attribute name="margin-left">.5in</xsl:attribute>
    <xsl:attribute name="font-style">normal</xsl:attribute>
  </xsl:attribute-set>
  <xsl:include href="custom_oasis_toc.xsl"/>
  <!-- The following variables store content captured in the oasis cover topic in data elements. the variable names correspond to the type attributes of the data elements in the oasis cover topic. -->
  <xsl:variable name="hwDocumentTitle">
    <xsl:value-of select="/*/@title"/>
  </xsl:variable>
  <xsl:variable name="short-name">
    <xsl:value-of
      select="//*[contains(@otherprops, 'oasis-cover')]//data[contains(@type, 'short-name')]"/>
  </xsl:variable>
  <xsl:variable name="copyright-year">
    <xsl:value-of
      select="//*[contains(@otherprops, 'oasis-cover')]//data[contains(@type, 'copyright-year')]"/>
  </xsl:variable>
  <xsl:variable name="oasis-date">
    <xsl:value-of
      select="//*[contains(@otherprops, 'oasis-cover')]//dlentry[contains(@outputclass, 'oasis-date')]/dt"
    />
  </xsl:variable>
  <!-- The following template escapes default handling of the oasis cover topic, which removes it from the output document  -->
  <xsl:template
    match="*[contains(@class, ' topic/topic ') and contains(@otherprops, 'oasis-cover')]">
    <xsl:comment>s.park: caught cover topic</xsl:comment>
  </xsl:template>
  <xsl:template match="*[contains(@class, ' bookmap/bookmeta ')]">
    <fo:block-container xsl:use-attribute-sets="__frontmatter__owner__container">
      <fo:block>
        <xsl:apply-templates/>
      </fo:block>
    </fo:block-container>
  </xsl:template>
  <xsl:template match="*[contains(@class, ' bookmap/bookowner ')]">
    <fo:block xsl:use-attribute-sets="publisher">
      <xsl:apply-templates/>
    </fo:block>
  </xsl:template>
  <xsl:template match="*[contains(@class, 'topic/author')]">
    <fo:block xsl:use-attribute-sets="author">
      <xsl:apply-templates/>
    </fo:block>
  </xsl:template>
  <xsl:template match="*[contains(@class, 'bookmap/copyrlast ')]">
    <fo:block xsl:use-attribute-sets="copyright"> </fo:block>
  </xsl:template>
  <!-- The following template overrides the entire front matter (cover) handling. Whatever is within this template will appear first in the document using the front-matter page sequence. You must have an internet connection to grab the OASIS logo. -->
  <xsl:template name="createFrontMatter">
    <fo:page-sequence master-reference="front-matter" format="1"
      xsl:use-attribute-sets="__force__page__count">
      <xsl:call-template name="insertFrontMatterStaticContents"/>
      <fo:flow flow-name="xsl-region-body">
        <xsl:comment>!!!!!COVER GOES HERE!!!!!</xsl:comment>
        <fo:table width="100%">
          <fo:table-body>
            <fo:table-row border-top-color="black" border-top-style="solid" border-top-width="thin">
              <fo:table-cell padding-top=".25in" padding-bottom=".25in">
                <fo:block>
                  <fo:external-graphic src="url(http://docs.oasis-open.org/templates/OASISLogo.jpg)"
                  />
                </fo:block>
              </fo:table-cell>
            </fo:table-row>
          </fo:table-body>
        </fo:table>
        <!-- Main document title -->
        <fo:block xsl:use-attribute-sets="oasis-head" text-align="left" font-size="24pt"
          margin-bottom=".25in">
          <xsl:value-of select="$hwDocumentTitle"/>
        </fo:block>
        <!-- Grab each dlentry (in document order) in the oasis topic and create the titled sections; process all subnodes using default templates -->
        <xsl:for-each select="//topic[contains(@otherprops, 'oasis-cover')]//dlentry">
          <!-- Determine whether the desired output is a h2 section (oasis version and date), a general entry, or the notices section-->
          <xsl:choose>
            <!-- when it is an h2 section (version or date)... -->
            <xsl:when test="contains(@outputclass, 'oasis-h2')">
              <fo:block xsl:use-attribute-sets="cover_category_label oasis-head oasis-h2">
                <xsl:apply-templates select="descendant-or-self::dt"/>
              </fo:block>
              <fo:block xsl:use-attribute-sets="cover_category_body">
                <xsl:apply-templates select="descendant-or-self::dd"/>
              </fo:block>
            </xsl:when>
            <!-- General entry and the notices section are handled similarly ... -->
            <xsl:otherwise>
              <fo:block xsl:use-attribute-sets="cover_category_label oasis-head">
                <!-- ... but notices must start on a new page. -->
                <xsl:if test="contains(@outputclass, 'oasis-notices')">
                  <xsl:attribute name="break-before">page</xsl:attribute>
                </xsl:if>
                <xsl:apply-templates select="descendant-or-self::dt"/>
              </fo:block>
              <fo:block xsl:use-attribute-sets="cover_category_body">
                <xsl:apply-templates select="descendant-or-self::dd"/>
              </fo:block>
            </xsl:otherwise>
          </xsl:choose>
        </xsl:for-each>
      </fo:flow>
    </fo:page-sequence>
  </xsl:template>

  <!-- All pages use a new footer template called "defaultFooter" -->
  <xsl:template name="defaultFooter">
    <fo:block margin-left=".5in" margin-right=".5in" margin-bottom="0in">
      <fo:table width="100%">
        <fo:table-column/>
        <fo:table-column/>
        <fo:table-body>
          <fo:table-row height=".2in">
            <fo:table-cell>
              <!-- abbreviated document name -->
              <fo:block xsl:use-attribute-sets="__body__even__footer">
                <xsl:value-of select="$short-name"/>
              </fo:block>
            </fo:table-cell>
            <fo:table-cell>
              <!-- approval date -->
              <fo:block xsl:use-attribute-sets="__body__even__footer" text-align="right">
                <xsl:value-of select="$oasis-date"/>
              </fo:block>
            </fo:table-cell>
          </fo:table-row>
          <fo:table-row height=".2in">
            <!-- copyright statement -->
            <fo:table-cell>
              <fo:block xsl:use-attribute-sets="__body__even__footer">Copyright © OASIS Open
                  <xsl:value-of select="$copyright-year"/>. All Rights Reserved.</fo:block>
            </fo:table-cell>
            <fo:table-cell>
              <!-- page number; the "__fo__root" attribute set passes an id of value "fo-root-do-not-change, which makes time travel possible. -->
              <fo:block xsl:use-attribute-sets="__body__even__footer" text-align="right">
                <fo:inline>
                  <xsl:text>Page </xsl:text>
                  <fo:page-number/>
                  <xsl:text> of </xsl:text>
                  <rx:page-number-citation-last ref-id="fo-root-do-not-change"/>
                </fo:inline>
              </fo:block>
            </fo:table-cell>
          </fo:table-row>
        </fo:table-body>
      </fo:table>
    </fo:block>
  </xsl:template>
  <!-- Each type of page has a call-template to fetch the appropriate footer. OASIS calls for the same footer on each page (other than the cover). Rather than duplicate one footer definition in all page types footer templates, I created one defaultFooter and call it from each of the page-type-specific templates. I left the original call-template to ease in re-engineering in the future. -->
  <xsl:template name="insertBodyEvenFooter">
    <fo:static-content flow-name="even-body-footer">
      <!--<xsl:call-template name="evenFooter"/>-->
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>
  <xsl:template name="insertIndexEvenFooter">
    <fo:static-content flow-name="even-index-footer">
      <!--<xsl:call-template name="evenFooter"/>-->
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>
  <xsl:template name="insertBodyOddFooter">
    <fo:static-content flow-name="odd-body-footer">
      <!--<xsl:call-template name="oddFooter"/>-->
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>
  <xsl:template name="insertIndexOddFooter">
    <fo:static-content flow-name="odd-index-footer">
      <!--<xsl:call-template name="oddFooter"/>-->
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>
  <xsl:template name="insertIndexFirstFooter">
    <fo:static-content flow-name="first-index-footer">
      <!--<xsl:call-template name="oddFooter"/>-->
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>
  <xsl:template name="insertTocOddHeader">
    <fo:static-content flow-name="odd-toc-header">
      <fo:block xsl:use-attribute-sets="__toc__odd__header">
        <xsl:call-template name="insertVariable">
          <xsl:with-param name="theVariableID" select="'Toc odd header'"/>
          <xsl:with-param name="theParameters">
            <prodname>
              <xsl:value-of select="$productName"/>
            </prodname>
            <pagenum>
              <fo:inline xsl:use-attribute-sets="__toc__odd__header__pagenum">
                <fo:page-number/>
              </fo:inline>
            </pagenum>
          </xsl:with-param>
        </xsl:call-template>
        <xsl:value-of select="$hwDocumentTitle"/>
      </fo:block>
    </fo:static-content>
  </xsl:template>
  <xsl:template name="insertTocOddFooter">
    <fo:static-content flow-name="odd-toc-footer">
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>
  <xsl:template name="insertTocEvenFooter">
    <fo:static-content flow-name="even-toc-footer">
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>
  <xsl:template name="insertPrefaceOddFooter">
    <fo:static-content flow-name="odd-body-footer">
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>
  <xsl:template name="insertPrefaceEvenFooter">
    <fo:static-content flow-name="even-body-footer">
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>
  <xsl:template name="insertFrontMatterLastFooter">
    <fo:static-content flow-name="last-frontmatter-footer">
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>
  <xsl:template name="insertFrontMatterOddFooter">
    <fo:static-content flow-name="odd-frontmatter-footer">
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>
  <xsl:template name="insertFrontMatterEvenFooter">
    <fo:static-content flow-name="even-frontmatter-footer">
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>
  <!-- The following block overrides commons.xsl, to ensure that TOC page number references to section titles are rendered; not currently in use. -->
  <!--<xsl:template match="*[contains(@class,' topic/section ')]/*[contains(@class,' topic/title ')]">
    <fo:block xsl:use-attribute-sets="section.title" id="{@id}">
      <fo:inline id="{concat('_OPENTOPIC_TOC_PROCESSING_', generate-id(..))}"/>
      <xsl:call-template name="getTitle"/>
    </fo:block>
    </xsl:template>-->
  <!-- the following overrides commons.xsl to ignore oasis cover and topics with @outputclass="appendix" (appendix topics will be handled separately) -->
  <xsl:template match="*[not(contains(@otherprops, 'oasis-cover')) ]" mode="processTopicTitle">
    <xsl:variable name="level">
      <!-- Though the context node is not an appendix, it may be the descendant of one -->
      <xsl:choose>
        <!-- This is changining::If I'm a descendant of an appendix, subtract one from the count to account for the fact that all level 1 appendices are nested in a container (in "topicgroup" style). From now on, anything that looks for $level will see the adjusted appendix level and the uneffected topic heading level. -->
        <xsl:when test="ancestor::*[contains(@outputclass, 'appendix')]">
          <xsl:value-of select="count(ancestor::*[contains(@class,' topic/topic ')])"/>
          <!--<xsl:value-of select="count(ancestor::*[contains(@class,' topic/topic ')])"/>-->
        </xsl:when>
        <!-- If there is no appendix in my blood line, count all of my ancestor topics -->
        <xsl:otherwise>
          <xsl:value-of select="count(ancestor::*[contains(@class,' topic/topic ')])"/>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
    <xsl:variable name="attrSet1">
      <xsl:call-template name="createTopicAttrsName">
        <xsl:with-param name="theCounter" select="$level"/>
      </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="attrSet2" select="concat($attrSet1, '__content')"/>
    <fo:block id="{@id}">
      <!-- If the topic which contains my topic contains "appendix" outputclass, then I should be treated as a hevel 1 appendix, even though my nesting order makes me a level 2. oasis rules require that each appendix start on a new page -->
      <!--<xsl:if test="../parent::*[contains(@outputclass, 'appendix')]">
        <xsl:attribute name="break-before">page</xsl:attribute>
      </xsl:if>-->
      <xsl:call-template name="processAttrSetReflection">
        <xsl:with-param name="attrSet" select="$attrSet1"/>
        <xsl:with-param name="path" select="'../../cfg/fo/attrs/commons-attr.xsl'"/>
      </xsl:call-template>
      <fo:block>
        <!-- s.park: added here; removed from a preceding fo:inline -->
        <xsl:attribute name="id">
          <xsl:value-of select="parent::node()/@id"/>
        </xsl:attribute>
        <!-- If I'm the title of the appendix topic container, make me disappear. -->
        <!--<xsl:if test="parent::*[contains(@outputclass, 'appendix')]">
          <!-\-<xsl:attribute name="color">#66116D</xsl:attribute>
          <xsl:attribute name="font-family">Arial, Helvetica, sans-serif</xsl:attribute>
          <xsl:attribute name="font-weight">bold</xsl:attribute>
          <xsl:attribute name="font-size">20pt</xsl:attribute>-\->
          <xsl:attribute name="keep-with-next">auto</xsl:attribute>
          <xsl:attribute name="color">white</xsl:attribute>
          <xsl:attribute name="font-family">Arial, Helvetica, sans-serif</xsl:attribute>
          <xsl:attribute name="font-size">0pt</xsl:attribute>
        </xsl:if>-->
        <xsl:call-template name="processAttrSetReflection">
          <xsl:with-param name="attrSet" select="$attrSet2"/>
          <xsl:with-param name="path" select="'../../cfg/fo/attrs/commons-attr.xsl'"/>
        </xsl:call-template>
        <!-- s.park May 18 2010: moving to the block containing the title
          <fo:inline id="{parent::node()/@id}"/>-->
        <fo:inline id="{concat('_OPENTOPIC_TOC_PROCESSING_', generate-id(..))}"/>
        <!-- added by William on 2009-07-02 for indexterm bug:2815485 start-->
        <xsl:call-template name="pullPrologIndexTerms"/>
        <!-- added by William on 2009-07-02 for indexterm bug:2815485 end-->
        <xsl:call-template name="getTitle"/>
      </fo:block>
    </fo:block>
    <!--<xsl:if test="$level = 0">
      <!-\- s.park: relevant only if using @outputclass='appendix' -\->
      <fo:block font-size="18pt" color="#66116D">
        <fo:marker marker-class-name="current-header">
          <xsl:call-template name="getTitle"/>
        </fo:marker>
        <xsl:comment>s.park; this is the appendix container</xsl:comment>
      </fo:block>
    </xsl:if>-->
    <xsl:if test="$level = 1">
      <!-- s.park: add choose to intercept appendix -->
      <xsl:choose>
        <xsl:when test="ancestor-or-self::*[contains(@outputclass, 'appendix')]">
          <!--<fo:block>
            <fo:marker marker-class-name="current-header">
              <xsl:call-template name="getTitle"/>
            </fo:marker>
            <xsl:comment>s.park; this is level1 appendix</xsl:comment>
            </fo:block>-->
          <fo:block>
            <fo:marker marker-class-name="current-header">
              <xsl:call-template name="getTitle"/>
            </fo:marker>
          </fo:block>
        </xsl:when>
        <xsl:otherwise>
          <fo:block>
            <fo:marker marker-class-name="current-header">
              <xsl:call-template name="getTitle"/>
            </fo:marker>
          </fo:block>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:if>
    <xsl:if test="$level = 2">
      <!-- Jan06-2010 Suite: adding keep-with-next to avoid widowed headings.-->
      <xsl:choose>
        <xsl:when test="ancestor-or-self::*[contains(@outputclass, 'appendix')]">
          <!--<fo:block keep-with-next="always">
            <fo:marker marker-class-name="current-h2">
              <xsl:call-template name="getTitle"/>
            </fo:marker>
            <fo:block>
              <xsl:comment>s.park; this is level2 appendix</xsl:comment>
            </fo:block>
            </fo:block>-->
          <fo:block keep-with-next="always">
            <fo:marker marker-class-name="current-h2">
              <xsl:call-template name="getTitle"/>
            </fo:marker>
          </fo:block>
        </xsl:when>
        <xsl:otherwise>
          <fo:block keep-with-next="always">
            <fo:marker marker-class-name="current-h2">
              <xsl:call-template name="getTitle"/>
            </fo:marker>
          </fo:block>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:if>
  </xsl:template>
  <!-- s.park 13 May 2010: added for numbering 
  original: http://tech.groups.yahoo.com/group/dita-users/message/6084-->
  <!--
    Maximum level to which Topic titles are numbered.
    See "getTitleNumber" template below
  -->
  <xsl:variable name="topicTitle.numLevel">8</xsl:variable>
  <!-- getTitle template override. See demo\fo\xsl\fo\commons.xsl -->
  <xsl:template name="getTitle">
    <!-- get fully-processed title content
    by whatever mechanism -->
    <xsl:variable name="titleNumber">
      <!-- Add title numbers to topic titles ONLY (section titles are ignored) -->
      <!-- Dont look at titles if thier parent topic is the oasis cover -->
      <xsl:if
        test="parent::*[         
        contains(@class,'topic/topic')  and 
        not(contains(@otherprops, 'oasis-cover'))]">
        <!-- Then, conditionally call a template depending on whether you have appendix in your blood -->
        <xsl:choose>
          <!-- When you are of appendix blood, call "getAppendixNumber"  -->
          <xsl:when
            test="ancestor::*[             
            contains(@class,'topic/topic') and             
            contains(@outputclass, 'appendix')]">
            <!--<xsl:call-template name="getTitleNumber"/>-->
            <xsl:call-template name="getAppendixNumber"/>
          </xsl:when>
          <!-- When you are void of appendix blood, call "getTitleNumber"  -->
          <xsl:otherwise>
            <xsl:call-template name="getTitleNumber"/>
          </xsl:otherwise>
        </xsl:choose>
      </xsl:if>
    </xsl:variable>
    <xsl:choose>
      <!-- add keycol here once implemented-->
      <xsl:when test="@spectitle">
        <xsl:value-of select="@spectitle"/>
      </xsl:when>
      <xsl:otherwise>
        <xsl:value-of select="$titleNumber"/>
        <xsl:apply-templates/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  <!-- When you are of appendix blood, your ancestor count should be one less than the sum of your topic ancestors. Your number should be prefixed by the word "Appendix", and the format numbering for descendants must be alpha.num.num.num..... -->
  <xsl:template name="getAppendixNumber">
    <xsl:variable name="level"
      select="ancestor::*[
      contains(@class,' topic/topic ') and
      not(contains(@otherprops, 'oasis-cover'))
      and contains(@outputclass, 'appendix')]"/>
    <xsl:choose>
      <xsl:when test="count($level)=0">
        
        <xsl:for-each select="$level">
          <xsl:value-of select="count(preceding-sibling::*[contains(@class,' topic/topic ')]) + 1"/>
          <xsl:text> </xsl:text>
        </xsl:for-each>
      </xsl:when>
      <xsl:when test="not(count($level) &gt; $topicTitle.numLevel)">
        <xsl:text>Appendix </xsl:text> (level="<xsl:value-of select="count($level)"/>")
        <xsl:choose>
          <xsl:when test="count($level)=1">
            <xsl:number
              count="
          *[contains(@class,' topic/topic ') 
          and contains(@outputclass, 'appendix')]
          "
              level="multiple" format="A.1 "/>
          </xsl:when>
          <xsl:otherwise>
            <xsl:number
              count="
              *[contains(@class,' topic/topic ') ]
            "
              level="multiple" format="A.1 "/>
          </xsl:otherwise>
        </xsl:choose>
        <xsl:text> </xsl:text>
      </xsl:when>
      <!-- the choose is an artifact of a previous failed strategy; should simplify if no other purpose for choose is discovered -->
      <xsl:otherwise/>
      <!-- no title numbering at nth level where n >
        $topicTitle.numLevel -->
    </xsl:choose>
  </xsl:template>
  <!--<xsl:template name="getAppendixNumber">
    <xsl:variable name="level"
      select="ancestor::*[
      contains(@class,' topic/topic ') or 
      contains(@class, ' map/topicref ') and 
      contains(@outputclass, 'appendix')]/
      ancestor::*[
      contains(@class,' topic/topic ') or 
      contains(@class, ' map/topicref ') and
      not(contains(@otherprops, 'oasis-cover'))]"/>
    <xsl:choose>
      <xsl:when test="count($level)=1">
        <xsl:for-each select="$level">
          <xsl:value-of
            select="count(preceding-sibling::*[contains(@class,' topic/topic ') or contains(@class, ' map/topicref ')])             + 1"/>
          <xsl:text> </xsl:text>
        </xsl:for-each>
      </xsl:when>
      <xsl:when test="not(count($level) &gt; $topicTitle.numLevel)">
        <xsl:text>Appendix </xsl:text>
        <xsl:number
          count="*[
          contains(@class,' topic/topic ') or 
          contains(@class, ' map/topicref ') and 
          contains(@outputclass, 'appendix')]//*[
          contains(@class,' topic/topic ') or 
          contains(@class, ' map/topicref ') and
          not(contains(@otherprops, 'oasis-cover'))]"
          level="multiple" format="A.1 "/>
        <xsl:text> </xsl:text>
      </xsl:when>
      <!-\- the choose is an artifact of a previous failed strategy; should simplify if no other purpose for choose is discovered -\->
      <xsl:otherwise/>
      <!-\- no title numbering at nth level where n >
        $topicTitle.numLevel -\->
    </xsl:choose>
  </xsl:template>-->
  <!-- This template is called when no appendix is within the blood line. -->
  <!--<xsl:template name="getTitleNumber">
    <xsl:variable name="level"
      select="ancestor::*[
      contains(@class,' topic/topic ') and
      not(contains(@otherprops, 'oasis-cover'))]"/>
    <xsl:choose>
      <xsl:when test="count($level)=0">
        <xsl:for-each select="$level">
          <xsl:value-of select="count(preceding-sibling::*[contains(@class,' topic/topic ')]) + 1 "/>
          <xsl:text> </xsl:text>
        </xsl:for-each>
      </xsl:when>
      <xsl:when test="not(count($level) &gt; $topicTitle.numLevel)">
        <xsl:if test="ancestor::*[contains(@outputclass, 'appendix')]">
          <xsl:text>Appendix </xsl:text>
          <xsl:number
            count="*[
            contains(@class,' topic/topic ') and
            contains(@outputclass, 'appendix')]"
              level="single" format="A"/>
        </xsl:if>
        <xsl:choose>
          <xsl:when test="ancestor::*[contains(@outputclass, 'appendix')]">
            <xsl:number
              count="*[
              contains(@class,' topic/topic ') and
              contains(@outputclass, 'appendix')]"
              level="multiple" format="1.1 "/>
          </xsl:when>
          <xsl:otherwise>
            <xsl:number
              count="*[
            contains(@class,' topic/topic ') and
            not(contains(@otherprops, 'oasis-cover'))]"
              level="multiple" format="1.1 "/>
          </xsl:otherwise>
        </xsl:choose>
        <xsl:text> </xsl:text>
      </xsl:when>
      <!-\- the choose is an artifact of a previous failed strategy; should simplify if no other purpose for choose is discovered -\->
      <xsl:otherwise/>
      <!-\- no title numbering at nth level where n >
        $topicTitle.numLevel -\->
    </xsl:choose>
  </xsl:template>-->
  <!-- original, good:: -->
  <xsl:template name="getTitleNumber">
    <xsl:variable name="level"
      select="ancestor::*[
      contains(@class,' topic/topic ') and
      not(contains(@otherprops, 'oasis-cover'))]"/>
    <xsl:choose>
      <xsl:when test="count($level)=0">
        <xsl:for-each select="$level">
          <xsl:value-of select="count(preceding-sibling::*[contains(@class,' topic/topic ')]) + 1 "/>
          <xsl:text> </xsl:text>
        </xsl:for-each>
      </xsl:when>
      <xsl:when test="not(count($level) &gt; $topicTitle.numLevel)">
        <xsl:number
          count="*[
          contains(@class,' topic/topic ') and
          not(contains(@otherprops, 'oasis-cover'))]"
          level="multiple" format="1.1 "/>
        <xsl:text> </xsl:text>
      </xsl:when>
      <!-- the choose is an artifact of a previous failed strategy; should simplify if no other purpose for choose is discovered -->
      <xsl:otherwise/>
      <!-- no title numbering at nth level where n >
        $topicTitle.numLevel -->
    </xsl:choose>
  </xsl:template>
  <!-- override definiton list handling; table layout is unreliable with some fo processors -->
  <xsl:template match="*[contains(@class, ' topic/dl ')]">
    <xsl:choose>
      <xsl:when test="*[contains(@class, ' topic/dlhead ')]">
        <fo:table xsl:use-attribute-sets="dl" id="{@id}">
          <xsl:apply-templates select="*[contains(@class, ' topic/dlhead ')]"/>
          <fo:table-body xsl:use-attribute-sets="dl__body">
            <xsl:choose>
              <xsl:when test="contains(@otherprops,'sortable')">
                <xsl:apply-templates select="*[contains(@class, ' topic/dlentry ')]">
                  <xsl:sort
                    select="opentopic-func:getSortString(normalize-space( opentopic-func:fetchValueableText(*[contains(@class, ' topic/dt ')]) ))"
                    lang="{$locale}"/>
                </xsl:apply-templates>
              </xsl:when>
              <xsl:otherwise>
                <xsl:apply-templates select="*[contains(@class, ' topic/dlentry ')]"/>
              </xsl:otherwise>
            </xsl:choose>
          </fo:table-body>
        </fo:table>
      </xsl:when>
      <xsl:otherwise>
        <xsl:apply-templates/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  <!-- if it contains dlhead, we must treat it like a table, so we need this -->
  <xsl:template match="*[contains(@class, ' topic/dl ')]/*[contains(@class, ' topic/dlhead ')]">
    <fo:table-header xsl:use-attribute-sets="dl.dlhead" id="{@id}">
      <fo:table-row xsl:use-attribute-sets="dl.dlhead__row">
        <xsl:apply-templates/>
      </fo:table-row>
    </fo:table-header>
  </xsl:template>
  <!-- if it contains dlhead, we must treat it like a table, so we need this -->
  <xsl:template match="*[contains(@class, ' topic/dlhead ')]/*[contains(@class, ' topic/dthd ')]">
    <fo:table-cell xsl:use-attribute-sets="dlhead.dthd__cell" id="{@id}">
      <fo:block xsl:use-attribute-sets="dlhead.dthd__content">
        <xsl:apply-templates/>
      </fo:block>
    </fo:table-cell>
  </xsl:template>
  <!-- if it contains dlhead, we must treat it like a table, so we need this -->
  <xsl:template match="*[contains(@class, ' topic/dlhead ')]/*[contains(@class, ' topic/ddhd ')]">
    <fo:table-cell xsl:use-attribute-sets="dlhead.ddhd__cell" id="{@id}">
      <fo:block xsl:use-attribute-sets="dlhead.ddhd__content">
        <xsl:apply-templates/>
      </fo:block>
    </fo:table-cell>
  </xsl:template>
  <!-- adding choose statement to keep table output if a dlhead is used; otherwise, treat as a "simple" defintion list -->
  <xsl:template match="*[contains(@class, ' topic/dlentry ')]">
    <xsl:choose>
      <xsl:when test="preceding-sibling::*[contains(@class, ' topic/dlhead ')]">
        <fo:table-row xsl:use-attribute-sets="dlentry" id="{@id}">
          <fo:table-cell xsl:use-attribute-sets="dlentry.dt" id="{@id}">
            <xsl:apply-templates select="*[contains(@class, ' topic/dt ')]"/>
          </fo:table-cell>
          <fo:table-cell xsl:use-attribute-sets="dlentry.dd" id="{@id}">
            <xsl:apply-templates select="*[contains(@class, ' topic/dd ')]"/>
          </fo:table-cell>
        </fo:table-row>
      </xsl:when>
      <xsl:otherwise>
        <fo:block>
          <xsl:apply-templates/>
        </fo:block>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/dt ')]">
    <fo:block xsl:use-attribute-sets="dlentry.dt__content">
      <xsl:apply-templates/>
    </fo:block>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/dd ')]">
    <fo:block xsl:use-attribute-sets="dlentry.dd__content">
      <xsl:choose>
        <xsl:when test="../preceding-sibling::*[
          contains(@class, ' topic/dlhead ')]"/>
        <xsl:otherwise>
          <xsl:attribute name="margin-left">.15in</xsl:attribute>
        </xsl:otherwise>
      </xsl:choose>
      <xsl:apply-templates/>
    </fo:block>
  </xsl:template>
  <!-- end definition list handling override -->

</xsl:stylesheet>
