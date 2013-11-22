<?xml version="1.0"?>
<!-- Tagsmiths: Changed XSLT to version 2.0 -04oct13-->
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <!-- Tagsmiths: Eliminated DITAEXT parameter. Now using 2.0 replace() function to capture basename. -04oct13-->
  <xsl:param name="OUTEXT" select="'.html'"/>
  <!-- Valid format values: xhtml, htmlhelp -->
  <xsl:param name="FORMAT" select="'xhtml'"/>

  <xsl:output doctype-public="-//W3C//DTD XHTML 1.0 Transitional//EN"
    doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd" method="xhtml"
    indent="no"/>

  <xsl:variable name="newline">
    <xsl:text>
</xsl:text>
  </xsl:variable>
  
  <xsl:template match="/">
    <html>
      <xsl:value-of select="$newline"/>
      <head>
        <xsl:value-of select="$newline"/>
        <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
        <xsl:value-of select="$newline"/>
        <meta content="Copyright © OASIS Open 2010" name="copyright"/>
        <xsl:value-of select="$newline"/>
        <meta content=" Copyright © OASIS 2010" name="DC.rights.owner"/>
        <xsl:value-of select="$newline"/>
        <link href="http://docs.oasis-open.org/templates/css/OASIS_Specification_Template_v1-0.css"
          rel="stylesheet" type="text/css"/>
        <xsl:value-of select="$newline"/>
        <title>
          <xsl:value-of select="$newline"/>
          <xsl:apply-templates
            select="/*/*[@outputclass='specificationTitles']/*[@outputclass='specificationShorttitle']"/>
          <xsl:value-of select="$newline"/>
        </title>
        <xsl:value-of select="$newline"/>
        <xsl:if test="$FORMAT!='htmlhelp'">
          <xsl:if
            test="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='thisVersion']/*[@format='html']/@href">
            <xsl:value-of select="$newline"/>
            <!--<base>
              <xsl:attribute name="href">
                <xsl:value-of select="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='thisVersion']/*[@format='html']/@href"/>
              </xsl:attribute>
            </base><xsl:value-of select="$newline"/>-->
          </xsl:if>
        </xsl:if>
      </head>
      <xsl:value-of select="$newline"/>
      <body>
        <xsl:value-of select="$newline"/>
        <p>
          <img src="http://docs.oasis-open.org/templates/OASISLogo.jpg" alt="OASIS logo" width="203"
            height="54"/>
        </p>
        <xsl:value-of select="$newline"/>

        <div>
          <xsl:value-of select="$newline"/>
          <xsl:apply-templates select="/*/*[@outputclass='specificationTitles']"/>
          <!-- Tagsmiths: Output the cover topic and the notices topic. -31oct13 -->
          <xsl:for-each select="/bookmap/frontmatter/notices/topicref">
            <!-- Tagsmiths: Process these topics as frontmatter -->
            <xsl:apply-templates select="document(@href)" mode="frontmatter"/>
          </xsl:for-each>
        </div>
        <xsl:value-of select="$newline"/>
        <div>
          <xsl:value-of select="$newline"/>
          <xsl:if test="$FORMAT!='htmlhelp'">
            <p class="heading1">Table of Contents</p>
            <xsl:value-of select="$newline"/>
            <xsl:apply-templates select="/*/*[contains(@class,' bookmap/chapter ')]" mode="toc"/>
            <xsl:apply-templates select="/*/*[contains(@class,' bookmap/appendix ')]" mode="toc"/>
          </xsl:if>
          <p/>
          <xsl:value-of select="$newline"/>
          <div class="familylinks">
            <xsl:value-of select="$newline"/>
            <div class="titlepageinfodescription">
              <xsl:variable name="firstTopic">
                <xsl:value-of select="/*/*[contains(@class,' bookmap/chapter ')][@href][1]/@href"/>
              </xsl:variable>
              <xsl:variable name="hoverHelp">
                <xsl:apply-templates
                  select="/*/*[contains(@class,' bookmap/chapter ')][@href][1]/*[contains(@class,' map/topicmeta ')]/*[contains(@class,' map/shortdesc ')]"
                />
              </xsl:variable>
              <strong>Next topic:</strong>
              <xsl:text> </xsl:text>
              <a>
                <xsl:attribute name="href">
                  <!-- Tagsmiths: The regular-expression in the following replace() function
                       strips off the file extension from the filename in @href. -04oct13
                  -->
                  <xsl:value-of select="replace($firstTopic,'(.*)\..*', '$1')"/>
                  <xsl:value-of select="$OUTEXT"/>
                </xsl:attribute>
                <xsl:if test="normalize-space($hoverHelp)!=''">
                  <xsl:attribute name="title">
                    <xsl:value-of select="normalize-space($hoverHelp)"/>
                  </xsl:attribute>
                  <xsl:apply-templates select="/*/*[contains(@class,' bookmap/chapter ')][@href][1]"
                    mode="getNum"/>
                  <xsl:text> </xsl:text>
                  <xsl:apply-templates select="/*/*[contains(@class,' bookmap/chapter ')][@href][1]"
                    mode="getTitle"/>
                </xsl:if>
              </a>
            </div>
            <xsl:value-of select="$newline"/>
          </div>
          <xsl:value-of select="$newline"/>
        </div>
        <xsl:value-of select="$newline"/>
      </body>
      <xsl:value-of select="$newline"/>
    </html>
  </xsl:template>

  <!-- Tagsmiths: Begining of several templates for rendering cover and notices. -31oct13 -->
  <xsl:template match="/" mode="frontmatter">
    <xsl:choose>
      <xsl:when test="*[@outputclass='cover']">
        <xsl:apply-templates mode="cover"/>
      </xsl:when>
      <xsl:when test="*[@outputclass='notices']">
        <xsl:apply-templates mode="notices"/>
      </xsl:when>
    </xsl:choose>
  </xsl:template>

  <!-- Tagsmiths: Process the cover topic. -31oct13 -->
  <xsl:template
    match="*[contains(@class, ' topic/topic ') and contains(@outputclass, 'cover')]/*[contains(@class, ' topic/title ')]"
    mode="cover">
    <!-- Suppress the cover topic's title -->
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/section ')]" mode="cover">
    <xsl:apply-templates mode="cover"/>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/section ')]/*[contains(@class, ' topic/title ')]"
    mode="cover">
    <p class="titlepageinfo"><xsl:apply-templates/>:</p>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/p ')]" mode="cover">
    <xsl:choose>
      <xsl:when test="@outputclass='no-space-before'">
        <p class="titlepageinfodescription">
          <xsl:apply-templates mode="cover"/>
        </p>
      </xsl:when>
      <xsl:otherwise>
        <p class="abstract">
          <xsl:apply-templates mode="cover"/>
        </p>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/sl ')]" mode="cover">
    <xsl:apply-templates mode="cover"/>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/sli ')]" mode="cover">
    <xsl:choose>
      <xsl:when test="parent::*/@outputclass='no-indent'">
        <p class="titlepageinfodescription">
          <xsl:apply-templates/>
        </p>
      </xsl:when>
      <xsl:otherwise>
        <p class="relatedwork">
          <xsl:apply-templates/>
        </p>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <!-- Tagsmiths: Process the notices topic. -31oct13 -->
  <xsl:template match="*[contains(@class, ' topic/p ')]" mode="notices">
    <p class="normal">
      <xsl:apply-templates/>
    </p>
  </xsl:template>

  <xsl:template
    match="*[contains(@class, ' topic/topic ') and contains(@outputclass, 'notices')]/*[contains(@class, ' topic/title ')]"
    mode="notices">
    <p class="notices">
      <xsl:apply-templates/>
    </p>
  </xsl:template>
  <!-- Tagsmiths: End of several templates for rendering cover and notices. -31oct13 -->

  <xsl:template match="*[@outputclass='specificationTitles']">
    <xsl:apply-templates mode="spectitles"/>
  </xsl:template>
  <xsl:template match="*[@outputclass='specificationTitle']" mode="spectitles">
    <p class="title">
      <xsl:apply-templates/>
    </p>
    <xsl:value-of select="$newline"/>
  </xsl:template>
  <xsl:template match="*[@outputclass='specificationLevel']" mode="spectitles">
    <p class="subtitle">
      <xsl:apply-templates/>
    </p>
    <xsl:value-of select="$newline"/>
  </xsl:template>
  <xsl:template match="*[@outputclass='specificationApproved']" mode="spectitles">
    <p class="subtitle">
      <xsl:apply-templates/>
    </p>
    <xsl:value-of select="$newline"/>
  </xsl:template>
  <xsl:template match="*[@outputclass='specificationShorttitle']" mode="spectitles"/>
  <xsl:template match="*[@outputclass='specificationFooterTitle']" mode="spectitles"/>
  <xsl:template match="*" mode="spectitles">
    <p class="subtitle">
      <xsl:apply-templates/>
    </p>
    <xsl:value-of select="$newline"/>
  </xsl:template>
  <xsl:template match="text()" mode="spectitles">
    <xsl:choose>
      <xsl:when test="normalize-space(.)=''"/>
      <xsl:otherwise>
        <xsl:value-of select="."/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template match="*[contains(@class,' topic/xref ')]" mode="#default cover">
    <a href="{@href}">
      <xsl:choose>
        <xsl:when test="normalize-space(.)!=''">
          <xsl:apply-templates/>
        </xsl:when>
        <xsl:otherwise>
          <xsl:value-of select="@href"/>
        </xsl:otherwise>
      </xsl:choose>
    </a>
  </xsl:template>

  <!-- Tagsmiths: Add rendering for tm. -01nov13-->
  <xsl:template match="*[contains(@class,' topic/tm ')]">
    <xsl:apply-templates/>
    <xsl:choose>
      <!-- ignore @tmtype=service or anything else -->
      <xsl:when test="@tmtype='tm'">&#x2122;</xsl:when>
      <xsl:when test="@tmtype='reg'"><sup>&#xAE;</sup></xsl:when>
      <xsl:otherwise/>
    </xsl:choose>
  </xsl:template>

  <xsl:template match="*" mode="getTitle">
    <xsl:choose>
      <xsl:when test="*[contains(@class,' map/topicmeta ')]/*[contains(@class,' topic/navtitle ')]">
        <xsl:apply-templates
          select="*[contains(@class,' map/topicmeta ')]/*[contains(@class,' topic/navtitle ')]"/>
      </xsl:when>
      <xsl:when test="@navtitle">
        <xsl:value-of select="@navtitle"/>
      </xsl:when>
    </xsl:choose>
  </xsl:template>
  <xsl:template match="*[contains(@class,' bookmap/chapter ')]" mode="getNum">
    <xsl:choose>
      <xsl:when
        test="contains(*[contains(@class,' map/topicmeta ')]
                                              /*[contains(@class,' topic/data ')][@name='topicid']
                                              /*[contains(@class,' topic/data ')][@name='number']
                                              /@value, '.0')">
        <xsl:value-of
          select="substring-before(*[contains(@class,' map/topicmeta ')]
                                                  /*[contains(@class,' topic/data ')][@name='topicid']
                                                  /*[contains(@class,' topic/data ')][@name='number']
                                                  /@value,'.0')"
        />
      </xsl:when>
      <xsl:otherwise>
        <xsl:value-of
          select="*[contains(@class,' map/topicmeta ')]
                                 /*[contains(@class,' topic/data ')][@name='topicid']
                                 /*[contains(@class,' topic/data ')][@name='number']
                                 /@value"
        />
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  <!--<xsl:template match="*[contains(@class,' bookmap/appendix ')]" mode="getNum">
    <xsl:value-of select="substring-before(*[contains(@class,' map/topicmeta ')]
                                              /*[contains(@class,' topic/data ')][@name='topicid']
                                              /*[contains(@class,' topic/data ')][@name='number']
                                              /@value,'.')"/>
  </xsl:template>-->
  <xsl:template match="*" mode="getNum">
    <xsl:value-of
      select="*[contains(@class,' map/topicmeta ')]
                                              /*[contains(@class,' topic/data ')][@name='topicid']
                                              /*[contains(@class,' topic/data ')][@name='number']
                                              /@value"
    />
  </xsl:template>
  <xsl:template match="*" mode="getId">
    <xsl:value-of
      select="substring-after(*[contains(@class,' map/topicmeta ')]
                                              /*[contains(@class,' topic/data ')][@name='topicid']
                                              /@value,'#')"
    />
  </xsl:template>

  <xsl:template match="*" mode="toc">
    <xsl:param name="indent" select="''"/>
    <xsl:variable name="thistitle">
      <xsl:apply-templates select="." mode="getTitle"/>
    </xsl:variable>
    <xsl:choose>
      <xsl:when test="normalize-space($thistitle)!=''">
        <xsl:variable name="topicNum">
          <xsl:apply-templates select="." mode="getNum"/>
        </xsl:variable>
        <xsl:variable name="topicId">
          <xsl:apply-templates select="." mode="getId"/>
        </xsl:variable>
        <!-- Tagsmiths: The regular-expression in the following replace() function
          strips off the file extension from the filename in @href. -04oct13
        -->
        <xsl:variable name="basename" select="replace(@href,'(.*)\..*', '$1')"/>
        <p id="copy" name="copy" class="titlepageinfodescription">
          <xsl:value-of select="$indent"/>
          <xsl:value-of select="$topicNum"/>
          <xsl:text> </xsl:text>
          <a id="{$topicId}">
            <xsl:attribute name="href">
              <xsl:value-of select="$basename"/>
              <xsl:value-of select="$OUTEXT"/>
              <xsl:text>#</xsl:text>
              <xsl:choose>
                <xsl:when test="contains(@href,'#')">
                  <xsl:value-of select="substring-after(@href,'#')"/>
                </xsl:when>
                <xsl:otherwise>
                  <xsl:value-of select="$topicId"/>
                </xsl:otherwise>
              </xsl:choose>
            </xsl:attribute>
            <xsl:value-of select="$thistitle"/>
          </a>
        </p>
        <xsl:value-of select="$newline"/>
        <xsl:apply-templates select="*[contains(@class,' map/topicref ')]" mode="toc">
          <xsl:with-param name="indent">
            <xsl:value-of select="$indent"/>
            <xsl:text>&#xA0;&#xA0;&#xA0;</xsl:text>
          </xsl:with-param>
        </xsl:apply-templates>
      </xsl:when>
      <xsl:otherwise>
        <xsl:apply-templates select="*[contains(@class,' map/topicref ')]" mode="toc">
          <xsl:with-param name="indent" select="$indent"/>
        </xsl:apply-templates>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template match="text()">
    <xsl:choose>
      <xsl:when test="normalize-space(.)=''"/>
      <xsl:otherwise>
        <xsl:value-of select="."/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

</xsl:stylesheet>
