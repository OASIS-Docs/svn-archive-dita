<?xml version='1.0'?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:fo="http://www.w3.org/1999/XSL/Format" xmlns:rx="http://www.renderx.com/XSL/Extensions"
  version="1.1">
  <!-- cover-only attribute sets -->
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
    <!--    <xsl:attribute name="font-size">20pt</xsl:attribute>
    <xsl:attribute name="font-weight">bold</xsl:attribute>-->
    <xsl:attribute name="margin-left">.5in</xsl:attribute>
    <xsl:attribute name="font-style">normal</xsl:attribute>
  </xsl:attribute-set>
  <xsl:include href="custom_oasis_toc.xsl"/>
  <!-- s.park added this variable to turn off/on debug attributes. SET TO "yes" for DEBUG ONLY -->
  <xsl:variable name="showHeadingLevel">
    <xsl:text>no</xsl:text>
  </xsl:variable>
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
  <!-- end added variable -->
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
  <!-- s.park: begin overriding first page layout/content -->
  <xsl:template name="createFrontMatter">
    <fo:page-sequence master-reference="front-matter" format="1"
      xsl:use-attribute-sets="__force__page__count">
      <!-- s.park: find this template: insertFrontMatterStaticContents  -->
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
        <!--<xsl:apply-templates select="//topic[contains(@otherprops, 'oasis-cover')]//body/*"/>-->
        <fo:block xsl:use-attribute-sets="oasis-head" text-align="left" font-size="24pt"
          margin-bottom=".25in">
          <xsl:value-of select="$hwDocumentTitle"/>
        </fo:block>
        <xsl:for-each select="//topic[contains(@otherprops, 'oasis-cover')]//dlentry">
          <xsl:choose>
            <xsl:when test="contains(@outputclass, 'oasis-h2')">
              <fo:block xsl:use-attribute-sets="cover_category_label oasis-head oasis-h2">
                <xsl:apply-templates select="descendant-or-self::dt"/>
              </fo:block>
              <fo:block xsl:use-attribute-sets="cover_category_body">
                <xsl:apply-templates select="descendant-or-self::dd"/>
              </fo:block>
            </xsl:when>
            <xsl:otherwise>
              <fo:block xsl:use-attribute-sets="cover_category_label oasis-head">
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
  <!--<xsl:template name="evenFooter">
    <fo:block margin-left=".5in" margin-right=".5in" margin-bottom="0in"><fo:table width="100%">
      <fo:table-column/>
      <fo:table-column/>
      <fo:table-body>
        <fo:table-row height=".2in">
          <fo:table-cell>
            <fo:block xsl:use-attribute-sets="__body__even__footer"><xsl:value-of select="$short-name"/></fo:block>
          </fo:table-cell>
          
          <fo:table-cell>
            <fo:block xsl:use-attribute-sets="__body__even__footer" text-align="right"><xsl:value-of select="$oasis-date"/><!-\- approval date -\-></fo:block>
          </fo:table-cell>
        </fo:table-row>
        <fo:table-row height=".2in">
          <fo:table-cell>
            <fo:block xsl:use-attribute-sets="__body__even__footer">Copyright © OASIS Open <xsl:value-of select="$copyright-year"/>. All Rights Reserved.</fo:block>
          </fo:table-cell>
          
          <fo:table-cell>
            <fo:block xsl:use-attribute-sets="__body__even__footer" text-align="right"><!-\- pagenum -\->
                <fo:inline xsl:use-attribute-sets="__body__odd__footer__pagenum">
                  <xsl:text>Page </xsl:text>
                  <fo:page-number/>
                  <xsl:text> of </xsl:text>
                  <rx:page-number-citation-last ref-id="fo-root-do-not-change"/>
                  <!-\-<fo:page-number-citation ref-id="last-page"/>-\->
                </fo:inline>
            </fo:block>
          </fo:table-cell>
        </fo:table-row>
      </fo:table-body>
    </fo:table></fo:block>
  </xsl:template>-->
  <xsl:template name="defaultFooter">
    <fo:block margin-left=".5in" margin-right=".5in" margin-bottom="0in"><fo:table width="100%">
      <fo:table-column/>
      <fo:table-column/>
      <fo:table-body>
        <fo:table-row height=".2in">
          <fo:table-cell>
            <fo:block xsl:use-attribute-sets="__body__even__footer"><xsl:value-of select="$short-name"/></fo:block>
          </fo:table-cell>
          
          <fo:table-cell>
            <fo:block xsl:use-attribute-sets="__body__even__footer" text-align="right"><xsl:value-of select="$oasis-date"/><!-- approval date --></fo:block>
          </fo:table-cell>
        </fo:table-row>
        <fo:table-row height=".2in">
          <fo:table-cell>
            <fo:block xsl:use-attribute-sets="__body__even__footer">Copyright © OASIS Open <xsl:value-of select="$copyright-year"/>. All Rights Reserved.</fo:block>
          </fo:table-cell>
          
          <fo:table-cell>
            <fo:block xsl:use-attribute-sets="__body__even__footer" text-align="right"><!-- pagenum -->
<!--              <fo:inline xsl:use-attribute-sets="__body__odd__footer__pagenum">-->
                <fo:inline>
                <xsl:text>Page </xsl:text>
                <fo:page-number/>
                <xsl:text> of </xsl:text>
                <rx:page-number-citation-last ref-id="fo-root-do-not-change"/>
                <!--<fo:page-number-citation ref-id="last-page"/>-->
              </fo:inline>
            </fo:block>
          </fo:table-cell>
        </fo:table-row>
      </fo:table-body>
    </fo:table></fo:block>
  </xsl:template>
  <!--<xsl:template name="evenFooter">
    <fo:block xsl:use-attribute-sets="__body__even__footer">
      <!-\- s.park: format = spec ID (DITA v1.2 CD01), copyright -\->
      <fo:inline><xsl:value-of select="$hwDocumentTitle"/></fo:inline> &#8195;&#8195;&#8195; <fo:inline><xsl:text> Copyright © OASIS®  </xsl:text>
        <xsl:value-of select="$copyright-year"/>
        <xsl:text>.  All Rights Reserved. </xsl:text></fo:inline>
    </fo:block>
  </xsl:template>-->
  <!--<xsl:template name="oddFooter">
    <fo:block text-align="left"/>
    <fo:block xsl:use-attribute-sets="__body__odd__footer">
      <fo:inline text-align="left">
        <xsl:text>Approval date: </xsl:text>
        <xsl:value-of select="$oasis-date"/>
      </fo:inline>
      <xsl:call-template name="insertVariable">
        <xsl:with-param name="theVariableID" select="'Body odd footer'"/>
        <xsl:with-param name="theParameters">
          <!-\-<heading>
            <fo:inline xsl:use-attribute-sets="__body__odd__footer__heading">
              <fo:retrieve-marker retrieve-class-name="current-header"/>
            </fo:inline>
          </heading>-\->
          <pagenum>
            <fo:inline xsl:use-attribute-sets="__body__odd__footer__pagenum" text-align="right">
              <xsl:text>Page </xsl:text>
              <fo:page-number/>
              <xsl:text> of </xsl:text>
              <rx:page-number-citation-last ref-id="fo-root-do-not-change"/>
              <!-\-<fo:page-number-citation ref-id="last-page"/>-\->
            </fo:inline>
          </pagenum>
        </xsl:with-param>
      </xsl:call-template>
    </fo:block>
  </xsl:template>-->
  <xsl:template name="insertBodyEvenFooter">
    <fo:static-content flow-name="even-body-footer">
      <!--<xsl:call-template name="evenFooter"/>-->
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>
  <xsl:template name="insertIndexEvenFooter">
    <fo:static-content flow-name="even-index-footer">
<!--      <xsl:call-template name="evenFooter"/>-->
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>
  <xsl:template name="insertBodyOddFooter">
    <fo:static-content flow-name="odd-body-footer">
<!--      <xsl:call-template name="oddFooter"/>-->
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>
  <xsl:template name="insertIndexOddFooter">
    <fo:static-content flow-name="odd-index-footer">
<!--      <xsl:call-template name="oddFooter"/>-->
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>
  <xsl:template name="insertIndexFirstFooter">
    <fo:static-content flow-name="first-index-footer">
<!--      <xsl:call-template name="oddFooter"/>-->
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
  
  
  
  
  
  
  <!-- The following block modifies commons.xsl, to ensure that TOC page number references to section titles are rendered ... removed this later... -->
  <xsl:template match="*[contains(@class,' topic/section ')]/*[contains(@class,' topic/title ')]">
    <fo:block xsl:use-attribute-sets="section.title" id="{@id}">
      <xsl:if test="$showHeadingLevel='yes'">
        <xsl:comment>s.park: using attset: section.title </xsl:comment>
      </xsl:if>
      <fo:inline id="{concat('_OPENTOPIC_TOC_PROCESSING_', generate-id(..))}"/>
      <xsl:call-template name="getTitle"/>
    </fo:block>
  </xsl:template>
  
  <xsl:template
    match="*[not(contains(@otherprops, 'oasis-cover')) and not(contains(@outputclass, 'appendix'))]"
    mode="processTopicTitle">
    <xsl:variable name="level">
      <xsl:choose>
        <xsl:when test="ancestor::*[contains(@outputclass, 'appendix')]">
          <xsl:value-of select="count(ancestor::*[contains(@class,' topic/topic ')]) - 1"/>
        </xsl:when>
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
      <xsl:if test="../parent::*[contains(@outputclass, 'appendix')]">
        <xsl:attribute name="break-before">page</xsl:attribute>
      </xsl:if>
      <xsl:if test="$showHeadingLevel='yes'">
        <xsl:comment>s.park: using attset: <xsl:value-of select="$attrSet1"/></xsl:comment>
      </xsl:if>
      <xsl:call-template name="processAttrSetReflection">
        <xsl:with-param name="attrSet" select="$attrSet1"/>
        <xsl:with-param name="path" select="'../../cfg/fo/attrs/commons-attr.xsl'"/>
      </xsl:call-template>
      <fo:block>
        <!-- s.park: added here; removed from a preceding fo:inline -->
        <xsl:attribute name="id">
          <xsl:value-of select="parent::node()/@id"/>
        </xsl:attribute>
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
    <xsl:if test="$level = 0">
      <!-- s.park: relevant only if using @outputclass='appendix' -->
      
          <fo:block break-after="page" font-size="18pt" color="#66116D">
            <fo:marker marker-class-name="current-header">
              <xsl:call-template name="getTitle"/>
            </fo:marker>
            <xsl:comment>s.park; this is the appendix container</xsl:comment>
          </fo:block>
    </xsl:if>
    <xsl:if test="$level = 1">
      <!-- s.park: add choose to intercept appendix -->
      <xsl:choose>
        <xsl:when test="ancestor-or-self::*[contains(@outputclass, 'appendix')]">
        <fo:block>
        <fo:marker marker-class-name="current-header">
          <xsl:call-template name="getTitle"/>
        </fo:marker>
          <xsl:comment>s.park; this is level1 appendix</xsl:comment>
        </fo:block>
        </xsl:when>
      <xsl:otherwise>
        <fo:block>
          <fo:marker marker-class-name="current-header">
            <xsl:call-template name="getTitle"/>
          </fo:marker>
        </fo:block>
      </xsl:otherwise></xsl:choose>
    </xsl:if>
    <xsl:if test="$level = 2">
      <!-- Jan06-2010 Suite: adding keep-with-next to avoid widowed headings.-->
      <xsl:choose>
        <xsl:when test="ancestor-or-self::*[contains(@outputclass, 'appendix')]">
          <fo:block keep-with-next="always">
          <fo:marker marker-class-name="current-h2">
          <xsl:call-template name="getTitle"/>
          </fo:marker>
            <fo:block>
              <xsl:comment>s.park; this is level2 appendix</xsl:comment>
            </fo:block>
      </fo:block>
      </xsl:when>
      <xsl:otherwise>
        <fo:block keep-with-next="always">
          <fo:marker marker-class-name="current-h2">
            <xsl:call-template name="getTitle"/>
          </fo:marker>
        </fo:block>
      </xsl:otherwise></xsl:choose>
    </xsl:if>
  </xsl:template>
  <!-- s.park 14 June 2010: handle the root appendix topic as a main title (not numbered) and let each child be X.N; first step, catch the appendix root. -->
  <!--<xsl:template match="*" mode="processReference">
    <fo:block xsl:use-attribute-sets="reference">
      <xsl:if test="contains(@outputclass, 'appendix')">
        <xsl:comment>s.park here is your appendix root!!!</xsl:comment>
      </xsl:if>
      <!-\-<xsl:apply-templates select="." mode="commonTopicProcessing"/>-\->
      <fo:block xsl:use-attribute-sets="topic.title">
        <xsl:apply-templates select="./title"/>
        <xsl:apply-templates select="descendant-or-self::*[contains(@class, ' topic/body ')]"/>
      </fo:block>
    </fo:block>
  </xsl:template>-->
  <!-- s.park 13 May 2010: added for numbering 
  
  original: http://tech.groups.yahoo.com/group/dita-users/message/6084
  -->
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
      <!-- Add title numbers to topic titles ONLY-->
      <xsl:if
        test="parent::*[         
        contains(@class,'topic/topic')  and 
        not(contains(@otherprops, 'oasis-cover'))]">
        <xsl:choose>
          <xsl:when
            test="ancestor::*[             
            contains(@class,'topic/topic') and             
            contains(@outputclass, 'appendix')]">
            <xsl:call-template name="getAppendixNumber"/>
          </xsl:when>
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
  <!-- Number topics down to level = $topicTitle.numLevel -->
  <!-- s.park try to apply different rules for appendix -->
  <xsl:template name="getAppendixNumber">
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
      <xsl:when test="count($level)=0">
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
        <xsl:comment>s.park here is your appendix root!!!</xsl:comment>
      </xsl:when>
      <xsl:otherwise/>
      <!-- no title numbering at nth level where n >
        $topicTitle.numLevel -->
    </xsl:choose>
  </xsl:template>
  <!-- s.park: getAppendixNumber works better now, so replacing getTitle number -->
  <xsl:template name="getTitleNumber">
    <xsl:variable name="level"
      select="ancestor::*[
      contains(@class,' topic/topic ') and
      not(contains(@otherprops, 'oasis-cover'))]"/>
    <xsl:choose>
      <xsl:when test="count($level)=0">
        <xsl:for-each select="$level">
          <xsl:value-of
            select="count(preceding-sibling::*[contains(@class,' topic/topic ')]) + 1 "/>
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
      <xsl:otherwise/>
      <!-- no title numbering at nth level where n >
        $topicTitle.numLevel -->
    </xsl:choose>
  </xsl:template>
  
  <!-- s.park: original form below -->
  <!--<xsl:template name="getTitleNumber">
    <xsl:variable name="level"
      select="ancestor::*[
      contains(@class,' topic/topic ') or contains(@class, ' map/topicref ') and 
      not(contains(@otherprops, 'oasis-cover'))]"/>
    <xsl:choose>
      <xsl:when test="count($level)=1">
        <xsl:for-each select="$level">
          <xsl:value-of
            select="count(preceding-sibling::*[contains(@class,' topic/topic ') and not(contains(@otherprops, 'oasis-cover'))]) + 1"/>
          <xsl:text> </xsl:text>
        </xsl:for-each>
      </xsl:when>
      <xsl:when test="not(count($level) &gt; $topicTitle.numLevel)">
        <xsl:number
          count="*[contains(@class,' topic/topic ') or contains(@class, ' map/topicref ') and not(contains(@otherprops, 'oasis-cover'))]"
          level="multiple" format="1.1"/>
        <xsl:text> </xsl:text>
      </xsl:when>
      <xsl:otherwise/>
      <!-\- no title numbering at nth level where n >
        $topicTitle.numLevel -\->
    </xsl:choose>
  </xsl:template>-->
</xsl:stylesheet>
