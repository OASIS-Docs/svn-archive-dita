<?xml version='1.0'?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:fo="http://www.w3.org/1999/XSL/Format"
    version="1.1">


  <xsl:param name="hwDocumentTitle">Improved glossary and terminology handling</xsl:param>
  <xsl:param name="hwSuperTitle">An OASIS DITA Technical Committee Publication</xsl:param>
  <xsl:param name="hwAuthor">Member of the OASIS DITA TC</xsl:param>
  <xsl:param name="hwBehalfOf">On behalf of the OASIS DITA Technical Committee</xsl:param>
  <xsl:param name="hwTitlePrefix"></xsl:param>
  <xsl:param name="hwReleaseDate">19 January 2010</xsl:param>


  <xsl:include href="custom_oasis_toc.xsl"/>


  <xsl:template match="*[contains(@class, ' bookmap/bookmeta ')]">
    <fo:block-container xsl:use-attribute-sets="__frontmatter__owner__container">
      <fo:block >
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
    <fo:block xsl:use-attribute-sets="copyright">
    </fo:block>
  </xsl:template>



  <xsl:template name="createFrontMatter">
    <fo:page-sequence master-reference="front-matter" format="1" xsl:use-attribute-sets="__force__page__count">
      <xsl:call-template name="insertFrontMatterStaticContents"/>
      <fo:flow flow-name="xsl-region-body">
        <fo:block xsl:use-attribute-sets="__frontmatter">
          <fo:block xsl:use-attribute-sets="__hw_supertitle">
            <xsl:value-of select="$hwSuperTitle" />
          </fo:block>
          <!-- set the title -->
          <fo:block xsl:use-attribute-sets="__frontmatter__title">
            <xsl:choose>
              <xsl:when test="//*[contains(@class,' bkinfo/bkinfo ')][1]">
                <xsl:apply-templates select="//*[contains(@class,' bkinfo/bkinfo ')][1]/*[contains(@class,' topic/title ')]/node()"/>
              </xsl:when>
              <xsl:when test="//*[contains(@class, ' map/map ')]/@title">
                <xsl:value-of select="//*[contains(@class, ' map/map ')]/@title"/>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="$hwTitlePrefix" />
                <xsl:value-of select="/descendant::*[contains(@class, ' topic/topic ')][1]/*[contains(@class, ' topic/title ')]"/>
              </xsl:otherwise>
            </xsl:choose>
          </fo:block>

          <!-- set the subtitle -->
          <xsl:apply-templates select="//*[contains(@class,' bkinfo/bkinfo ')][1]/*[contains(@class,' bkinfo/bktitlealts ')]/*[contains(@class,' bkinfo/bksubtitle ')]"/>

          <fo:block xsl:use-attribute-sets="__frontmatter__owner">
            <xsl:choose>
              <xsl:when test="//*[contains(@class,' bkinfo/bkowner ')]">
                <xsl:apply-templates select="//*[contains(@class,' bkinfo/bkowner ')]"/>
              </xsl:when>
              <xsl:otherwise>
                <!--                                <xsl:apply-templates select="$map/*[contains(@class, ' map/topicmeta ')]"/>-->
                <xsl:value-of select="$hwAuthor" />
                <fo:block padding-top="0mm">
                  <xsl:value-of select="$hwBehalfOf" />
                </fo:block>
                <fo:block padding-top="15mm">
                  <xsl:text>Date: </xsl:text>
                  <xsl:value-of select="$hwReleaseDate" />
                  <!--						               <xsl:call-template name="insertVariable">
										<xsl:with-param name="theVariableID" select="'Publication Date'"/>
									</xsl:call-template>-->
                </fo:block>

              </xsl:otherwise>
            </xsl:choose>
          </fo:block>

        </fo:block>

        <xsl:call-template name="processCopyrigth"/>

      </fo:flow>
    </fo:page-sequence>
    <xsl:call-template name="createNotices"/>
  </xsl:template>

  <xsl:template name="evenFooter">
    <fo:block xsl:use-attribute-sets="__body__even__footer">
      <xsl:call-template name="insertVariable">
        <xsl:with-param name="theVariableID" select="'Body even footer'"/>
        <xsl:with-param name="theParameters">
          <heading>
            <fo:inline xsl:use-attribute-sets="__body__even__footer__heading">
              <fo:retrieve-marker retrieve-class-name="current-header"/>
            </fo:inline>
          </heading>
          <pagenum>
            <fo:inline xsl:use-attribute-sets="__body__even__footer__pagenum">
              <fo:page-number/>
            </fo:inline>
          </pagenum>
        </xsl:with-param>
      </xsl:call-template>
      <xsl:text>Last revision </xsl:text>
      <xsl:value-of select="$hwReleaseDate"/>
    </fo:block>
  </xsl:template>

  <xsl:template name="oddFooter">
    <fo:block xsl:use-attribute-sets="__body__odd__footer">
      <xsl:call-template name="insertVariable">
        <xsl:with-param name="theVariableID" select="'Body odd footer'"/>
        <xsl:with-param name="theParameters">
          <heading>
            <fo:inline xsl:use-attribute-sets="__body__odd__footer__heading">
              <fo:retrieve-marker retrieve-class-name="current-header"/>
            </fo:inline>
          </heading>
          <pagenum>
            <fo:inline xsl:use-attribute-sets="__body__odd__footer__pagenum">
              <fo:page-number/>
            </fo:inline>
          </pagenum>
        </xsl:with-param>
      </xsl:call-template>
    </fo:block>
  </xsl:template>
  
  <xsl:template name="insertBodyEvenFooter">
    <fo:static-content flow-name="even-body-footer">
      <xsl:call-template name="evenFooter"/>
    </fo:static-content>
  </xsl:template>

  <xsl:template name="insertIndexEvenFooter">
    <fo:static-content flow-name="even-index-footer">
      <xsl:call-template name="evenFooter"/>
    </fo:static-content>
  </xsl:template>

  <xsl:template name="insertBodyOddFooter">
    <fo:static-content flow-name="odd-body-footer">
      <xsl:call-template name="oddFooter"/>
    </fo:static-content>
  </xsl:template>

  <xsl:template name="insertIndexOddFooter">
    <fo:static-content flow-name="odd-index-footer">
      <xsl:call-template name="oddFooter"/>
    </fo:static-content>
  </xsl:template>

  <xsl:template name="insertIndexFirstFooter">
    <fo:static-content flow-name="first-index-footer">
      <xsl:call-template name="oddFooter"/>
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
        <xsl:value-of select="$hwDocumentTitle" />
      </fo:block>
    </fo:static-content>
  </xsl:template>

  <!-- The following block modifies commons.xsl, to ensure that TOC page number references to section titles are rendered -->

  <xsl:template match="*[contains(@class,' topic/section ')]/*[contains(@class,' topic/title ')]">
    <fo:block xsl:use-attribute-sets="section.title" id="{@id}">
      <fo:inline id="{concat('_OPENTOPIC_TOC_PROCESSING_', generate-id(..))}"/>
      <xsl:call-template name="getTitle"/>
    </fo:block>
  </xsl:template>


  <xsl:template match="*" mode="processTopicTitle">
    <xsl:variable name="level" select="count(ancestor::*[contains(@class,' topic/topic ')])"/>
    <xsl:variable name="attrSet1">
      <xsl:call-template name="createTopicAttrsName">
        <xsl:with-param name="theCounter" select="$level"/>
      </xsl:call-template>
    </xsl:variable>
    <xsl:variable name="attrSet2" select="concat($attrSet1, '__content')"/>
    <fo:block id="{@id}">
      <xsl:call-template name="processAttrSetReflection">
        <xsl:with-param name="attrSet" select="$attrSet1"/>
        <xsl:with-param name="path" select="'../../cfg/fo/attrs/commons-attr.xsl'"/>
      </xsl:call-template>
      <fo:block>
        <xsl:call-template name="processAttrSetReflection">
          <xsl:with-param name="attrSet" select="$attrSet2"/>
          <xsl:with-param name="path" select="'../../cfg/fo/attrs/commons-attr.xsl'"/>
        </xsl:call-template>
        <fo:inline id="{parent::node()/@id}"/>
        <fo:inline id="{concat('_OPENTOPIC_TOC_PROCESSING_', generate-id(..))}"/>
        <!-- added by William on 2009-07-02 for indexterm bug:2815485 start-->
        <xsl:call-template name="pullPrologIndexTerms"/>
        <!-- added by William on 2009-07-02 for indexterm bug:2815485 end-->
        <xsl:call-template name="getTitle"/>
      </fo:block>
    </fo:block>
    <xsl:if test="$level = 1">
      <fo:block>
        <fo:marker marker-class-name="current-header">
          <xsl:call-template name="getTitle"/>
        </fo:marker>
      </fo:block>
    </xsl:if>
    <xsl:if test="$level = 2">
      <!-- Jan06-2010 Suite: adding keep-with-next to avoid widowed headings.-->
      <fo:block keep-with-next="always">
        <fo:marker marker-class-name="current-h2">
          <xsl:call-template name="getTitle"/>
        </fo:marker>
      </fo:block>
    </xsl:if>
  </xsl:template>

</xsl:stylesheet>