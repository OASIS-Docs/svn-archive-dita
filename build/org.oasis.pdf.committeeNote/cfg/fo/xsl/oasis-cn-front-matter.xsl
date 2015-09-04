<?xml version='1.0'?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:fo="http://www.w3.org/1999/XSL/Format"
    xmlns:opentopic="http://www.idiominc.com/opentopic"
    exclude-result-prefixes="opentopic"
    version="2.0">

  <xsl:template name="createFrontMatter">    
    <fo:page-sequence master-reference="front-matter" format="1"
      xsl:use-attribute-sets="__force__page__count">
      <xsl:call-template name="insertFrontMatterStaticContents"/>
      <fo:flow flow-name="xsl-region-body">
        <xsl:comment>!!!!!COVER GOES HERE!!!!!</xsl:comment>
        <fo:table width="100%">
          <fo:table-body>
            <fo:table-row>
              <fo:table-cell>
                <fo:block>
                  <fo:external-graphic content-width="5cm">
                    <xsl:attribute name="src">
                      <xsl:call-template name="insertVariable">
                        <xsl:with-param name="theVariableID">logo Image Path</xsl:with-param>
                      </xsl:call-template>
                    </xsl:attribute>
                  </fo:external-graphic>
                </fo:block>
              </fo:table-cell>
            </fo:table-row>
          </fo:table-body>
        </fo:table>
        
        <!-- Main document title -->
        
        <fo:block xsl:use-attribute-sets="oasis-head main-document-title">
          <xsl:value-of select="$hwDocumentTitle"/>
        </fo:block>
        
        <!-- committee draft (h2)-->
        
        <fo:block xsl:use-attribute-sets="oasis-head oasis-h2">
          <fo:block>
            <xsl:value-of select="$specSubtitle1"/>
          </fo:block>
          <xsl:if test="not(normalize-space($specSubtitle2) = '')">
            <fo:block>
              <xsl:value-of select="$specSubtitle2"/>
            </fo:block>
          </xsl:if>
        </fo:block>
        
        <!-- date (h2)-->
        
        <!--        <fo:block xsl:use-attribute-sets="cover_category_label oasis-head oasis-h2">-->
        <fo:block xsl:use-attribute-sets="oasis-head oasis-h2">
          <xsl:value-of
            select="
            /*[contains(@class, ' bookmap/bookmap ')]/*
            /*[contains(@class, ' bookmap/booktitle ')]
            /*[contains(@class, ' bookmap/booktitlealt ')][@outputclass = 'specificationApproved']"
          />
        </fo:block>
        <!-- Process the cover topic. -->
        <fo:block>
          <xsl:apply-templates
            select="/*[contains(@class, ' bookmap/bookmap ')]/*[contains(@class, ' topic/topic ')][@outputclass = 'cover']"
            mode="cover"/>
        </fo:block>
        <!-- Process the notices topic. -->
        <fo:block padding-top="10pt">
          <xsl:apply-templates
            select="/*[contains(@class, ' bookmap/bookmap ')]/*[contains(@class, ' topic/topic ')][@outputclass = 'frontmatternotices']"
            mode="notices"/>
        </fo:block>
      </fo:flow>
    </fo:page-sequence>
  </xsl:template>
  
  <xsl:template name="insertChapterFirstpageStaticContent">
    <!-- Avoid the default large "Chapter [newline] #" style heading at the
         top of chapters and appendices. Only save the portion that creates
         anchors for link targets. -->
    <xsl:param name="type"/>
    <fo:block>
      <xsl:attribute name="id">
        <xsl:value-of select="concat('_OPENTOPIC_TOC_PROCESSING_', generate-id())"/>
      </xsl:attribute>
    </fo:block>
  </xsl:template>
    
</xsl:stylesheet>