<?xml version='1.0'?>
<!-- Eberlein: Changed spacing for cover page errata rev marking -->
<!-- Tagsmiths: Added 'xs' namespace, changed XSLT version to 2.0 -02oct13-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema" xmlns:fo="http://www.w3.org/1999/XSL/Format"
  xmlns:rx="http://www.renderx.com/XSL/Extensions"
  xmlns:axf="http://www.antennahouse.com/names/XSL/Extensions"
  xmlns:dita2xslfo="http://dita-ot.sourceforge.net/ns/200910/dita2xslfo"
  xmlns:exsl="http://exslt.org/common" xmlns:exslf="http://exslt.org/functions"
  xmlns:suitesol="http://suite-sol.com/namespaces/mapcounts"
  xmlns:opentopic-func="http://www.idiominc.com/opentopic/exsl/function"
  xmlns:ot-placeholder="http://suite-sol.com/namespaces/ot-placeholder"
  extension-element-prefixes="exsl"
  exclude-result-prefixes="ot-placeholder opentopic-func exslf exsl dita2xslfo suitesol"
  version="2.0">

  <!-- Tagsmiths: Changed import to include. The keyword template added on 03nov16
       was taking precedence over the templates in xml-d2fo.xsl. 07dec16-->
  <xsl:include href="xml-d2fo.xsl"/>

  <!-- BASIC avoids pushing the chapter and appendix topics to the right
       half of the page and creating a mini-toc. -->
  <xsl:param name="chapterLayout">BASIC</xsl:param>
  <!-- Include reltable based links and hard-coded links, but not family links. -->
  <xsl:param name="includeRelatedLinks">nofamily</xsl:param>

  <xsl:param name="oasisDitaUri">http://docs.oasis-open.org/dita/dita</xsl:param>

  <!-- Tagsmiths: The following paramaters are components used for oasis naming conventions. 15jun16 -->
  <xsl:param name="errata-num"/>
  <xsl:param name="stage-abbrev"/>
  <xsl:param name="revision-num"/>
  <xsl:param name="outputfilebasename"/>
  <xsl:param name="part-number"/>
  <xsl:param name="spec-release-type"/>


  <xsl:include href="custom_oasis_toc.xsl"/>

  <xsl:include href="../layout-masters_oasis.xsl"/>


  <xsl:variable name="specSubtitle2"
    select="
      /*[contains(@class, ' bookmap/bookmap ')]/*
      /*[contains(@class, ' bookmap/booktitle ')]
      /*[contains(@class, ' bookmap/booktitlealt ')][@outputclass = 'specificationSubtitle2']"/>


  <!-- XML Exchange Table Model Document Type Definition default is 1 -->
  <xsl:variable name="table.rowsep-default" select="'1'"/>
  <!-- XML Exchange Table Model Document Type Definition default is 1 -->
  <xsl:variable name="table.colsep-default" select="'1'"/>

  <!-- The following variables store content captured in the oasis cover topic in data elements. 
       The variable names correspond to the type attributes of the data elements in the oasis cover topic. -->

  <xsl:variable name="short-title">
    <xsl:value-of
      select="
        /*[contains(@class, ' bookmap/bookmap ')]/*
        /*[contains(@class, ' bookmap/booktitle ')]
        /*[contains(@class, ' bookmap/booktitlealt ')][@outputclass = 'specificationShorttitle']"
    />
  </xsl:variable>
  <xsl:variable name="tc-shortname">
    <xsl:value-of
      select="
        /*[contains(@class, ' bookmap/bookmap ')]/*
        /*[contains(@class, ' bookmap/bookmeta ')]
        /*[contains(@class, ' topic/data ')][@outputclass = 'tcShortName']"
    />
  </xsl:variable>
  <xsl:variable name="copyright-year">
    <xsl:choose>
      <xsl:when
        test="
          normalize-space((
          /*[contains(@class, ' bookmap/bookmap ')]/*
          /*[contains(@class, ' bookmap/bookmeta ')]
          /*[contains(@class, ' bookmap/bookrights ')]
          /*[contains(@class, ' bookmap/copyrlast ')]
          /*[contains(@class, ' bookmap/year ')])) = ''">
        <xsl:value-of
          select="
            /*[contains(@class, ' bookmap/bookmap ')]/*
            /*[contains(@class, ' bookmap/bookmeta ')]
            /*[contains(@class, ' bookmap/bookrights ')]
            /*[contains(@class, ' bookmap/copyrfirst ')]
            /*[contains(@class, ' bookmap/year ')]"
        />
      </xsl:when>
      <xsl:otherwise>
        <xsl:value-of
          select="
            /*[contains(@class, ' bookmap/bookmap ')]/*
            /*[contains(@class, ' bookmap/bookmeta ')]
            /*[contains(@class, ' bookmap/bookrights ')]
            /*[contains(@class, ' bookmap/copyrlast ')]
            /*[contains(@class, ' bookmap/year ')]"
        />
      </xsl:otherwise>
    </xsl:choose>
  </xsl:variable>
  <xsl:variable name="oasis-date">
    <xsl:value-of
      select="
        /*[contains(@class, ' bookmap/bookmap ')]/*
        /*[contains(@class, ' bookmap/booktitle ')]
        /*[contains(@class, ' bookmap/booktitlealt ')][@outputclass = 'specificationApproved']"
    />
  </xsl:variable>

  <xsl:variable name="ditaversion">
    <xsl:value-of select="$outputfilebasename"/>
  </xsl:variable>

  <xsl:variable name="ditaproduct">
    <xsl:text>Standards Track Work Product</xsl:text>
  </xsl:variable>

  <!-- Tagsmiths: The getTitleNumber template uses this global variable
       to adjust its chapter count. -29oct13 -->
  <xsl:variable name="numberOfNoticeTopics">
    <xsl:value-of
      select="
        count(/*[contains(@class, ' bookmap/bookmap ')]/*
        /*[contains(@class, ' bookmap/frontmatter ')]
        /*[contains(@class, ' bookmap/notices ')]
        /*)"
    />
  </xsl:variable>

  <!-- Tagsmiths: The filter module is wrongly populating topicref/text(). This hack suppresses that text(). -03mar14 -->
  <xsl:template match="*[contains(@class, ' map/topicref ')]/text()" mode="topicref-validation"/>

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

  <!-- have to deal with xrefs in data elements ??-->
  <!-- The following template escapes default handling of the oasis cover topic, which removes it from the output document  -->
  <xsl:template
    match="*[contains(@class, ' bookmap/bookmap ')]/*[contains(@class, ' topic/topic ')][@outputclass = 'cover']"
    priority="10"/>
  <xsl:template
    match="*[contains(@class, ' bookmap/bookmap ')]/*[contains(@class, ' topic/topic ')][@outputclass = 'frontmatternotices']"
    priority="10"/>

  <!-- Tagsmiths: The next several templates with mode="cover" are responsible for outputting
    the cover topic -29oct13 -->

  <xsl:template match="*[contains(@class, ' topic/topic ') and contains(@outputclass, 'cover')]"
    mode="cover">
    <xsl:apply-templates mode="cover"/>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/author ')]" mode="cover notices">
    <!-- Suppress the cover topic's title -->
  </xsl:template>

  <xsl:template
    match="*[contains(@class, ' topic/topic ') and contains(@outputclass, 'cover')]/*[contains(@class, ' topic/title ')]"
    mode="cover">
    <fo:block xsl:use-attribute-sets="oasis-h3">
      <xsl:value-of select="."/>
    </fo:block>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/section ')]" mode="cover">
    <xsl:for-each select="*">
      <xsl:choose>
        <xsl:when test="contains(@class, ' topic/title ')">
          <fo:block
            xsl:use-attribute-sets="cover_category_label cover_category_label_spacing oasis-head"
            ><xsl:apply-templates/>:</fo:block>
        </xsl:when>
        <xsl:when test="contains(@class, ' topic/dl ')">
          <xsl:apply-templates select="." mode="cover"/>
        </xsl:when>
        <xsl:otherwise>
          <fo:block xsl:use-attribute-sets="frontmatter-indent">
            <xsl:apply-templates select="."/>
          </fo:block>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:for-each>
  </xsl:template>

  <!-- Tagsmiths: The next several templates with mode="notices" are responsible for outputting
    the notices topic -29oct13 -->
  <xsl:template match="*[contains(@class, ' topic/dl ')]" mode="cover">
    <xsl:apply-templates mode="cover"/>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/dlentry ')]" mode="cover">
    <fo:block xsl:use-attribute-sets="frontmatter-indent">
      <xsl:apply-templates mode="cover"/>
    </fo:block>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/dt ')]" mode="cover">
    <fo:block xsl:use-attribute-sets="dlentry.dt__content.cover">
      <xsl:apply-templates/>
    </fo:block>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/dd ')]" mode="cover">
    <fo:block>
      <xsl:attribute name="margin-left">.15in</xsl:attribute>
      <xsl:apply-templates/>
    </fo:block>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/section ')]" mode="notices">
    <xsl:for-each select="*">
      <xsl:choose>
        <xsl:when test="contains(@class, ' topic/title ')">
          <fo:block
            xsl:use-attribute-sets="cover_category_label cover_category_label_spacing oasis-head"
            ><xsl:apply-templates/>:</fo:block>
        </xsl:when>
        <xsl:otherwise>
          <fo:block>
            <xsl:apply-templates select="."/>
          </fo:block>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:for-each>
  </xsl:template>

  <xsl:template
    match="*[contains(@class, ' topic/topic ') and contains(@outputclass, 'frontmatternotices')]"
    mode="notices">
    <xsl:apply-templates mode="notices"/>
  </xsl:template>
  <xsl:template
    match="*[contains(@class, ' topic/topic ') and contains(@outputclass, 'frontmatternotices')]/*[contains(@class, ' topic/title ')]"
    mode="notices">
    <fo:block xsl:use-attribute-sets="oasis-h2">
      <xsl:apply-templates/>
    </fo:block>
    <!-- Suppress the cover topic's title -->
  </xsl:template>

  <!-- Tagsmiths: Need to override italics on link for cover-page -29oct13 -->
  <xsl:template match="*[contains(@class, ' topic/xref ')]" name="topic.xref">
    <fo:inline>
      <xsl:call-template name="commonattributes"/>
    </fo:inline>
    <xsl:variable name="destination" select="opentopic-func:getDestinationId(@href)"/>
    <xsl:variable name="element" select="key('key_anchor', $destination)[1]"/>
    <xsl:variable name="referenceTitle">
      <xsl:apply-templates select="." mode="insertReferenceTitle">
        <xsl:with-param name="href" select="@href"/>
        <xsl:with-param name="titlePrefix" select="''"/>
        <xsl:with-param name="destination" select="$destination"/>
        <xsl:with-param name="element" select="$element"/>
      </xsl:apply-templates>
    </xsl:variable>
    <!-- Tagsmiths: Assign different attribute set when processing cover. -30oct13-->
    <xsl:choose>
      <xsl:when test="ancestor::*[contains(@outputclass, 'cover')]">
        <fo:basic-link xsl:use-attribute-sets="cover_xref">
          <xsl:call-template name="xref_guts">
            <xsl:with-param name="destination" select="$destination"/>
            <xsl:with-param name="element" select="$element"/>
            <xsl:with-param name="referenceTitle" select="$referenceTitle"/>
          </xsl:call-template>
        </fo:basic-link>
      </xsl:when>
      <xsl:otherwise>
        <fo:basic-link xsl:use-attribute-sets="xref">
          <xsl:call-template name="xref_guts">
            <xsl:with-param name="destination" select="$destination"/>
            <xsl:with-param name="element" select="$element"/>
            <xsl:with-param name="referenceTitle" select="$referenceTitle"/>
          </xsl:call-template>
        </fo:basic-link>
      </xsl:otherwise>
    </xsl:choose>
    <xsl:if
      test="
        not(@scope = 'external' or @format = 'html')
        and not($referenceTitle = '')
        and not($element[contains(@class, ' topic/fn ')])
        and not(contains($element/@class, ' topic/dlentry '))
        and not(ancestor::*[@outputclass = 'models'])">
      <!-- SourceForge bug 1880097: should not include page number when xref includes author specified text -->
      <!-- Tagsmiths: Suppress page number for xref to dlentry. 28may14 -->
      <xsl:call-template name="insertPageNumberCitation">
        <xsl:with-param name="destination" select="$destination"/>
        <xsl:with-param name="element" select="$element"/>
      </xsl:call-template>
    </xsl:if>
  </xsl:template>

  <!-- Tagsmiths: Factored out this code to support conditional assignment of attribute set in xref. -30oct13-->
  <xsl:template name="xref_guts">
    <xsl:param name="destination"/>
    <xsl:param name="element"/>
    <xsl:param name="referenceTitle"/>
    <xsl:call-template name="buildBasicLinkDestination">
      <xsl:with-param name="scope" select="@scope"/>
      <xsl:with-param name="format" select="@format"/>
      <xsl:with-param name="href" select="@href"/>
    </xsl:call-template>
    <xsl:choose>
      <xsl:when test="not(@scope = 'external' or @format = 'html') and not($referenceTitle = '')">
        <xsl:copy-of select="$referenceTitle"/>
      </xsl:when>
      <xsl:when
        test="not(@scope = 'external' or @format = 'html' or ancestor::*[@outputclass = 'models'])">
        <xsl:call-template name="insertPageNumberCitation">
          <xsl:with-param name="isTitleEmpty" select="'yes'"/>
          <xsl:with-param name="destination" select="$destination"/>
          <xsl:with-param name="element" select="$element"/>
        </xsl:call-template>
      </xsl:when>
      <xsl:otherwise>
        <xsl:choose>
          <xsl:when test="*[not(contains(@class, ' topic/desc '))] | text()">
            <xsl:apply-templates select="*[not(contains(@class, ' topic/desc '))] | text()"/>
          </xsl:when>
          <xsl:otherwise>
            <xsl:value-of select="@href"/>
          </xsl:otherwise>
        </xsl:choose>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <!-- Tagsmiths override sl for outputclass=no-indent used in cover. Also, fire keep
    rule when sl is in cover. -30oct13 -->
  <xsl:template name="insertPageNumberCitation">
    <xsl:param name="isTitleEmpty"/>
    <xsl:param name="destination"/>
    <xsl:param name="element"/>

    <xsl:choose>
      <xsl:when test="not($element) or ($destination = '')"/>
      <xsl:when test="$isTitleEmpty">
        <fo:inline>
          <xsl:call-template name="insertVariable">
            <xsl:with-param name="theVariableID" select="'Page'"/>
            <xsl:with-param name="theParameters">
              <pagenum>
                <fo:inline>
                  <fo:page-number-citation ref-id="{$destination}"/>
                </fo:inline>
              </pagenum>
            </xsl:with-param>
          </xsl:call-template>
        </fo:inline>
      </xsl:when>
      <xsl:otherwise>
        <fo:inline xsl:use-attribute-sets="pagenum">
          <xsl:call-template name="insertVariable">
            <xsl:with-param name="theVariableID" select="'On the page'"/>
            <xsl:with-param name="theParameters">
              <pagenum>
                <fo:inline>
                  <fo:page-number-citation ref-id="{$destination}"/>
                </fo:inline>
              </pagenum>
            </xsl:with-param>
          </xsl:call-template>
        </fo:inline>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <!-- Tagsmiths override p for outputclass=no-space-before used on cover. -30oct13 -->
  <xsl:template match="*[contains(@class, ' topic/xref ')][@type = 'fn']" priority="2">
    <xsl:variable name="href-fragment" select="substring-after(@href, '#')"/>
    <xsl:variable name="footnote-target"
      select="
        //*[contains(@class, ' topic/fn ')]
        [@id = substring-after($href-fragment, '/')]
        [ancestor::*[contains(@class, ' topic/topic ')]
        [1]/@id = substring-before($href-fragment, '/')]"/>
    <xsl:variable name="destination" select="opentopic-func:getDestinationId(@href)"/>
    <xsl:variable name="element" select="key('key_anchor', $destination)[1]"/>
    <xsl:variable name="referenceTitle">
      <xsl:apply-templates select="$footnote-target" mode="footnote-callout"/>
    </xsl:variable>
    <!-- Tagsmiths: Make callout an active link. 05jun15 -->
    <fo:basic-link xsl:use-attribute-sets="xref">
      <xsl:call-template name="xref_guts">
        <xsl:with-param name="destination" select="$destination"/>
        <xsl:with-param name="element" select="$element"/>
        <xsl:with-param name="referenceTitle" select="$referenceTitle"/>
      </xsl:call-template>
    </fo:basic-link>
  </xsl:template>


  <!-- Tagsmiths: Overriding topic/ph here was causing templates in the highlights
       domain to loose precedence to this template. Using the ph element name here
       prevents that from happening. The topic/ph match in commons.xsl will still fire
       for specializations of ph that depend upon it. 22aug16-->
  <xsl:template match="ph">
    <xsl:choose>
      <xsl:when test="contains(@outputclass, 'revised')">
        <fo:inline xsl:use-attribute-sets="ph revised">
          <xsl:call-template name="commonattributes"/>
          <xsl:apply-templates/>
        </fo:inline>
      </xsl:when>
      <xsl:otherwise>
        <fo:inline xsl:use-attribute-sets="ph">
          <xsl:call-template name="commonattributes"/>
          <xsl:apply-templates/>
        </fo:inline>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <!-- Tagsmiths: Add line-through. 11aug16 -->
  <xsl:template match="*[contains(@class, ' hi-d/line-through ')]">
    <fo:inline xsl:use-attribute-sets="line-through">
      <xsl:call-template name="commonattributes"/>
      <xsl:apply-templates/>
    </fo:inline>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/fn ')]" mode="footnote-callout">
    <fo:inline xsl:use-attribute-sets="fn__callout">
      <xsl:choose>
        <xsl:when test="@callout">
          <xsl:value-of select="@callout"/>
        </xsl:when>
        <xsl:otherwise>
          <xsl:number level="any" count="*[contains(@class, ' topic/fn ') and not(@callout)]"/>
        </xsl:otherwise>
      </xsl:choose>

    </fo:inline>
  </xsl:template>

  <!-- Tagsmiths override sl for outputclass=no-indent used in cover. Also, fire keep
    rule when sl is in cover. -30oct13 -->
  <xsl:template match="*[contains(@class, ' ut-d/imagemap ')]">
    <fo:inline>
      <xsl:call-template name="commonattributes"/>
    </fo:inline>
    <xsl:apply-templates select="*[contains(@class, ' topic/image ')]"/>
    <!-- Tagsmiths: Suppress the numbered list for xrefs in the imagemap. 17jun15 -->
    <!--<fo:list-block xsl:use-attribute-sets="ol">
      <xsl:apply-templates select="*[contains(@class,' ut-d/area ')]"/>
    </fo:list-block>-->
  </xsl:template>

  <!-- Tagsmiths override sl for outputclass=no-indent used in cover. Also, fire keep
    rule when sl is in cover. -30oct13 -->
  <xsl:template match="*[contains(@class, ' topic/sl ')]">
    <xsl:choose>
      <xsl:when test="@outputclass = 'no-indent'">
        <fo:list-block xsl:use-attribute-sets="cover_sl">
          <xsl:call-template name="commonattributes"/>
          <xsl:apply-templates/>
        </fo:list-block>
      </xsl:when>
      <xsl:otherwise>
        <fo:list-block xsl:use-attribute-sets="sl">
          <xsl:if test="ancestor::*[@outputclass = 'cover']">
            <xsl:attribute name="keep-with-previous.within-page">always</xsl:attribute>
          </xsl:if>
          <xsl:call-template name="commonattributes"/>
          <xsl:apply-templates/>
        </fo:list-block>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <!-- Tagsmiths override p for outputclass=no-space-before used on cover. -30oct13 -->
  <xsl:template match="*[contains(@class, ' topic/p ')]">
    <xsl:choose>
      <xsl:when
        test="
          ancestor::*[contains(@class, ' topic/topic ')][@outputclass = 'cover'] and
          preceding-sibling::*[contains(@class, ' topic/title ')]">
        <fo:block xsl:use-attribute-sets="cover_p">
          <xsl:call-template name="commonattributes"/>
          <xsl:apply-templates/>
        </fo:block>
      </xsl:when>
      <xsl:otherwise>
        <fo:block xsl:use-attribute-sets="p">
          <xsl:call-template name="commonattributes"/>
          <xsl:apply-templates/>
        </fo:block>
      </xsl:otherwise>
    </xsl:choose>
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
  <xsl:template match="*[contains(@class, ' topic/author ')]">
    <fo:block xsl:use-attribute-sets="author">
      <xsl:apply-templates/>
    </fo:block>
  </xsl:template>
  <xsl:template match="*[contains(@class, ' bookmap/copyrlast ')]">
    <fo:block xsl:use-attribute-sets="copyright"> </fo:block>
  </xsl:template>

  <xsl:template name="createFrontMatter">
    <xsl:variable name="tcPage">
      <xsl:choose>
        <xsl:when
          test="
            /*[contains(@class, ' bookmap/bookmap ')]/*
            /*[contains(@class, ' bookmap/bookmeta ')]
            /*[contains(@class, ' topic/data ')][@outputclass = 'technicalCommittee']/@href">
          <xsl:value-of
            select="
              /*[contains(@class, ' bookmap/bookmap ')]/*
              /*[contains(@class, ' bookmap/bookmeta ')]
              /*[contains(@class, ' topic/data ')][@outputclass = 'technicalCommittee']/@href"
          />
        </xsl:when>
        <xsl:otherwise>http://www.oasis-open.org/committees/<xsl:value-of select="$tc-shortname"
          /></xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
    <xsl:variable name="tcIpr">
      <xsl:choose>
        <xsl:when
          test="
            /*[contains(@class, ' bookmap/bookmap ')]/*
            /*[contains(@class, ' bookmap/bookmeta ')]
            /*[contains(@class, ' topic/data ')][@outputclass = 'iprPolicy']/@href">
          <xsl:value-of
            select="
              /*[contains(@class, ' bookmap/bookmap ')]/*
              /*[contains(@class, ' bookmap/bookmeta ')]
              /*[contains(@class, ' topic/data ')][@outputclass = 'iprPolicy']/@href"
          />
        </xsl:when>
        <xsl:otherwise>http://www.oasis-open.org/committees/<xsl:value-of select="$tc-shortname"
          />/ipr.php</xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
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
          <xsl:apply-templates
            select="
              /*[contains(@class, ' bookmap/bookmap ')]/*
              /*[contains(@class, ' bookmap/booktitle ')]/*[contains(@class, ' bookmap/mainbooktitle ')]"
          />
        </fo:block>
        <!-- committe draft (h2)-->
        <fo:block xsl:use-attribute-sets="oasis-head oasis-h2">
          <fo:block>
            <xsl:value-of
              select="
                /*[contains(@class, ' bookmap/bookmap ')]/*
                /*[contains(@class, ' bookmap/booktitle ')]
                /*[contains(@class, ' bookmap/booktitlealt ')][@outputclass = 'specificationSubtitle1']"/>
            <xsl:choose>
              <!-- Part number less than zero means that this is the errata summary document. 11aug16 -->
              <xsl:when test="($part-number castable as xs:double) and number($part-number) &lt; 0">
                <xsl:choose>
                  <!-- It's a draft -->
                  <xsl:when
                    test="($revision-num castable as xs:double) and number($revision-num) > 0">
                    <fo:inline>
                      <xsl:value-of select="$spec-release-type"/>
                    </fo:inline>
                  </xsl:when>
                  <!-- It's final -->
                  <xsl:otherwise>
                    <fo:inline>OASIS Approved Errata</fo:inline>
                  </xsl:otherwise>
                </xsl:choose>
              </xsl:when>
              <xsl:when test="($errata-num castable as xs:double) and number($errata-num) > 0">
                <xsl:choose>
                  <xsl:when
                    test="($revision-num castable as xs:double) and number($revision-num) > 0">
                    <fo:inline xsl:use-attribute-sets="revised">
                      <xsl:text>► incorporating</xsl:text>
                      <xsl:if test="$stage-abbrev = 'csprd'">
                        <xsl:text> Public Review</xsl:text>
                      </xsl:if>
                      <xsl:text> Draft&#xa0;</xsl:text>
                      <xsl:value-of select="$revision-num"/>
                      <xsl:text> of Errata&#xa0;</xsl:text>
                      <xsl:value-of select="$errata-num"/>
                      <xsl:text>◄</xsl:text>
                    </fo:inline>
                  </xsl:when>
                <!-- The lack of a revision number implies that this is a final. -->
                  <xsl:otherwise>
                    <fo:inline xsl:use-attribute-sets="revised">
                      <xsl:text> ►incorporating Approved Errata◄</xsl:text>
                    </fo:inline>
                  </xsl:otherwise>
                </xsl:choose>
              </xsl:when>
            </xsl:choose>
            <!-- If this is an errata and the revision number is non-zero ... -->

          </fo:block>
          <xsl:if test="not(normalize-space($specSubtitle2) = '')">
            <fo:block>
              <xsl:value-of select="$specSubtitle2"/>
            </fo:block>
          </xsl:if>
        </fo:block>
        <!-- date (h2)-->
        <fo:block xsl:use-attribute-sets="cover_category_label oasis-head oasis-h2">
          <xsl:value-of
            select="
              /*[contains(@class, ' bookmap/bookmap ')]/*
              /*[contains(@class, ' bookmap/booktitle ')]
              /*[contains(@class, ' bookmap/booktitlealt ')][@outputclass = 'specificationApproved']"
          />
        </fo:block>
        <!-- Tagsmiths: Process the cover topic. -29oct13 -->
        <fo:block>
          <xsl:apply-templates
            select="/*[contains(@class, ' bookmap/bookmap ')]/*[contains(@class, ' topic/topic ')][@outputclass = 'cover']"
            mode="cover"/>
        </fo:block>
        <!-- Tagsmiths: Process the notices  topic. -29oct13 -->
        <fo:block page-break-before="always">
          <xsl:apply-templates
            select="/*[contains(@class, ' bookmap/bookmap ')]/*[contains(@class, ' topic/topic ')][@outputclass = 'frontmatternotices']"
            mode="notices"/>
        </fo:block>
      </fo:flow>
    </fo:page-sequence>
  </xsl:template>
  <xsl:template name="defaultHeader"> </xsl:template>
  <xsl:template name="insertTocOddHeader">
    <xsl:call-template name="defaultHeader"/>
  </xsl:template>
  <xsl:template name="insertTocEvenHeader">
    <xsl:call-template name="defaultHeader"/>
  </xsl:template>
  <xsl:template name="insertFrontMatterOddHeader">
    <xsl:call-template name="defaultHeader"/>
  </xsl:template>
  <xsl:template name="insertFrontMatterEvenHeader">
    <xsl:call-template name="defaultHeader"/>
  </xsl:template>
  <xsl:template name="insertBodyOddHeader">
    <xsl:call-template name="defaultHeader"/>
  </xsl:template>
  <xsl:template name="insertBodyEvenHeader">
    <xsl:call-template name="defaultHeader"/>
  </xsl:template>
  <xsl:template name="insertPrefaceOddHeader">
    <xsl:call-template name="defaultHeader"/>
  </xsl:template>
  <xsl:template name="insertPrefaceEvenHeader">
    <xsl:call-template name="defaultHeader"/>
  </xsl:template>
  <xsl:template name="insertIndexOddHeader">
    <xsl:call-template name="defaultHeader"/>
  </xsl:template>
  <xsl:template name="insertIndexEvenHeader">
    <xsl:call-template name="defaultHeader"/>
  </xsl:template>
  <!-- All pages use a new footer template called "defaultFooter" -->
  <xsl:template name="defaultFooter">
    <fo:block margin-left="0.8125in" margin-right="0.8125in" margin-bottom="0.18in">
      <fo:table width="100%">
        <fo:table-column/>
        <fo:table-column/>
        <fo:table-column/>
        <fo:table-body>
          <fo:table-row>
            <fo:table-cell>
              <!-- abbreviated document name -->
              <fo:block xsl:use-attribute-sets="__body__even__footer">
                <xsl:value-of select="$ditaversion"/>
              </fo:block>
            </fo:table-cell>
            <fo:table-cell>
              <!-- approval date -->
              <fo:block/>
            </fo:table-cell>
            <fo:table-cell>
              <!-- approval date -->
              <fo:block xsl:use-attribute-sets="__body__even__footer" text-align="right">
                <xsl:value-of select="$oasis-date"/>
              </fo:block>
            </fo:table-cell>
          </fo:table-row>
          <fo:table-row>
            <!-- copyright statement -->
            <fo:table-cell>
              <fo:block xsl:use-attribute-sets="__body__even__footer">
                <xsl:value-of select="$ditaproduct"/>
              </fo:block>
            </fo:table-cell>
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
                  <fo:page-number-citation-last ref-id="fo-root-do-not-change"/>
                  <!-- <fo:page-number-citation-last ref-id="fo-root-do-not-change"/> -->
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
  <xsl:template name="insertFrontMatterFirstFooter">
    <fo:static-content flow-name="first-frontmatter-footer">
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

  <!-- Tagsmiths: Replaced mode="processTopicTitle" with an override
       of the commons.xsl template that exists in OT 1.8M2 -02oct13
  -->
  <xsl:template name="insertFrontMatterEvenFooter">
    <fo:static-content flow-name="even-frontmatter-footer">
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>

  <!-- Tagsmiths: Replaced mode="processTopicTitle" with an override
       of the commons.xsl template that exists in OT 1.8M2 -02oct13
  -->
  <xsl:template match="*" mode="processTopicTitle">
    <!--the following overrides commons.xsl to ignore oasis cover and topics with
      @outputclass="appendix" (appendix topics will be handled separately)
    -->
    <xsl:choose>
      <xsl:when
        test="
          .[contains(@outputclass, 'cover') or
          contains(@outputclass, 'frontmatternotices') or
          contains(@outputclass, 'appendix')]"
        ><!-- Ignore it --></xsl:when>
      <xsl:otherwise>
        <xsl:variable name="level" as="xs:integer">
          <xsl:apply-templates select="." mode="get-topic-level"/>
        </xsl:variable>
        <xsl:variable name="attrSet1">
          <xsl:apply-templates select="." mode="createTopicAttrsName">
            <xsl:with-param name="theCounter" select="$level"/>
          </xsl:apply-templates>
        </xsl:variable>
        <xsl:variable name="attrSet2" select="concat($attrSet1, '__content')"/>
        <fo:block>
          <xsl:call-template name="commonattributes"/>
          <xsl:call-template name="processAttrSetReflection">
            <xsl:with-param name="attrSet" select="$attrSet1"/>
            <xsl:with-param name="path" select="'../../cfg/fo/attrs/commons-attr.xsl'"/>
          </xsl:call-template>
          <fo:block>
            <xsl:call-template name="processAttrSetReflection">
              <xsl:with-param name="attrSet" select="$attrSet2"/>
              <xsl:with-param name="path" select="'../../cfg/fo/attrs/commons-attr.xsl'"/>
            </xsl:call-template>
            <xsl:if test="$level = 1">
              <fo:marker marker-class-name="current-header">
                <!-- Tagsmiths: Replace all instances of mode="getTitle" with the older call to 
                  this file's customized version of the getTitle template. -03oct13 -->
                <!--<xsl:apply-templates select="." mode="getTitle"/>-->
                <xsl:call-template name="getTitle"/>
              </fo:marker>
            </xsl:if>
            <xsl:if test="$level = 2">
              <fo:marker marker-class-name="current-h2">
                <!--<xsl:apply-templates select="." mode="getTitle"/>-->
                <xsl:call-template name="getTitle"/>
              </fo:marker>
            </xsl:if>
            <fo:inline id="{parent::node()/@id}"/>
            <fo:inline>
              <xsl:attribute name="id">
                <xsl:call-template name="generate-toc-id">
                  <xsl:with-param name="element" select=".."/>
                </xsl:call-template>
              </xsl:attribute>
            </fo:inline>
            <xsl:call-template name="pullPrologIndexTerms"/>
            <!--<xsl:apply-templates select="." mode="getTitle"/>-->
            <xsl:call-template name="getTitle"/>
          </fo:block>
        </fo:block>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <!-- s.park 13 May 2010: added for numbering
  original: http://tech.groups.yahoo.com/group/dita-users/message/6084-->
  <!--
    Maximum level to which Topic titles are numbered.
    See "getTitleNumber" template below
  -->
  <xsl:key name="topicref-ids" match="*[contains(@class, ' map/topicref ')][@id]" use="@id"/>
  <xsl:variable name="topicTitle.numLevel">8</xsl:variable>
  <!-- getTitle template override. See demo\fo\xsl\fo\commons.xsl -->

  <xsl:template name="getTitle">
    <!-- get fully-processed title content
    by whatever mechanism -->
    <xsl:variable name="uniqueid" select="parent::*/@id"/>
    <xsl:variable name="titleNumber">
      <!-- Add title numbers to topic titles ONLY (section titles are ignored) -->
      <!-- Dont look at titles if thier parent topic is the oasis cover -->
      <!-- UPDATED BY RDA: Grab the number that was generated during pre-processing;
           ensures a match with XHTML, and avoids repeating the logic. -->
      <xsl:choose>
        <xsl:when test="not(parent::*[contains(@class, 'topic/topic')])">
          <!-- Not working on a topic title, no number -->
        </xsl:when>
        <xsl:when
          test="
            key('topicref-ids', $uniqueid)[1]
            /*[contains(@class, ' map/topicmeta ')]
            /*[contains(@class, ' topic/data ')][@name = 'topicid']
            /*[contains(@class, ' topic/data ')][@name = 'number']">
          <!-- Found the pre-generated number -->
          <xsl:value-of
            select="
              key('topicref-ids', $uniqueid)[1]
              /*[contains(@class, ' map/topicmeta ')]
              /*[contains(@class, ' topic/data ')][@name = 'topicid']
              /*[contains(@class, ' topic/data ')][@name = 'number']
              /@value"/>
          <xsl:text> </xsl:text>
        </xsl:when>
        <!-- If number could not be found, fall back to original processing -->
        <!-- When you are of appendix blood, call "getAppendixNumber"  -->
        <xsl:when test="ancestor::*[contains(@outputclass, 'appendix')]">
          <xsl:call-template name="getAppendixNumber"/>
        </xsl:when>
        <!-- When you are void of appendix blood, call "getTitleNumber"  -->
        <xsl:otherwise>
          <xsl:call-template name="getTitleNumber"/>
        </xsl:otherwise>
      </xsl:choose>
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

  <!-- Tagsmiths: revert to default template in OT 1.8.M2
  <!-\- Gets navigation title of current topic, used for bookmarks/TOC -\->
  <xsl:template name="getNavTitle">
    <!-\- topicNumber = the # of times this topic has appeared. When topicNumber=3,
           this copy of the topic is based on its third appearance in the map. -\->
    <xsl:param name="topicNumber"/>
    <xsl:variable name="id" select="@id"/>
    <xsl:variable name="topicref" select="$map//*[@id = $id]"/>

    <xsl:choose>
      <xsl:when
        test="$topicNumber!='' and
                          $topicref and
                          $topicref[position()=$topicNumber]/@locktitle='yes' and
                          $topicref[position()=$topicNumber]/@navtitle">
        <xsl:if
          test="key('topicref-ids',$id)[number($topicNumber)]/*[contains(@class,' map/topicmeta ')]
                   /*[contains(@class,' topic/data ')][@name='topicid']
                   /*[contains(@class,' topic/data ')][@name='number']">
          <!-\- Found the pre-generated number -\->
          <xsl:value-of
            select="key('topicref-ids',$id)[number($topicNumber)]/*[contains(@class,' map/topicmeta ')]
                   /*[contains(@class,' topic/data ')][@name='topicid']
                   /*[contains(@class,' topic/data ')][@name='number']
                   /@value"/>
          <xsl:text> </xsl:text>
        </xsl:if>
        <xsl:value-of select="$topicref[position()=$topicNumber]/@navtitle"/>
      </xsl:when>
      <xsl:when
        test="$topicNumber='' and $topicref and $topicref/@locktitle='yes' and $topicref/@navtitle">
        <xsl:if
          test="key('topicref-ids',$id)/*[contains(@class,' map/topicmeta ')]
                   /*[contains(@class,' topic/data ')][@name='topicid']
                   /*[contains(@class,' topic/data ')][@name='number']">
          <!-\- Found the pre-generated number -\->
          <xsl:value-of
            select="key('topicref-ids',$id)/*[contains(@class,' map/topicmeta ')]
                   /*[contains(@class,' topic/data ')][@name='topicid']
                   /*[contains(@class,' topic/data ')][@name='number']
                   /@value"/>
          <xsl:text> </xsl:text>
        </xsl:if>
        <xsl:value-of select="$topicref/@navtitle"/>
      </xsl:when>
      <xsl:otherwise>
        <xsl:for-each select="child::*[contains(@class,' topic/title ')]">
          <xsl:call-template name="getTitle"/>
        </xsl:for-each>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>-->
  <!-- When you are of appendix blood, your ancestor count should be one less than the sum of your topic ancestors. Your number should be prefixed by the word "Appendix", and the format numbering for descendants must be alpha.num.num.num..... -->
  <!-- Tagsmiths: Reworked this template. -03oct13 -->
  <xsl:template name="getAppendixNumber">
    <xsl:variable name="level" select="ancestor-or-self::*[contains(@class, ' topic/topic ')]"/>
    <xsl:if test="not(count($level) &gt; $topicTitle.numLevel)">
      <xsl:choose>
        <xsl:when test="count($level) = 1">
          <xsl:text>Appendix </xsl:text>
          <xsl:number count="*[@outputclass = 'appendix']" level="single" format="A "/>
        </xsl:when>
        <xsl:otherwise>
          <xsl:number
            count="*[ancestor-or-self::*[@outputclass = 'appendix']][contains(@class, ' topic/topic ')]"
            level="multiple" format="A.1"/>
        </xsl:otherwise>
      </xsl:choose>
      <xsl:text> </xsl:text>
    </xsl:if>
  </xsl:template>

  <xsl:template name="getTitleNumber">
    <xsl:variable name="level"
      select="ancestor::*[contains(@class, ' topic/topic ') and not(contains(@outputclass, 'cover') or contains(@outputclass, 'frontmatternotices'))]"/>
    <xsl:choose>
      <xsl:when test="count($level) = 0">
        <!-- Tagsmiths: Eliminated logic error by removing:
             <xsl:for-each select="$level"> surround from the following preceding-sibling count.
             The problem was that if count($level)=0, then by definition, there were
             was nothing for the <xsl:for-each> to iterate over. -03oct13
        -->
        <!-- Tagsmiths: Adjust topic count to subtract the cover and notices topics from the count. -30oct13 -->
        <xsl:value-of
          select="count(preceding-sibling::*[contains(@class, ' topic/topic ')]) + 1 - $numberOfNoticeTopics"/>
        <xsl:text> </xsl:text>
      </xsl:when>
      <xsl:when test="not(count($level) &gt; $topicTitle.numLevel)">
        <xsl:number
          count="*[contains(@class, ' topic/topic ') and not(contains(@outputclass, 'cover') or contains(@outputclass, 'frontmatternotices'))]"
          level="multiple" format="1.1 "/>
        <xsl:text> </xsl:text>
      </xsl:when>
      <xsl:otherwise/>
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
              <xsl:when test="contains(@otherprops, 'sortable')">
                <xsl:apply-templates select="*[contains(@class, ' topic/dlentry ')]">
                  <xsl:sort
                    select="opentopic-func:getSortString(normalize-space(opentopic-func:fetchValueableText(*[contains(@class, ' topic/dt ')])))"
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
        <fo:block>
          <xsl:apply-templates/>
        </fo:block>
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
          <xsl:call-template name="commonattributes"/>
          <xsl:apply-templates/>
        </fo:block>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/dt ')]">
    <fo:block xsl:use-attribute-sets="dt__block">
      <xsl:apply-templates/>
    </fo:block>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/dd ')]">
    <fo:block xsl:use-attribute-sets="dd__block">
      <xsl:apply-templates/>
    </fo:block>
  </xsl:template>
  <!-- end definition list handling override -->

  <!-- Tagsmiths: Override topic/note from DITA OT 1.8M2 -03oct13 -->
  <xsl:template match="*[contains(@class, ' topic/note ')]">
    <xsl:variable name="noteType">
      <xsl:choose>
        <!-- Tagsmiths: DITA OT was attempting to look up a non-existent Note Image Path
             variable when this case was active. -03oct13
        -->
        <!--<xsl:when test="@type = 'other' and @othertype">
          <xsl:value-of select="@othertype"/>
        </xsl:when>-->
        <xsl:when test="@type">
          <xsl:value-of select="@type"/>
        </xsl:when>
        <xsl:otherwise>
          <xsl:value-of select="'note'"/>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
    <xsl:variable name="noteImagePath">
      <xsl:call-template name="insertVariable">
        <xsl:with-param name="theVariableID" select="concat($noteType, ' Note Image Path')"/>
      </xsl:call-template>
    </xsl:variable>
    <xsl:choose>
      <xsl:when test="false()">
        <fo:table xsl:use-attribute-sets="note__table">
          <fo:table-column xsl:use-attribute-sets="note__image__column"/>
          <fo:table-column xsl:use-attribute-sets="note__text__column"/>
          <fo:table-body>
            <fo:table-row>
              <fo:table-cell xsl:use-attribute-sets="note__image__entry">
                <fo:block>
                  <fo:external-graphic src="url({concat($artworkPrefix, $noteImagePath)})"
                    xsl:use-attribute-sets="image"/>
                </fo:block>
              </fo:table-cell>
              <fo:table-cell xsl:use-attribute-sets="note__text__entry">
                <xsl:apply-templates select="." mode="placeNoteContent"/>
              </fo:table-cell>
            </fo:table-row>
          </fo:table-body>
        </fo:table>
      </xsl:when>
      <xsl:otherwise>
        <xsl:apply-templates select="." mode="placeNoteContent"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <!-- Use the shortdesc generated in the map, rather than re-doing it -->
  <xsl:template match="*" mode="placeNoteContent">
    <fo:block xsl:use-attribute-sets="note">
      <xsl:call-template name="commonattributes"/>
      <fo:inline xsl:use-attribute-sets="note__label">
        <xsl:choose>
          <xsl:when test="@type = 'note' or not(@type)">
            <fo:inline xsl:use-attribute-sets="note__label__note">
              <xsl:call-template name="insertVariable">
                <xsl:with-param name="theVariableID" select="'Note'"/>
              </xsl:call-template>
            </fo:inline>
          </xsl:when>
          <xsl:when test="@type = 'notice'">
            <fo:inline xsl:use-attribute-sets="note__label__notice">
              <xsl:call-template name="insertVariable">
                <xsl:with-param name="theVariableID" select="'Notice'"/>
              </xsl:call-template>
            </fo:inline>
          </xsl:when>
          <xsl:when test="@type = 'tip'">
            <fo:inline xsl:use-attribute-sets="note__label__tip">
              <xsl:call-template name="insertVariable">
                <xsl:with-param name="theVariableID" select="'Tip'"/>
              </xsl:call-template>
            </fo:inline>
          </xsl:when>
          <xsl:when test="@type = 'fastpath'">
            <fo:inline xsl:use-attribute-sets="note__label__fastpath">
              <xsl:call-template name="insertVariable">
                <xsl:with-param name="theVariableID" select="'Fastpath'"/>
              </xsl:call-template>
            </fo:inline>
          </xsl:when>
          <xsl:when test="@type = 'restriction'">
            <fo:inline xsl:use-attribute-sets="note__label__restriction">
              <xsl:call-template name="insertVariable">
                <xsl:with-param name="theVariableID" select="'Restriction'"/>
              </xsl:call-template>
            </fo:inline>
          </xsl:when>
          <xsl:when test="@type = 'important'">
            <fo:inline xsl:use-attribute-sets="note__label__important">
              <xsl:call-template name="insertVariable">
                <xsl:with-param name="theVariableID" select="'Important'"/>
              </xsl:call-template>
            </fo:inline>
          </xsl:when>
          <xsl:when test="@type = 'remember'">
            <fo:inline xsl:use-attribute-sets="note__label__remember">
              <xsl:call-template name="insertVariable">
                <xsl:with-param name="theVariableID" select="'Remember'"/>
              </xsl:call-template>
            </fo:inline>
          </xsl:when>
          <xsl:when test="@type = 'attention'">
            <fo:inline xsl:use-attribute-sets="note__label__attention">
              <xsl:call-template name="insertVariable">
                <xsl:with-param name="theVariableID" select="'Attention'"/>
              </xsl:call-template>
            </fo:inline>
          </xsl:when>
          <xsl:when test="@type = 'caution'">
            <fo:inline xsl:use-attribute-sets="note__label__caution">
              <xsl:call-template name="insertVariable">
                <xsl:with-param name="theVariableID" select="'Caution'"/>
              </xsl:call-template>
            </fo:inline>
          </xsl:when>
          <xsl:when test="@type = 'danger'">
            <fo:inline xsl:use-attribute-sets="note__label__danger">
              <xsl:call-template name="insertVariable">
                <xsl:with-param name="theVariableID" select="'Danger'"/>
              </xsl:call-template>
            </fo:inline>
          </xsl:when>
          <xsl:when test="@type = 'warning'">
            <fo:inline xsl:use-attribute-sets="note__label__danger">
              <xsl:call-template name="insertVariable">
                <xsl:with-param name="theVariableID" select="'Warning'"/>
              </xsl:call-template>
            </fo:inline>
          </xsl:when>
          <xsl:when test="@type = 'other'">
            <fo:inline xsl:use-attribute-sets="note__label__other">
              <xsl:choose>
                <xsl:when test="@othertype">
                  <xsl:value-of select="@othertype"/>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:text>[</xsl:text>
                  <xsl:value-of select="@type"/>
                  <xsl:text>]</xsl:text>
                </xsl:otherwise>
              </xsl:choose>
            </fo:inline>
          </xsl:when>
        </xsl:choose>
        <xsl:call-template name="insertVariable">
          <xsl:with-param name="theVariableID" select="'#note-separator'"/>
        </xsl:call-template>
      </fo:inline>
      <xsl:text>  </xsl:text>
      <xsl:apply-templates/>
    </fo:block>
  </xsl:template>

  <!-- Use the shortdesc generated in the map, rather than re-doing it -->
  <xsl:template name="insertLinkShortDesc">
    <xsl:param name="destination"/>
    <xsl:param name="element"/>
    <xsl:param name="linkScope"/>
    <xsl:choose>
      <xsl:when test="*[contains(@class, ' topic/desc ')]">
        <fo:block xsl:use-attribute-sets="link__shortdesc">
          <xsl:apply-templates select="*[contains(@class, ' topic/desc ')]"/>
        </fo:block>
      </xsl:when>
      <!-- External: do not attempt to retrieve. -->
      <xsl:when test="$linkScope = 'external'"> </xsl:when>
      <!-- When the target has a short description and no local override, use the target -->
      <xsl:when test="$element/*[contains(@class, ' topic/shortdesc ')]">
        <fo:block xsl:use-attribute-sets="link__shortdesc">
          <xsl:apply-templates select="$element/*[contains(@class, ' topic/shortdesc ')]"/>
        </fo:block>
      </xsl:when>
    </xsl:choose>
  </xsl:template>

  <!--  Tagsmiths: Override Bookmap Chapter processing. -02oct13  -->
  <xsl:template name="processTopicChapter">
    <fo:page-sequence master-reference="body-sequence" xsl:use-attribute-sets="__force__page__count">
      <xsl:call-template name="startPageNumbering"/>
      <xsl:call-template name="insertBodyStaticContents"/>
      <fo:flow flow-name="xsl-region-body">
        <fo:block xsl:use-attribute-sets="topic">
          <xsl:call-template name="commonattributes"/>
          <xsl:variable name="level" as="xs:integer">
            <xsl:apply-templates select="." mode="get-topic-level"/>
          </xsl:variable>
          <xsl:if test="$level eq 1">
            <fo:marker marker-class-name="current-topic-number">
              <xsl:number format="1"/>
            </fo:marker>
            <fo:marker marker-class-name="current-header">
              <xsl:for-each select="child::*[contains(@class, ' topic/title ')]">
                <!--<xsl:apply-templates select="." mode="getTitle"/>-->
                <xsl:call-template name="getTitle"/>
              </xsl:for-each>
            </fo:marker>
          </xsl:if>
          <xsl:apply-templates select="*[contains(@class, ' topic/prolog ')]"/>
          <xsl:call-template name="insertChapterFirstpageStaticContent">
            <xsl:with-param name="type" select="'chapter'"/>
          </xsl:call-template>
          <fo:block xsl:use-attribute-sets="topic.title">
            <xsl:call-template name="pullPrologIndexTerms"/>
            <xsl:for-each select="child::*[contains(@class, ' topic/title ')]">
              <!--<xsl:apply-templates select="." mode="getTitle"/>-->
              <xsl:call-template name="getTitle"/>
            </xsl:for-each>
          </fo:block>
          <xsl:choose>
            <xsl:when test="$chapterLayout = 'BASIC'">
              <xsl:apply-templates
                select="
                  *[not(contains(@class, ' topic/topic ') or contains(@class, ' topic/title ') or
                  contains(@class, ' topic/prolog '))]"/>
              <xsl:apply-templates select="." mode="buildRelationships"/>
            </xsl:when>
            <xsl:otherwise>
              <xsl:apply-templates select="." mode="createMiniToc"/>
            </xsl:otherwise>
          </xsl:choose>
          <xsl:apply-templates select="*[contains(@class, ' topic/topic ')]"/>
          <xsl:call-template name="pullPrologIndexTerms.end-range"/>
        </fo:block>
      </fo:flow>
    </fo:page-sequence>
  </xsl:template>

  <!--  Tagsmiths: Override Bookmap Appendix processing  -->
  <xsl:template name="processTopicAppendix">
    <fo:page-sequence master-reference="body-sequence" xsl:use-attribute-sets="__force__page__count">
      <xsl:call-template name="insertBodyStaticContents"/>
      <fo:flow flow-name="xsl-region-body">
        <fo:block xsl:use-attribute-sets="topic">
          <xsl:call-template name="commonattributes"/>
          <xsl:variable name="level" as="xs:integer">
            <xsl:apply-templates select="." mode="get-topic-level"/>
          </xsl:variable>
          <xsl:if test="$level eq 1">
            <fo:marker marker-class-name="current-topic-number">
              <xsl:variable name="topicref"
                select="key('map-id', ancestor-or-self::*[contains(@class, ' topic/topic ')][1]/@id)"/>
              <xsl:for-each select="$topicref">
                <xsl:number count="*[contains(@class, ' bookmap/appendix ')]" format="1"/>
              </xsl:for-each>
            </fo:marker>
            <fo:marker marker-class-name="current-header">
              <xsl:for-each select="child::*[contains(@class, ' topic/title ')]">
                <!--<xsl:apply-templates select="." mode="getTitle"/>-->
                <xsl:call-template name="getTitle"/>
              </xsl:for-each>
            </fo:marker>
          </xsl:if>
          <xsl:apply-templates select="*[contains(@class, ' topic/prolog ')]"/>
          <xsl:call-template name="insertChapterFirstpageStaticContent">
            <xsl:with-param name="type" select="'appendix'"/>
          </xsl:call-template>
          <fo:block xsl:use-attribute-sets="topic.title">
            <xsl:call-template name="pullPrologIndexTerms"/>
            <xsl:for-each select="child::*[contains(@class, ' topic/title ')]">
              <!--<xsl:apply-templates select="." mode="getTitle"/>-->
              <xsl:call-template name="getTitle"/>
            </xsl:for-each>
          </fo:block>
          <xsl:choose>
            <xsl:when test="$appendixLayout = 'BASIC'">
              <xsl:apply-templates
                select="
                  *[not(contains(@class, ' topic/topic ') or contains(@class, ' topic/title ') or
                  contains(@class, ' topic/prolog '))]"/>
              <xsl:apply-templates select="." mode="buildRelationships"/>
            </xsl:when>
            <xsl:otherwise>
              <xsl:apply-templates select="." mode="createMiniToc"/>
            </xsl:otherwise>
          </xsl:choose>
          <xsl:apply-templates select="*[contains(@class, ' topic/topic ')]"/>
          <xsl:call-template name="pullPrologIndexTerms.end-range"/>
        </fo:block>
      </fo:flow>
    </fo:page-sequence>
  </xsl:template>

  <xsl:template name="insertBodyFirstFooter">
    <fo:static-content flow-name="first-body-footer">
      <xsl:call-template name="defaultFooter"/>
    </fo:static-content>
  </xsl:template>

  <!-- 2 March 2104, Eberlein: Added to include author and date info in draft comments -->
  <xsl:template match="*[contains(@class, ' topic/draft-comment ')]">
    <xsl:if test="$DRAFT = 'yes'">
      <fo:block xsl:use-attribute-sets="draft-comment">
        <xsl:call-template name="commonattributes"/>
        <fo:block xsl:use-attribute-sets="draft-comment__label">
          <xsl:choose>
            <xsl:when test="normalize-space(@author) != ''"> Comment by <xsl:value-of
                select="@author"/>
              <xsl:choose>
                <xsl:when test="normalize-space(@time) != ''"> , <xsl:value-of select="@time"/>
                </xsl:when>
                <xsl:otherwise/>
              </xsl:choose>
            </xsl:when>
            <xsl:otherwise/>
          </xsl:choose>
        </fo:block>
        <xsl:apply-templates/>
      </fo:block>
    </xsl:if>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/ul ')]">
    <fo:list-block xsl:use-attribute-sets="ul">
      <xsl:call-template name="commonattributes"/>
      <xsl:call-template name="setListIndentAttrs"/>
      <xsl:apply-templates/>
    </fo:list-block>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/ul ')]/*[contains(@class, ' topic/li ')]">
    <fo:list-item xsl:use-attribute-sets="ul.li">
      <fo:list-item-label xsl:use-attribute-sets="ul.li__label">
        <fo:block xsl:use-attribute-sets="ul.li__label__content">
          <fo:inline>
            <xsl:call-template name="commonattributes"/>
          </fo:inline>
          <xsl:choose>
            <!-- Thomas: The modulo 2 arithmetic is used to alternate between bullet and
                 dash as the dingbat for nested unordered lists. The only time dash gets used
                 is when one of its ancestors is a higher level unordered list item.
            -->
            <xsl:when test="(count(ancestor-or-self::*[contains(@class, ' topic/ul ')])) mod 2 = 1">
              <xsl:call-template name="insertVariable">
                <xsl:with-param name="theVariableID" select="'Unordered List bullet'"/>
              </xsl:call-template>
            </xsl:when>
            <xsl:otherwise>
              <xsl:call-template name="insertVariable">
                <xsl:with-param name="theVariableID" select="'Unordered List bullet 2'"/>
              </xsl:call-template>
            </xsl:otherwise>
          </xsl:choose>
        </fo:block>
      </fo:list-item-label>
      <fo:list-item-body xsl:use-attribute-sets="ul.li__body">
        <fo:block xsl:use-attribute-sets="ul.li__content">
          <xsl:apply-templates/>
        </fo:block>
      </fo:list-item-body>

    </fo:list-item>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/ol ')]">
    <fo:list-block xsl:use-attribute-sets="ol">
      <xsl:call-template name="commonattributes"/>
      <xsl:call-template name="setListIndentAttrs"/>
      <xsl:apply-templates/>
    </fo:list-block>
  </xsl:template>

  <xsl:template name="setListIndentAttrs">
    <xsl:variable name="listIndentValue">
      <xsl:choose>
        <xsl:when
          test="ancestor::*[contains(@class, ' topic/ul ') or contains(@class, ' topic/ol ')]"
          >1pt</xsl:when>
        <xsl:otherwise>4pt</xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
    <xsl:choose>
      <xsl:when test="ancestor::*[contains(@class, ' topic/table ')]">
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="margin-right">0pt</xsl:attribute>
      </xsl:when>
      <xsl:when test="ancestor::*[contains(@class, ' topic/simpletable ')]">
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="margin-right">0pt</xsl:attribute>
      </xsl:when>
      <xsl:when test="ancestor::*[contains(@class, ' topic/dl ')]">
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="margin-right">0pt</xsl:attribute>
      </xsl:when>
      <xsl:otherwise>
        <xsl:attribute name="margin-left">
          <xsl:value-of select="$listIndentValue"/>
        </xsl:attribute>
        <xsl:attribute name="margin-right">0pt</xsl:attribute>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/keyword ')]" name="topic.keyword">
    <xsl:param name="keys" select="@keyref" as="attribute()?"/>
    <xsl:param name="contents" as="node()*">
      <xsl:variable name="target" select="key('id', substring(@href, 2))"/>
      <xsl:choose>
        <xsl:when
          test="not(normalize-space(.)) and $keys and $target/self::*[contains(@class, ' topic/topic ')]">
          <xsl:apply-templates select="$target/*[contains(@class, ' topic/title ')]/node()"/>
        </xsl:when>
        <xsl:otherwise>
          <xsl:apply-templates/>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:param>
    <xsl:variable name="topicref" select="key('map-id', substring(@href, 2))"/>
    <xsl:choose>
    <!-- Tagsmiths: Eliminate nested fo:basic-link creation by unwraping keyword when it is a child of xref. 03nov16-->
      <xsl:when test="parent::*[contains(@class, ' topic/xref ')]">
        <xsl:copy-of select="$contents"/>
      </xsl:when>
      <xsl:when
        test="$keys and @href and not($topicref/ancestor-or-self::*[@linking][1]/@linking = ('none', 'sourceonly'))">
        <fo:basic-link xsl:use-attribute-sets="xref keyword">
          <xsl:call-template name="commonattributes"/>
          <xsl:call-template name="buildBasicLinkDestination"/>
          <xsl:copy-of select="$contents"/>
        </fo:basic-link>
      </xsl:when>
      <xsl:otherwise>
        <fo:inline xsl:use-attribute-sets="keyword">
          <xsl:call-template name="commonattributes"/>
        <!-- Tagsmiths: Restore copy $contents. 07dec16 -->
          <xsl:copy-of select="$contents"/>
        </fo:inline>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:variable name="index.continued-enabled" select="false()"/>

  <!-- Tagsmiths: Revision flagging triggers inclusion of related links even when
       normal link processing suppresses the link. The result is open and close
       revision flags with no content. This template suppresses that behavior.
       The flagging-preprocess.xsl transform ought not to allow this. However, that
       XSLT contains no extension points. Consequently, we have this hack.  20aug16-->
  <xsl:template
    match="suitesol:flagging-outside-inline/text()[ancestor::*[contains(@class, ' topic/linkpool ')]]"/>

  <!-- Tagsmiths: This match indicates that flagging has been specified this topic. Wrap the topic
    content with an fo:block that uses the "revised" attribute-set. 22aug16 -->
  <xsl:template
    match="*[contains(@class, ' topic/topic ')][child::ditaval-startprop[count(preceding-sibling::*) = 0]]">
    <fo:block xsl:use-attribute-sets="revised">
      <xsl:text>►</xsl:text>
      <xsl:variable name="topicType">
        <xsl:call-template name="determineTopicType"/>
      </xsl:variable>
      <xsl:choose>
        <xsl:when test="$topicType = 'topicChapter'">
          <xsl:call-template name="processTopicChapter"/>
        </xsl:when>
        <xsl:when test="$topicType = 'topicAppendix'">
          <xsl:call-template name="processTopicAppendix"/>
        </xsl:when>
        <xsl:when test="$topicType = 'topicAppendices'">
          <xsl:call-template name="processTopicAppendices"/>
        </xsl:when>
        <xsl:when test="$topicType = 'topicPart'">
          <xsl:call-template name="processTopicPart"/>
        </xsl:when>
        <xsl:when test="$topicType = 'topicPreface'">
          <xsl:call-template name="processTopicPreface"/>
        </xsl:when>
        <xsl:when test="$topicType = 'topicNotices'">
          <xsl:if test="$retain-bookmap-order">
            <xsl:call-template name="processTopicNotices"/>
          </xsl:if>
        </xsl:when>
        <xsl:when test="$topicType = 'topicSimple'">
          <xsl:variable name="page-sequence-reference">
            <xsl:choose>
              <xsl:when test="$mapType = 'bookmap'">
                <xsl:value-of select="'body-sequence'"/>
              </xsl:when>
              <xsl:otherwise>
                <xsl:value-of select="'ditamap-body-sequence'"/>
              </xsl:otherwise>
            </xsl:choose>
          </xsl:variable>
          <xsl:choose>
            <xsl:when
              test="not(ancestor::*[contains(@class, ' topic/topic ')]) and not(ancestor::ot-placeholder:glossarylist)">
              <fo:page-sequence master-reference="{$page-sequence-reference}"
                xsl:use-attribute-sets="__force__page__count">
                <xsl:call-template name="startPageNumbering"/>
                <xsl:call-template name="insertBodyStaticContents"/>
                <fo:flow flow-name="xsl-region-body">
                  <xsl:choose>
                    <xsl:when test="contains(@class, ' concept/concept ')">
                      <xsl:apply-templates select="." mode="processConcept"/>
                    </xsl:when>
                    <xsl:when test="contains(@class, ' task/task ')">
                      <xsl:apply-templates select="." mode="processTask"/>
                    </xsl:when>
                    <xsl:when test="contains(@class, ' reference/reference ')">
                      <xsl:apply-templates select="." mode="processReference"/>
                    </xsl:when>
                    <xsl:otherwise>
                      <xsl:apply-templates select="." mode="processTopic"/>
                    </xsl:otherwise>
                  </xsl:choose>
                </fo:flow>
              </fo:page-sequence>
            </xsl:when>
            <xsl:otherwise>
              <xsl:choose>
                <xsl:when test="contains(@class, ' concept/concept ')">
                  <xsl:apply-templates select="." mode="processConcept"/>
                </xsl:when>
                <xsl:when test="contains(@class, ' task/task ')">
                  <xsl:apply-templates select="." mode="processTask"/>
                </xsl:when>
                <xsl:when test="contains(@class, ' reference/reference ')">
                  <xsl:apply-templates select="." mode="processReference"/>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:apply-templates select="." mode="processTopic"/>
                </xsl:otherwise>
              </xsl:choose>
            </xsl:otherwise>
          </xsl:choose>
        </xsl:when>
        <xsl:otherwise>
          <xsl:apply-templates select="." mode="processUnknowTopic">
            <xsl:with-param name="topicType" select="$topicType"/>
          </xsl:apply-templates>
        </xsl:otherwise>
      </xsl:choose>
      <xsl:text>◄</xsl:text>
    </fo:block>
  </xsl:template>

</xsl:stylesheet>
