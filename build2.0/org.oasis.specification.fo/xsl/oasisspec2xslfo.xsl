<?xml version="1.0" encoding="UTF-8"?>
 <xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:fo="http://www.w3.org/1999/XSL/Format"
  xmlns:exsl="http://exslt.org/common" xmlns:opentopic="http://www.idiominc.com/opentopic"
  xmlns:opentopic-index="http://www.idiominc.com/opentopic/index" extension-element-prefixes="exsl"
  exclude-result-prefixes="xs" version="2.0">
  <!-- DITA specification to XSLFO extensions for DITA Open Toolkit's PDF2 transform. 
  
  -->
  <!-- Overrides and extensions go here -->
  <xsl:template match="*" mode="processTopicTitle">
    <xsl:apply-templates/>
    </xsl:template>
  
  <!-- s.park: override to not get navtitle; commented out for consisteny between pdf and html -->
  <!--<xsl:template name="getNavTitle">
    <!-\- topicNumber = the # of times this topic has appeared. When topicNumber=3,
      this copy of the topic is based on its third appearance in the map. -\->
    <xsl:param name="topicNumber"/>
    <xsl:variable name="id" select="@id"/>
    <xsl:variable name="topicref" select="$map//*[@id = $id]"/>
        <xsl:for-each select="child::*[contains(@class,' topic/title ')]">
          <xsl:call-template name="getTitle"/>
        </xsl:for-each>
  </xsl:template>-->
  <!-- s.park had to override createBookmarks in order to exclude the publication variables topic -->
  <xsl:template
    match="*[contains(@class, ' topic/topic ') and not(contains(@class, ' bkinfo/bkinfo '))]"
    mode="bookmark">
    <xsl:variable name="id" select="@id"/>
    <xsl:variable name="gid" select="generate-id()"/>
    <xsl:variable name="topicNumber"
      select="count(exsl:node-set($topicNumbers)/topic[@id = $id][following-sibling::topic[@guid = $gid]]) + 1"/>
    <xsl:variable name="topicTitle">
      <xsl:call-template name="getNavTitle">
        <!-- Tagsmiths: In OT 1.8.M2, this param is no longer available. -03oct13
          <xsl:with-param name="topicNumber" select="$topicNumber"/>-->
      </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="mapTopic">
      <xsl:copy-of select="$map//*[@id = $id]"/>
    </xsl:variable>
    <!-- added by William on 2009-05-11 for toc bug start -->
    <xsl:choose>
      <xsl:when
        test="($mapTopic/*[position() = $topicNumber][@toc = 'yes' or not(@toc)]) or (not($mapTopic/*))">
        <xsl:choose>
          <xsl:when test="ancestor-or-self::*[
            contains(@otherprops, 'oasis-cover')
            ]">
            <xsl:comment>s.park: dont catch @otherprops="oasis-cover"</xsl:comment>
          </xsl:when>
          <!--<xsl:when test="parent::*[contains(@outputclass, 'appendix')]/parent::*[contains(@class, ' map/map ')]">
            <xsl:comment>s.park: dont catch @outputclass="appendix"</xsl:comment>
          </xsl:when>-->
          <xsl:otherwise>
            <fo:bookmark
              internal-destination="{concat('_OPENTOPIC_TOC_PROCESSING_', generate-id())}">
              <xsl:if test="$bookmarkStyle!='EXPANDED'">
                <xsl:attribute name="starting-state">hide</xsl:attribute>
              </xsl:if>
              <fo:bookmark-title>
                <xsl:value-of select="$topicTitle"/>
              </fo:bookmark-title>
              <xsl:apply-templates mode="bookmark"/>
            </fo:bookmark>
          </xsl:otherwise>
        </xsl:choose>
      </xsl:when>
      <xsl:otherwise>
        <xsl:apply-templates mode="bookmark"/>
      </xsl:otherwise>
    </xsl:choose>
    <!-- added by William on 2009-05-11 for toc bug end -->
  </xsl:template>
  <xsl:template name="createBookmarks">
    <xsl:variable name="bookmarks">
      <xsl:apply-templates select="/" mode="bookmark"/>
    </xsl:variable>
    <xsl:if test="count(exsl:node-set($bookmarks)/*) > 0">
      <fo:bookmark-tree>
        <fo:bookmark internal-destination="ID_TOC_00-0F-EA-40-0D-4D">
          <xsl:if test="$bookmarkStyle!='EXPANDED'">
            <xsl:attribute name="starting-state">hide</xsl:attribute>
          </xsl:if>
          <fo:bookmark-title>
            <xsl:call-template name="insertVariable">
              <xsl:with-param name="theVariableID" select="'Table of Contents'"/>
            </xsl:call-template>
          </fo:bookmark-title>
        </fo:bookmark>
        <xsl:copy-of select="exsl:node-set($bookmarks)"/>
        <!-- CC #6163  -->
        <xsl:choose>
          <xsl:when test="contains(@otherprops, 'oasis-cover')">
            <xsl:comment>no bookmark produced; this is the oasis cover topic</xsl:comment>
          </xsl:when>
          <!--<xsl:when test="contains(@outputclass, 'appendix')">
            <xsl:comment>no bookmark produced; this is the appendix container</xsl:comment>
          </xsl:when>-->
          <xsl:otherwise>
            <xsl:if
              test="(//opentopic-index:index.groups//opentopic-index:index.entry) and (count($index-entries//opentopic-index:index.entry) &gt; 0)">
              <fo:bookmark internal-destination="ID_INDEX_00-0F-EA-40-0D-4D">
                <xsl:if test="$bookmarkStyle!='EXPANDED'">
                  <xsl:attribute name="starting-state">hide</xsl:attribute>
                </xsl:if>
                <fo:bookmark-title>
                  <xsl:call-template name="insertVariable">
                    <xsl:with-param name="theVariableID" select="'Index'"/>
                  </xsl:call-template>
                </fo:bookmark-title>
              </fo:bookmark>
            </xsl:if>
          </xsl:otherwise>
        </xsl:choose>
      </fo:bookmark-tree>
    </xsl:if>
  </xsl:template>
  <!-- the following templates exclude the index generation. to add index support, comment out the following templates -->
  <xsl:template match="//opentopic-index:index.groups">
    <xsl:comment>do nothing!!!</xsl:comment>
  </xsl:template>
  <xsl:template name="createIndex" />
  <xsl:template match="*" mode="index-entries"/>
  <xsl:template match="/" mode="index-entries"/>
  <xsl:template match="*" mode="index-entry"/>
  <xsl:template match="*" mode="index-postprocess"/>
  <xsl:template match="/" mode="index-postprocess"/>
  <xsl:template match="*[contains(@class, ' topic/indexterm ')]"/>
  <xsl:template name="pullPrologIndexTerms"/>
  <xsl:template name="processIndexList"/>
</xsl:stylesheet>
