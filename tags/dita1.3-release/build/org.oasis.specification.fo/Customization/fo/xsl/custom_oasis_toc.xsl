<?xml version='1.0'?>

<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:fo="http://www.w3.org/1999/XSL/Format"
  xmlns:exsl="http://exslt.org/common" xmlns:opentopic="http://www.idiominc.com/opentopic"
  xmlns:exslf="http://exslt.org/functions"
  xmlns:opentopic-func="http://www.idiominc.com/opentopic/exsl/function"
  xmlns:ot-placeholder="http://suite-sol.com/namespaces/ot-placeholder"
  extension-element-prefixes="exsl"
  exclude-result-prefixes="xs exsl opentopic exslf opentopic-func ot-placeholder" version="2.0">

  <xsl:template
    match="*[(contains(@class, ' topic/topic ')) and not(contains(@class, ' bkinfo/bkinfo '))]"
    mode="toc">
    <xsl:param name="include"/>
    <xsl:param name="tocMaximumLevel" select="5">
      <!-- "5" shows n.n.n.n -->
    </xsl:param>
    <xsl:variable name="topicLevel"
      select="count(ancestor-or-self::*[(contains(@class, ' topic/topic '))])"/>
    <xsl:if test="$topicLevel &lt; $tocMaximumLevel">
      <xsl:variable name="topicTitle">
        <xsl:call-template name="getNavTitle"/>
      </xsl:variable>
      <xsl:variable name="id" select="@id"/>
      <xsl:variable name="gid" select="generate-id()"/>
      <xsl:variable name="topicNumber"
        select="count(exsl:node-set($topicNumbers)/topic[@id = $id][following-sibling::topic[@guid = $gid]]) + 1"/>
      <xsl:variable name="mapTopic">
        <xsl:copy-of select="$map//*[@id = $id]"/>
      </xsl:variable>
      <xsl:variable name="topicType">
        <xsl:call-template name="determineTopicType"/>
      </xsl:variable>
      <xsl:variable name="parentTopicHead">
        <xsl:copy-of
          select="$map//*[@id = $id]/parent::*[contains(@class, ' mapgroup-d/topichead ')]"/>
      </xsl:variable>
      <xsl:if
        test="($mapTopic/*[position() = $topicNumber][@toc = 'yes' or not(@toc)]) or (not($mapTopic/*) and $include = 'true')">
        <fo:basic-link internal-destination="{concat('_OPENTOPIC_TOC_PROCESSING_', generate-id())}"
          xsl:use-attribute-sets="__toc__link">
          <fo:block xsl:use-attribute-sets="__toc__indent">
            <xsl:variable name="tocItemContent">
              <fo:inline xsl:use-attribute-sets="__toc__title" margin-right=".2in"
                keep-together.within-line="always">
                <!-- Tagsmiths: Retrieve numbering information from metadata assigned to the topic's
                  corresponding topicref. -01jun14-->
                <xsl:variable name="mapTopicref" select="key('map-id', @id)[1]"/>
                <xsl:call-template name="getNumberForToc">
                  <xsl:with-param name="correspondingTopicref" select="$mapTopicref"/>
                </xsl:call-template>
                <xsl:if test="$topicType = 'topicAppendix' and $topicLevel = 1">
                  <xsl:text>.</xsl:text>
                </xsl:if>
                <xsl:text> </xsl:text>
                <xsl:value-of select="$topicTitle"/>
              </fo:inline>
              <fo:inline margin-left="-.2in" keep-together.within-line="always">
                <fo:leader xsl:use-attribute-sets="__toc__leader"/>
                <fo:page-number-citation
                  ref-id="{concat('_OPENTOPIC_TOC_PROCESSING_', generate-id())}"/>
              </fo:inline>
            </xsl:variable>
            <xsl:choose>
              <xsl:when test="$topicType = 'topicChapter'">
                <fo:block xsl:use-attribute-sets="__toc__chapter__content">
                  <xsl:copy-of select="$tocItemContent"/>
                </fo:block>
              </xsl:when>
              <xsl:when test="$topicType = 'topicAppendix'">
                <fo:block xsl:use-attribute-sets="__toc__appendix__content">
                  <xsl:if test="$topicLevel = 1">
                    <fo:inline>Appendix </fo:inline>
                  </xsl:if>
                  <xsl:copy-of select="$tocItemContent"/>
                </fo:block>
              </xsl:when>
              <xsl:when test="$topicType = 'topicPart'">
                <fo:block xsl:use-attribute-sets="__toc__part__content">
                  <xsl:copy-of select="$tocItemContent"/>
                </fo:block>
              </xsl:when>
              <xsl:when test="$topicType = 'topicPreface'">
                <fo:block xsl:use-attribute-sets="__toc__preface__content">
                  <xsl:copy-of select="$tocItemContent"/>
                </fo:block>
              </xsl:when>
              <xsl:when test="$topicType = 'topicNotices'">
                <fo:block xsl:use-attribute-sets="__toc__notices__content">
                  <xsl:copy-of select="$tocItemContent"/>
                </fo:block>
              </xsl:when>
              <xsl:otherwise>
                <fo:block xsl:use-attribute-sets="__toc__topic__content">
                  <xsl:copy-of select="$tocItemContent"/>
                </fo:block>
              </xsl:otherwise>
            </xsl:choose>
          </fo:block>
        </fo:basic-link>
        <xsl:apply-templates mode="toc">
          <xsl:with-param name="include" select="'true'"/>
        </xsl:apply-templates>
      </xsl:if>
    </xsl:if>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/topic ')]" mode="bookmark">
    <xsl:variable name="mapTopicref" select="key('map-id', @id)[1]"/>
    <xsl:variable name="topicTitle">
      <!-- Tagsmiths: Retrieve numbering information from metadata assigned to the topic's
         corresponding topicref. -01jun14-->
      <xsl:call-template name="getNumberForToc">
        <xsl:with-param name="correspondingTopicref" select="$mapTopicref"/>
      </xsl:call-template>
      <xsl:text> </xsl:text>
      <xsl:call-template name="getNavTitle"/>
    </xsl:variable>
    <xsl:choose>
      <xsl:when test="$mapTopicref[@toc = 'yes' or not(@toc)] or
        not($mapTopicref)">
        <fo:bookmark>
          <xsl:attribute name="internal-destination">
            <xsl:call-template name="generate-toc-id"/>
          </xsl:attribute>
          <xsl:if test="$bookmarkStyle!='EXPANDED'">
            <xsl:attribute name="starting-state">hide</xsl:attribute>
          </xsl:if>
          <fo:bookmark-title>
            <xsl:value-of select="normalize-space($topicTitle)"/>
          </fo:bookmark-title>
          <xsl:apply-templates mode="bookmark"/>
        </fo:bookmark>
      </xsl:when>
      <xsl:otherwise>
        <xsl:apply-templates mode="bookmark"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <!-- Tagsmiths: Fetch numbering from topicref metadata. -01jun14-->
  <xsl:template name="getNumberForToc">
    <xsl:param name="correspondingTopicref" required="yes"/>
    <xsl:variable name="rawNumber">
      <xsl:value-of
        select="$correspondingTopicref
      /*[contains(@class,' map/topicmeta ')]
      /*[contains(@class,' topic/data ')][@name='topicid']
      /*[contains(@class,' topic/data ')][@name='number']
      /@value"
      />
    </xsl:variable>
    <!-- Get rid of the word "Appendix" -->
    <xsl:value-of select="replace($rawNumber, '^Appendix ([A-Z])', '$1')"/>
  </xsl:template>

</xsl:stylesheet>
