<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:fo="http://www.w3.org/1999/XSL/Format"
  xmlns:exsl="http://exslt.org/common" xmlns:opentopic="http://www.idiominc.com/opentopic"
  xmlns:opentopic-index="http://www.idiominc.com/opentopic/index" extension-element-prefixes="exsl"
  exclude-result-prefixes="xs" version="2.0">
  <!-- DITA specification to XSLFO extensions for DITA Open Toolkit's PDF2 transform. 
  
  -->
  <!-- Overrides and extensions go here -->
  <!-- s.park had to override createBookmarks in order to exclude the publication variables topic -->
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
</xsl:stylesheet>
