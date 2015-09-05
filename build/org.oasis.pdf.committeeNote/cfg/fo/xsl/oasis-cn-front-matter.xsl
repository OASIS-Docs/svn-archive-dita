<?xml version='1.0'?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:fo="http://www.w3.org/1999/XSL/Format"
    xmlns:opentopic="http://www.idiominc.com/opentopic"
    exclude-result-prefixes="opentopic"
    version="2.0">

  <!-- ===================== CHANGE LOG ================================ -->
  <!--                                                                   -->
  <!-- 5 Sept 2015: Kimber, modified to generate sidebar on cover.       -->
  <!-- 5 Sept 2015: Eberlein, reworked code to generate OASIS styling.   -->
  <!--                                                                   -->
  <!-- ================================================================= -->
  
  <xsl:template name="createFrontMatter">    
    <fo:page-sequence master-reference="front-matter" format="1"
      xsl:use-attribute-sets="__force__page__count">
      <xsl:call-template name="insertFrontMatterStaticContents"/>
      <fo:static-content flow-name="xsl-region-start">
        <xsl:comment>====== Cover ======</xsl:comment>
        <fo:block-container 
          background-color="#3B006F"
          width="100%"
          height="100%"
          display-align="center"
          >
          <fo:block 
            font-size="11pt"
            line-height="150%"
            color="white"
            text-align="justify"
            font-family="sans-serif"
            margin-left="0.125in" 
            margin-right="0.375in">
This is a Non-Standards 
Track Work Product. The
patent provisions of the
OASIS IPR Policy do not 
apply.</fo:block>
        </fo:block-container>
      </fo:static-content>
      <fo:flow flow-name="xsl-region-body">
        <fo:block>          
          <fo:block>
            <fo:external-graphic content-width="5cm">
              <xsl:attribute name="src">
                <xsl:call-template name="insertVariable">
                  <xsl:with-param name="theVariableID">logo Image Path</xsl:with-param>
                </xsl:call-template>
              </xsl:attribute>
            </fo:external-graphic>
          </fo:block>
          
          <fo:block xsl:use-attribute-sets="main-document-title">
            <xsl:value-of select="$hwDocumentTitle"/>
          </fo:block>
          
          <!-- committee draft (h2)-->
          
          <fo:block xsl:use-attribute-sets="oasis-h2">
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
          <fo:block xsl:use-attribute-sets="oasis-h2">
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
  
  <!-- Override of the base template so we can generate the 
       layout master for the cover page.
       
    -->
  <xsl:template name="createDefaultLayoutMasters">
    <fo:layout-master-set>
      
      <!-- Frontmatter simple masters -->
      <!-- Master for the cover page with left-side bar. -->
      <fo:simple-page-master master-name="front-matter-first" xsl:use-attribute-sets="simple-page-master">
        <fo:region-body
          margin-top="1.0in"
          margin-bottom="1.0in"
          margin-left="2.125in"
          margin-right="1.25in"
        />
        <fo:region-start extent="2.0in"/>
      </fo:simple-page-master>
      
      <fo:simple-page-master master-name="front-matter-last" xsl:use-attribute-sets="simple-page-master">
        <fo:region-body xsl:use-attribute-sets="region-body__frontmatter.even"/>
        <fo:region-before  region-name="last-frontmatter-header" xsl:use-attribute-sets="region-before"/>
        <fo:region-after region-name="last-frontmatter-footer" xsl:use-attribute-sets="region-after"/>
      </fo:simple-page-master>
      
      <xsl:if test="$mirror-page-margins">
        <fo:simple-page-master master-name="front-matter-even" xsl:use-attribute-sets="simple-page-master">
          <fo:region-body xsl:use-attribute-sets="region-body__frontmatter.even"/>
          <fo:region-before region-name="even-frontmatter-header" xsl:use-attribute-sets="region-before"/>
          <fo:region-after region-name="even-frontmatter-footer" xsl:use-attribute-sets="region-after"/>
        </fo:simple-page-master>
      </xsl:if>
      
      <fo:simple-page-master master-name="front-matter-odd" xsl:use-attribute-sets="simple-page-master">
        <fo:region-body xsl:use-attribute-sets="region-body__frontmatter.odd"/>
        <fo:region-before region-name="odd-frontmatter-header" xsl:use-attribute-sets="region-before"/>
        <fo:region-after region-name="odd-frontmatter-footer" xsl:use-attribute-sets="region-after"/>
      </fo:simple-page-master>
      
      <!--TOC simple masters-->
      <xsl:if test="$mirror-page-margins">
        <fo:simple-page-master master-name="toc-even" xsl:use-attribute-sets="simple-page-master">
          <fo:region-body xsl:use-attribute-sets="region-body.even"/>
          <fo:region-before region-name="even-toc-header" xsl:use-attribute-sets="region-before"/>
          <fo:region-after region-name="even-toc-footer" xsl:use-attribute-sets="region-after"/>
        </fo:simple-page-master>
      </xsl:if>
      
      <fo:simple-page-master master-name="toc-odd" xsl:use-attribute-sets="simple-page-master">
        <fo:region-body xsl:use-attribute-sets="region-body.odd"/>
        <fo:region-before region-name="odd-toc-header" xsl:use-attribute-sets="region-before"/>
        <fo:region-after region-name="odd-toc-footer" xsl:use-attribute-sets="region-after"/>
      </fo:simple-page-master>
      
      <fo:simple-page-master master-name="toc-last" xsl:use-attribute-sets="simple-page-master">
        <fo:region-body xsl:use-attribute-sets="region-body.even"/>
        <fo:region-before region-name="even-toc-header" xsl:use-attribute-sets="region-before"/>
        <fo:region-after region-name="even-toc-footer" xsl:use-attribute-sets="region-after"/>
      </fo:simple-page-master>
      
      <fo:simple-page-master master-name="toc-first" xsl:use-attribute-sets="simple-page-master">
        <fo:region-body xsl:use-attribute-sets="region-body.odd"/>
        <fo:region-before region-name="odd-toc-header" xsl:use-attribute-sets="region-before"/>
        <fo:region-after region-name="odd-toc-footer" xsl:use-attribute-sets="region-after"/>
      </fo:simple-page-master>
      
      <!--BODY simple masters-->
      <fo:simple-page-master master-name="body-first" xsl:use-attribute-sets="simple-page-master">
        <fo:region-body xsl:use-attribute-sets="region-body.odd"/>
        <fo:region-before region-name="first-body-header" xsl:use-attribute-sets="region-before"/>
        <fo:region-after region-name="first-body-footer" xsl:use-attribute-sets="region-after"/>
      </fo:simple-page-master>
      
      <xsl:if test="$mirror-page-margins">
        <fo:simple-page-master master-name="body-even" xsl:use-attribute-sets="simple-page-master">
          <fo:region-body xsl:use-attribute-sets="region-body.even"/>
          <fo:region-before region-name="even-body-header" xsl:use-attribute-sets="region-before"/>
          <fo:region-after region-name="even-body-footer" xsl:use-attribute-sets="region-after"/>
        </fo:simple-page-master>
      </xsl:if>
      
      <fo:simple-page-master master-name="body-odd" xsl:use-attribute-sets="simple-page-master">
        <fo:region-body xsl:use-attribute-sets="region-body.odd"/>
        <fo:region-before region-name="odd-body-header" xsl:use-attribute-sets="region-before"/>
        <fo:region-after region-name="odd-body-footer" xsl:use-attribute-sets="region-after"/>
      </fo:simple-page-master>
      
      <fo:simple-page-master master-name="body-last" xsl:use-attribute-sets="simple-page-master">
        <fo:region-body xsl:use-attribute-sets="region-body.even"/>
        <fo:region-before region-name="last-body-header" xsl:use-attribute-sets="region-before"/>
        <fo:region-after region-name="last-body-footer" xsl:use-attribute-sets="region-after"/>
      </fo:simple-page-master>
      
      <!--INDEX simple masters-->
      <fo:simple-page-master master-name="index-first" xsl:use-attribute-sets="simple-page-master">
        <fo:region-body xsl:use-attribute-sets="region-body__index.odd"/>
        <fo:region-before region-name="odd-index-header" xsl:use-attribute-sets="region-before"/>
        <fo:region-after region-name="odd-index-footer" xsl:use-attribute-sets="region-after"/>
      </fo:simple-page-master>
      
      <xsl:if test="$mirror-page-margins">
        <fo:simple-page-master master-name="index-even" xsl:use-attribute-sets="simple-page-master">
          <fo:region-body xsl:use-attribute-sets="region-body__index.even"/>
          <fo:region-before region-name="even-index-header" xsl:use-attribute-sets="region-before"/>
          <fo:region-after region-name="even-index-footer" xsl:use-attribute-sets="region-after"/>
        </fo:simple-page-master>
      </xsl:if>
      
      <fo:simple-page-master master-name="index-odd" xsl:use-attribute-sets="simple-page-master">
        <fo:region-body xsl:use-attribute-sets="region-body__index.odd"/>
        <fo:region-before region-name="odd-index-header" xsl:use-attribute-sets="region-before"/>
        <fo:region-after region-name="odd-index-footer" xsl:use-attribute-sets="region-after"/>
      </fo:simple-page-master>
      
      <!--GLOSSARY simple masters-->
      <fo:simple-page-master master-name="glossary-first" xsl:use-attribute-sets="simple-page-master">
        <fo:region-body xsl:use-attribute-sets="region-body.odd"/>
        <fo:region-before region-name="odd-glossary-header" xsl:use-attribute-sets="region-before"/>
        <fo:region-after region-name="odd-glossary-footer" xsl:use-attribute-sets="region-after"/>
      </fo:simple-page-master>
      
      <xsl:if test="$mirror-page-margins">
        <fo:simple-page-master master-name="glossary-even" xsl:use-attribute-sets="simple-page-master">
          <fo:region-body xsl:use-attribute-sets="region-body.even"/>
          <fo:region-before region-name="even-glossary-header" xsl:use-attribute-sets="region-before"/>
          <fo:region-after region-name="even-glossary-footer" xsl:use-attribute-sets="region-after"/>
        </fo:simple-page-master>
      </xsl:if>
      
      <fo:simple-page-master master-name="glossary-odd" xsl:use-attribute-sets="simple-page-master">
        <fo:region-body xsl:use-attribute-sets="region-body.odd"/>
        <fo:region-before region-name="odd-glossary-header" xsl:use-attribute-sets="region-before"/>
        <fo:region-after region-name="odd-glossary-footer" xsl:use-attribute-sets="region-after"/>
      </fo:simple-page-master>
      
      
      <!--Sequences-->
      
      <xsl:call-template name="generate-page-sequence-master">
        <xsl:with-param name="master-name" select="'toc-sequence'"/>
        <xsl:with-param name="master-reference" select="'toc'"/>
      </xsl:call-template>
      <xsl:call-template name="generate-page-sequence-master">
        <xsl:with-param name="master-name" select="'body-sequence'"/>
        <xsl:with-param name="master-reference" select="'body'"/>
      </xsl:call-template>
      <xsl:call-template name="generate-page-sequence-master">
        <xsl:with-param name="master-name" select="'ditamap-body-sequence'"/>
        <xsl:with-param name="master-reference" select="'body'"/>
        <xsl:with-param name="first" select="false()"/>
        <xsl:with-param name="last" select="false()"/>
      </xsl:call-template>
      <xsl:call-template name="generate-page-sequence-master">
        <xsl:with-param name="master-name" select="'index-sequence'"/>
        <xsl:with-param name="master-reference" select="'index'"/>
        <xsl:with-param name="last" select="false()"/>
      </xsl:call-template>
      <xsl:call-template name="generate-page-sequence-master">
        <xsl:with-param name="master-name" select="'front-matter'"/>
        <xsl:with-param name="master-reference" select="'front-matter'"/>
      </xsl:call-template>
      <xsl:call-template name="generate-page-sequence-master">
        <xsl:with-param name="master-name" select="'glossary-sequence'"/>
        <xsl:with-param name="master-reference" select="'glossary'"/>
        <xsl:with-param name="last" select="false()"/>
      </xsl:call-template>
    </fo:layout-master-set>
  </xsl:template>  
    
</xsl:stylesheet>