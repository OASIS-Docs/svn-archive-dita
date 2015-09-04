<?xml version='1.0'?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:fo="http://www.w3.org/1999/XSL/Format" xmlns:opentopic-func="http://www.idiominc.com/opentopic/exsl/function"
  version="2.0">

  <!--                   CHANGE LOG                                                -->
  <!-- 4 Sept 2015: Eberlein, Commented out complicated processing for <xref>.     -->
  <!--              Eberlein, Added template for xref outputclass="no-italics".    -->
  <!--              Note: Works for xref within p, but not dli or ul or dd.        -->

  <!-- Tagsmiths: The next several templates with mode="cover" are responsible for outputting
    the cover topic -29oct13 -->

  <xsl:template match="*[contains(@class, ' topic/topic ') and contains(@outputclass, 'cover')]" mode="cover">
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
          <fo:block xsl:use-attribute-sets="cover_category_label cover_category_label_spacing"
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

  <!-- Tagsmiths: The next several templates with mode="notices" are responsible for outputting
    the notices topic -29oct13 -->

  <xsl:template match="*[contains(@class, ' topic/section ')]" mode="notices">
    <xsl:for-each select="*">
      <xsl:choose>
        <xsl:when test="contains(@class, ' topic/title ')">
          <fo:block xsl:use-attribute-sets="cover_category_label cover_category_label_spacing oasis-head"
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

  <xsl:template match="*[contains(@class, ' topic/topic ') and contains(@outputclass, 'frontmatternotices')]"
    mode="notices">
    <xsl:apply-templates mode="notices"/>
  </xsl:template>
  <xsl:template
    match="*[contains(@class, ' topic/topic ') and contains(@outputclass, 'frontmatternotices')]/*[contains(@class, ' topic/title ')]"
    mode="notices">
    <fo:block xsl:use-attribute-sets="oasis-h2">
      <xsl:apply-templates/>
    </fo:block>
  </xsl:template>

  <!-- Eberlein, 4 Sep 2015: Added template -->
  <xsl:template match="*[contains(@class, ' topic/xref ') and contains(@outputclass, 'no-italics')]">
    <fo:inline xsl:use-attribute-sets="no-italics">
      <xsl:apply-templates/>
    </fo:inline>
  </xsl:template>

  <!-- Thomas, 4 Sep 2015: Added template -->
  <xsl:template
    match="*[contains(@class, ' topic/xref ') and contains(@outputclass, 'no-italics')]/*[contains(@class, ' topic/keyword ')]">
    <fo:inline xsl:use-attribute-sets="no-italics">
      <xsl:apply-templates/>
    </fo:inline>
  </xsl:template>
  <!--
  <!-\- Tagsmiths: Need to override italics on link for cover-page -29oct13 -\->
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
    <!-\- Tagsmiths: Assign different attribute set when processing cover. -30oct13-\->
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
      <!-\- SourceForge bug 1880097: should not include page number when xref includes author specified text -\->
      <!-\- Tagsmiths: Suppress page number for xref to dlentry. 28may14 -\->
      <xsl:call-template name="insertPageNumberCitation">
        <xsl:with-param name="destination" select="$destination"/>
      <xsl:with-param name="element" select="$element"/>
      </xsl:call-template>
    </xsl:if>
  </xsl:template>

  <!-\- Tagsmiths: Factored out this code to support conditional assignment of attribute set in xref. -30oct13-\->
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
      <xsl:when test="not(@scope = 'external' or @format = 'html' or ancestor::*[@outputclass = 'models'])">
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
  </xsl:template>-->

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
  <!-- <xsl:template match="*[contains(@class, ' topic/xref ')][@type = 'fn']" priority="2">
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
    <!-\- Tagsmiths: Make callout an active link. 05jun15 -\->
    <fo:basic-link xsl:use-attribute-sets="xref">
      <xsl:call-template name="xref_guts">
        <xsl:with-param name="destination" select="$destination"/>
        <xsl:with-param name="element" select="$element"/>
        <xsl:with-param name="referenceTitle" select="$referenceTitle"/>
      </xsl:call-template>
    </fo:basic-link>
  </xsl:template>-->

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

</xsl:stylesheet>

