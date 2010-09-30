<?xml version='1.0'?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:fo="http://www.w3.org/1999/XSL/Format" xmlns:rx="http://www.renderx.com/XSL/Extensions"
  xmlns:axf="http://www.antennahouse.com/names/XSL/Extensions"
  xmlns:dita2xslfo="http://dita-ot.sourceforge.net/ns/200910/dita2xslfo"
  xmlns:exsl="http://exslt.org/common" xmlns:exslf="http://exslt.org/functions"
  xmlns:opentopic-func="http://www.idiominc.com/opentopic/exsl/function"
  extension-element-prefixes="exsl" exclude-result-prefixes="opentopic-func exslf exsl dita2xslfo"
  version="1.1">

  <!-- BASIC avoids pushing the chapter and appendix topics to the right
       half of the page and creating a mini-toc. -->
  <xsl:param name="chapterLayout">BASIC</xsl:param>
  <!-- Include reltable based links and hard-coded links, but not family links. -->
  <xsl:param name="includeRelatedLinks">nofamily</xsl:param>

  <!-- The following attribute sets define they presentation of content on the footer. The attribute set name corresponds to the outputclass value in the oasis cover topic. The OASIS cover topic is any topic referenced from the map with @otherprops="oasis-cover". -->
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
    <xsl:attribute name="font-size">10pt</xsl:attribute>
  </xsl:attribute-set>
  <xsl:attribute-set name="cover_category_label_spacing">
    <xsl:attribute name="margin-top">10pt</xsl:attribute>
  </xsl:attribute-set>
  <xsl:attribute-set name="cover_category_body">
    <xsl:attribute name="font-family">Arial, Helvetica, sans-serif</xsl:attribute>
    <xsl:attribute name="text-align">left</xsl:attribute>
    <xsl:attribute name="margin-left">0in</xsl:attribute>
    <xsl:attribute name="font-style">normal</xsl:attribute>
  </xsl:attribute-set>
  <xsl:attribute-set name="cover_category_body_indent">
    <xsl:attribute name="font-family">Arial, Helvetica, sans-serif</xsl:attribute>
    <xsl:attribute name="text-align">left</xsl:attribute>
    <xsl:attribute name="margin-left">.25in</xsl:attribute>
    <xsl:attribute name="font-style">normal</xsl:attribute>
  </xsl:attribute-set>
  <xsl:attribute-set name="cover_paras">
    <xsl:attribute name="space-after">8pt</xsl:attribute>
  </xsl:attribute-set>
  <xsl:include href="custom_oasis_toc.xsl"/>
  <!-- The following variables store content captured in the oasis cover topic in data elements. the variable names correspond to the type attributes of the data elements in the oasis cover topic. -->
  <xsl:variable name="hwDocumentTitle">
    <xsl:value-of select="/*[contains(@class,' bookmap/bookmap ')]/*
                          /*[contains(@class,' bookmap/booktitle ')]/*[contains(@class,' bookmap/mainbooktitle ')]"/>
  </xsl:variable>
  <xsl:variable name="short-name">
    <xsl:value-of
      select="/*[contains(@class,' bookmap/bookmap ')]/*
              /*[contains(@class,' bookmap/booktitle ')]
              /*[contains(@class,' bookmap/booktitlealt ')][@outputclass='specificationShorttitle']"/>
  </xsl:variable>
  <xsl:variable name="copyright-year">
    <xsl:value-of select="/*[contains(@class,' bookmap/bookmap ')]/*
                          /*[contains(@class,' bookmap/bookmeta ')]
                          /*[contains(@class,' bookmap/bookrights ')]
                          /*[contains(@class,' bookmap/copyrfirst ')]
                          /*[contains(@class,' bookmap/year ')]"/>
    <xsl:if test="/*[contains(@class,' bookmap/bookmap ')]/*/*[contains(@class,' bookmap/bookmeta ')]
                          /*[contains(@class,' bookmap/bookrights ')]/*[contains(@class,' bookmap/copyrfirst ')]/*[contains(@class,' bookmap/year ')]
                  and
                  /*[contains(@class,' bookmap/bookmap ')]/*/*[contains(@class,' bookmap/bookmeta ')]
                          /*[contains(@class,' bookmap/bookrights ')]/*[contains(@class,' bookmap/copyrlast ')]/*[contains(@class,' bookmap/year ')]">
      <xsl:text>, </xsl:text>
    </xsl:if>
    <xsl:value-of select="/*[contains(@class,' bookmap/bookmap ')]/*
                          /*[contains(@class,' bookmap/bookmeta ')]
                          /*[contains(@class,' bookmap/bookrights ')]
                          /*[contains(@class,' bookmap/copyrlast ')]
                          /*[contains(@class,' bookmap/year ')]"/>
  </xsl:variable>
  <xsl:variable name="oasis-date">
    <xsl:value-of
      select="/*[contains(@class,' bookmap/bookmap ')]/*
              /*[contains(@class,' bookmap/booktitle ')]
              /*[contains(@class,' bookmap/booktitlealt ')][@outputclass='specificationApproved']"/>
  </xsl:variable>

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
  <xsl:template match="*[contains(@class, ' topic/author ')]">
    <fo:block xsl:use-attribute-sets="author">
      <xsl:apply-templates/>
    </fo:block>
  </xsl:template>
  <xsl:template match="*[contains(@class, ' bookmap/copyrlast ')]">
    <fo:block xsl:use-attribute-sets="copyright"> </fo:block>
  </xsl:template>

  <xsl:template match="*" mode="output-cover-version-links">
    <xsl:param name="whichVersion"/>
    <xsl:choose>
      <xsl:when test="*[contains(@class,' topic/data ')][@outputclass=$whichVersion]/*">
        <fo:block xsl:use-attribute-sets="cover_category_body">
          <xsl:if test="*[contains(@class,' topic/data ')][@outputclass=$whichVersion]/
                        *[contains(@class,' topic/data ')][@outputclass='authoritativeVersion']/@href">
            <fo:block>
              <fo:basic-link color="blue" text-decoration="underline"
                  external-destination="url({*[contains(@class,' topic/data ')][@outputclass=$whichVersion]/*[contains(@class,' topic/data ')][@outputclass='authoritativeVersion']/@href})">
                <xsl:value-of
                  select="*[contains(@class,' topic/data ')][@outputclass=$whichVersion]/*[contains(@class,' topic/data ')][@outputclass='authoritativeVersion']/@href"/>
              </fo:basic-link>
              <fo:inline> (Authoritative version)</fo:inline>
            </fo:block>
          </xsl:if>
          <xsl:for-each select="*[contains(@class,' topic/data ')][@outputclass=$whichVersion]/*[contains(@class,' topic/data ')][@outputclass='versionLink']">
            <fo:block text-decoration="underline">
              <fo:basic-link external-destination="url({./@href})" color="blue">
                <xsl:value-of select="./@href"/>
              </fo:basic-link>
            </fo:block>
          </xsl:for-each>
        </fo:block>
      </xsl:when>
      <xsl:otherwise>
        <fo:block xsl:use-attribute-sets="cover_category_body">
          <xsl:text>Not applicable</xsl:text>
        </fo:block>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <!-- The following template overrides the entire front matter (cover) handling. Whatever is within this template will appear first in the document using the front-matter page sequence. You must have an internet connection to grab the OASIS logo. -->
  <xsl:template name="createFrontMatter">
    <fo:page-sequence master-reference="front-matter" format="1"
      xsl:use-attribute-sets="__force__page__count">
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
        <!-- Main document title -->
        <fo:block xsl:use-attribute-sets="oasis-head" text-align="left" font-size="22pt"
          margin-bottom=".25in">
          <xsl:value-of select="$hwDocumentTitle"/>
        </fo:block>
        <!-- committe draft (h2)-->
        <fo:block xsl:use-attribute-sets="cover_category_label oasis-head oasis-h2">
          <xsl:value-of
            select="/*[contains(@class,' bookmap/bookmap ')]/*
                    /*[contains(@class,' bookmap/booktitle ')]
                    /*[contains(@class,' bookmap/booktitlealt ')][@outputclass='specificationLevel']"/>
        </fo:block>
        <!-- date (h2)-->
        <fo:block xsl:use-attribute-sets="cover_category_label oasis-head oasis-h2">
          <xsl:value-of
            select="/*[contains(@class,' bookmap/bookmap ')]/*
                    /*[contains(@class,' bookmap/booktitle ')]
                    /*[contains(@class,' bookmap/booktitlealt ')][@outputclass='specificationApproved']"
          />
        </fo:block>
        <!-- uris -->
        <fo:block xsl:use-attribute-sets="cover_category_label cover_category_label_spacing oasis-head">
          <xsl:text>Specification URIs:</xsl:text>
          <xsl:for-each select="/*[contains(@class,' bookmap/bookmap ')]/*
                                /*[contains(@class,' bookmap/bookmeta ')]
                                /*[contains(@class,' topic/data ')][@outputclass='specificationURIs']
                                /*">
            <fo:block><xsl:value-of select="."/></fo:block>
          </xsl:for-each>
        </fo:block>
        <!-- this version (each format) -->
        <fo:block xsl:use-attribute-sets="cover_category_label_spacing">
          <fo:inline xsl:use-attribute-sets="cover_category_label oasis-head">
            <xsl:text>This Version:</xsl:text>
          </fo:inline>
          <xsl:apply-templates select="/*[contains(@class,' bookmap/bookmap ')]/*
                                       /*[contains(@class,' bookmap/bookmeta ')]"
                               mode="output-cover-version-links">
            <xsl:with-param name="whichVersion" select="'thisVersion'"/>
          </xsl:apply-templates>
        </fo:block>
        <!-- previous verison -->
        <fo:block xsl:use-attribute-sets="cover_category_label_spacing">
          <fo:inline xsl:use-attribute-sets="cover_category_label oasis-head">
            <xsl:text>Previous Version:</xsl:text>
          </fo:inline>
          <xsl:apply-templates select="/*[contains(@class,' bookmap/bookmap ')]/*
                                       /*[contains(@class,' bookmap/bookmeta ')]"
                               mode="output-cover-version-links">
            <xsl:with-param name="whichVersion" select="'previousVersion'"/>
          </xsl:apply-templates>
        </fo:block>
        <!-- latest verison  (each format) -->
        <fo:block xsl:use-attribute-sets="cover_category_label_spacing">
          <fo:inline xsl:use-attribute-sets="cover_category_label oasis-head">
            <xsl:text>Latest Version:</xsl:text>
          </fo:inline>
          <xsl:apply-templates select="/*[contains(@class,' bookmap/bookmap ')]/*
                                       /*[contains(@class,' bookmap/bookmeta ')]"
                               mode="output-cover-version-links">
            <xsl:with-param name="whichVersion" select="'latestVersion'"/>
          </xsl:apply-templates>
        </fo:block>
        <!-- tc -->
        <fo:block xsl:use-attribute-sets="cover_category_label_spacing">
          <fo:inline xsl:use-attribute-sets="cover_category_label oasis-head">
            <xsl:text>Technical Committee:</xsl:text>
          </fo:inline>
          <fo:block xsl:use-attribute-sets="cover_category_body">
            <xsl:for-each select="/*[contains(@class,' bookmap/bookmap ')]/*
                                  /*[contains(@class,' bookmap/bookmeta ')]
                                  /*[contains(@class,' topic/data ')][@outputclass='technicalCommittee']">
              <fo:basic-link color="blue" text-decoration="underline" external-destination="url({./@href})">
                <xsl:value-of select="."/>
              </fo:basic-link>
            </xsl:for-each>
          </fo:block>
        </fo:block>
        <!-- chair -->
        <fo:block xsl:use-attribute-sets="cover_category_label_spacing">
          <fo:inline xsl:use-attribute-sets="cover_category_label oasis-head">
            <xsl:text>Chair:</xsl:text>
          </fo:inline>
          <fo:block xsl:use-attribute-sets="cover_category_body">
            <xsl:value-of select="/*[contains(@class,' bookmap/bookmap ')]/*
                                  /*[contains(@class,' bookmap/bookmeta ')]
                                  /*[contains(@class,' topic/data ')][@outputclass='tcChair']"/>
          </fo:block>
        </fo:block>
        <!-- editors -->
        <fo:block xsl:use-attribute-sets="cover_category_label_spacing">
          <fo:inline xsl:use-attribute-sets="cover_category_label oasis-head">
            <xsl:text>Editors:</xsl:text>
          </fo:inline>
          <xsl:for-each select="/*[contains(@class,' bookmap/bookmap ')]/*
                                /*[contains(@class,' bookmap/bookmeta ')]
                                /*[contains(@class,' topic/data ')][@outputclass='specEditor']">
            <fo:block xsl:use-attribute-sets="cover_category_body">
              <xsl:value-of select="."/>
            </fo:block>
          </xsl:for-each>
        </fo:block>
        <!-- related work -->
        <fo:block xsl:use-attribute-sets="cover_category_label_spacing">
          <fo:inline xsl:use-attribute-sets="cover_category_label oasis-head">
            <xsl:text>Related work:</xsl:text>
          </fo:inline>
          <fo:block-container>
            <fo:block>
              <fo:inline xsl:use-attribute-sets="cover_category_body">
                <xsl:text>This specification replaces or supercedes:</xsl:text>
              </fo:inline>
            </fo:block>
            <xsl:for-each
              select="/*[contains(@class,' bookmap/bookmap ')]/*
                      /*[contains(@class,' bookmap/bookmeta ')]
                      /*[contains(@class,' topic/data ')][@outputclass='relatedWork']
                      /*[contains(@class,' topic/data ')][@outputclass='supercedesWork']">
              <fo:block xsl:use-attribute-sets="cover_category_body_indent">
                <xsl:value-of select="."/>
                <xsl:if test="@href">
                  <fo:basic-link external-destination="url({./@href})" color="blue" text-decoration="underline">
                    <xsl:text> (</xsl:text>
                    <xsl:value-of select="./@href"/>
                    <xsl:text>) </xsl:text>
                  </fo:basic-link>
                </xsl:if>
              </fo:block>
            </xsl:for-each>
          </fo:block-container>
          <fo:block-container>
            <fo:block>
              <fo:inline xsl:use-attribute-sets="cover_category_body">
                <xsl:text>This specification is related to:</xsl:text>
              </fo:inline>
            </fo:block>
            <xsl:for-each
              select="/*[contains(@class,' bookmap/bookmap ')]/*
                      /*[contains(@class,' bookmap/bookmeta ')]
                      /*[contains(@class,' topic/data ')][@outputclass='relatedWork']
                      /*[contains(@class,' topic/data ')][@outputclass='relatedToWork']">
              <fo:block xsl:use-attribute-sets="cover_category_body_indent">
                <xsl:value-of select="."/>
                <xsl:if test="@href">
                  <fo:basic-link external-destination="url({./@href})" color="blue" text-decoration="underline">
                    <xsl:text> (</xsl:text>
                    <xsl:value-of select="./@href"/>
                    <xsl:text>) </xsl:text>
                  </fo:basic-link>
                </xsl:if>
              </fo:block>
            </xsl:for-each>
          </fo:block-container>
        </fo:block>
        <!-- namespace -->
        <fo:block xsl:use-attribute-sets="cover_category_label_spacing">
          <fo:inline xsl:use-attribute-sets="cover_category_label oasis-head">
            <xsl:text>Declared XML Namespace:</xsl:text>
          </fo:inline>
          <fo:block xsl:use-attribute-sets="cover_category_body">
            <xsl:value-of
              select="/*[contains(@class,' bookmap/bookmap ')]/*
                      /*[contains(@class,' bookmap/bookmeta ')]
                      /*[contains(@class,' topic/data ')][@outputclass='declaredNamespace']"/>
          </fo:block>
        </fo:block>
        <!-- abastract -->
        <fo:block xsl:use-attribute-sets="cover_category_label_spacing">
          <fo:inline xsl:use-attribute-sets="cover_category_label oasis-head">
            <xsl:text>Abstract:</xsl:text>
          </fo:inline>
          <fo:block xsl:use-attribute-sets="cover_category_body">
            <xsl:apply-templates select="/*[contains(@class,' bookmap/bookmap ')]/*
                                         /*[contains(@class,' bookmap/bookmeta ')]
                                         /*[contains(@class,' map/shortdesc ')][@outputclass='specificationAbstract']"/>
          </fo:block>
        </fo:block>
        <!-- status -->
        <fo:block xsl:use-attribute-sets="cover_category_label_spacing">
          <fo:inline xsl:use-attribute-sets="cover_category_label oasis-head">
            <xsl:text>Status:</xsl:text>
          </fo:inline>
          <fo:block xsl:use-attribute-sets="cover_category_body">
            <xsl:variable name="tcPage" select="/*[contains(@class,' bookmap/bookmap ')]/*
                                                /*[contains(@class,' bookmap/bookmeta ')]
                                                /*[contains(@class,' topic/data ')][@outputclass='technicalCommittee']
                                                /@href"/>
            <xsl:variable name="iprPage" select="/*[contains(@class,' bookmap/bookmap ')]/*
                                                 /*[contains(@class,' bookmap/bookmeta ')]
                                                 /*[contains(@class,' topic/data ')][@outputclass='iprPolicy']
                                                 /@href"/>
            <xsl:variable name="errata" select="/*[contains(@class,' bookmap/bookmap ')]/*
                                                /*[contains(@class,' bookmap/bookmeta ')]
                                                /*[contains(@class,' topic/data ')][@outputclass='errata']
                                                /@href"/>
            <fo:block xsl:use-attribute-sets="cover_paras">This document was last revised or
              approved by the OASIS Darwin Information Typing Architecture (DITA) TC on the above
              date. The level of approval is also listed above. Check the "Latest Version" or "Latest
              Approved Version" location noted above for possible later revisions of this document. </fo:block>
            <fo:block xsl:use-attribute-sets="cover_paras">Technical Committee members should send
              comments on this specification to the Technical Committee’s email list. Others should
              send comments to the Technical Committee by using the “Send A Comment” button on the
              Technical Committee’s web page at <fo:basic-link
                external-destination="url({$tcPage})"
                color="blue" text-decoration="underline"
                ><xsl:value-of select="$tcPage"/></fo:basic-link>. </fo:block>
            <fo:block xsl:use-attribute-sets="cover_paras">For information on whether any patents
              have been disclosed that may be essential to implementing this specification, and any
              offers of patent licensing terms, please refer to the Intellectual Property Rights
              section of the Technical Committee web page (<fo:basic-link
                external-destination="url({$iprPage})"
                color="blue" text-decoration="underline"
                ><xsl:value-of select="$iprPage"/></fo:basic-link>). </fo:block>
            <fo:block xsl:use-attribute-sets="cover_paras">The non-normative errata page for this
              specification is located at <fo:basic-link
                external-destination="url({$errata})"
                color="blue" text-decoration="underline"
                ><xsl:value-of select="$errata"/></fo:basic-link>.</fo:block>
          </fo:block>
        </fo:block>
        <!--  notices -->
        <fo:block xsl:use-attribute-sets="cover_category_label oasis-head oasis-h2"
          break-before="page">
          <xsl:text>Notices</xsl:text>
        </fo:block>
        <fo:block xsl:use-attribute-sets="cover_category_body">
          <fo:block xsl:use-attribute-sets="cover_paras">Copyright © OASIS® 2010. All Rights Reserved. </fo:block>
          <fo:block xsl:use-attribute-sets="cover_paras">All capitalized terms in the following text have the meanings assigned to them
            in the OASIS Intellectual Property Rights Policy (the "OASIS IPR Policy"). The full
            Policy may be found at the OASIS website. </fo:block>
          <fo:block xsl:use-attribute-sets="cover_paras">This document and translations of it may be copied and furnished to others, and
            derivative works that comment on or otherwise explain it or assist in its implementation
            may be prepared, copied, published, and distributed, in whole or in part, without
            restriction of any kind, provided that the above copyright notice and this section are
            included on all such copies and derivative works. However, this document itself may not
            be modified in any way, including by removing the copyright notice or references to
            OASIS, except as needed for the purpose of developing any document or deliverable
            produced by an OASIS Technical Committee (in which case the rules applicable to
            copyrights, as set forth in the OASIS IPR Policy, must be followed) or as required to
            translate it into languages other than English. </fo:block>
          <fo:block xsl:use-attribute-sets="cover_paras">The limited permissions granted above are perpetual and will not be revoked by
            OASIS or its successors or assigns. </fo:block>
          <fo:block xsl:use-attribute-sets="cover_paras">This document and the information contained herein is provided on an "AS IS"
            basis and OASIS DISCLAIMS ALL WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED
            TO ANY WARRANTY THAT THE USE OF THE INFORMATION HEREIN WILL NOT INFRINGE ANY OWNERSHIP
            RIGHTS OR ANY IMPLIED WARRANTIES OF MERCHANTABILITY OR FITNESS FOR A PARTICULAR PURPOSE. </fo:block>
          <fo:block xsl:use-attribute-sets="cover_paras">OASIS requests that any OASIS Party or any other party that believes it has
            patent claims that would necessarily be infringed by implementations of this OASIS
            Committee Specification or OASIS Standard, to notify OASIS TC Administrator and provide
            an indication of its willingness to grant patent licenses to such patent claims in a
            manner consistent with the IPR Mode of the OASIS Technical Committee that produced this
            specification. </fo:block>
          <fo:block xsl:use-attribute-sets="cover_paras">OASIS invites any party to contact the OASIS TC Administrator if it is aware of
            a claim of ownership of any patent claims that would necessarily be infringed by
            implementations of this specification by a patent holder that is not willing to provide
            a license to such patent claims in a manner consistent with the IPR Mode of the OASIS
            Technical Committee that produced this specification. OASIS may include such claims on
            its website, but disclaims any obligation to do so. </fo:block>
          <fo:block xsl:use-attribute-sets="cover_paras">OASIS takes no position regarding the validity or scope of any intellectual
            property or other rights that might be claimed to pertain to the implementation or use
            of the technology described in this document or the extent to which any license under
            such rights might or might not be available; neither does it represent that it has made
            any effort to identify any such rights. Information on OASIS' procedures with respect to
            rights in any document or deliverable produced by an OASIS Technical Committee can be
            found on the OASIS website. Copies of claims of rights made available for publication
            and any assurances of licenses to be made available, or the result of an attempt made to
            obtain a general license or permission for the use of such proprietary rights by
            implementers or users of this OASIS Committee Specification or OASIS Standard, can be
            obtained from the OASIS TC Administrator. OASIS makes no representation that any
            information or list of intellectual property rights will at any time be complete, or
            that any claims in such list are, in fact, Essential Claims. </fo:block>
          <fo:block xsl:use-attribute-sets="cover_paras">
            <xsl:apply-templates
              select="/*[contains(@class,' bookmap/bookmap ')]/*
                      /*[contains(@class,' bookmap/bookmeta ')]
                      /*[contains(@class,' topic/data ')][@outputclass='specTrademarks']"/>
          </fo:block>
        </fo:block>
      </fo:flow>
    </fo:page-sequence>
  </xsl:template>

  <xsl:template match="*[contains(@class,' topic/data ')][@outputclass='specTrademarks']">
    <xsl:apply-templates/>
  </xsl:template>

  <xsl:template match="*[contains(@class,' topic/data ')][@outputclass='specTrademarks']//*[contains(@class,' topic/xref ')]" priority="2">
    <fo:basic-link color="blue" text-decoration="underline" external-destination="url({./@href})">
      <xsl:apply-templates/>
    </fo:basic-link>
  </xsl:template>

  <!-- All pages use a (currently) blank header template called "defaultHeader" -->
  <xsl:template name="defaultHeader">
  </xsl:template>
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
    <fo:block margin-left=".5in" margin-right=".5in" margin-bottom="0in">
      <fo:table width="100%">
        <fo:table-column/>
        <fo:table-column/>
        <fo:table-body>
          <fo:table-row height=".2in">
            <fo:table-cell>
              <!-- abbreviated document name -->
              <fo:block xsl:use-attribute-sets="__body__even__footer">
                <xsl:value-of select="$short-name"/>
              </fo:block>
            </fo:table-cell>
            <fo:table-cell>
              <!-- approval date -->
              <fo:block xsl:use-attribute-sets="__body__even__footer" text-align="right">
                <xsl:value-of select="$oasis-date"/>
              </fo:block>
            </fo:table-cell>
          </fo:table-row>
          <fo:table-row height=".2in">
            <!-- copyright statement -->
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
  <!-- The following block overrides commons.xsl, to ensure that TOC page number references to section titles are rendered; not currently in use. -->
  <!--<xsl:template match="*[contains(@class,' topic/section ')]/*[contains(@class,' topic/title ')]">
    <fo:block xsl:use-attribute-sets="section.title" id="{@id}">
      <fo:inline id="{concat('_OPENTOPIC_TOC_PROCESSING_', generate-id(..))}"/>
      <xsl:call-template name="getTitle"/>
    </fo:block>
    </xsl:template>-->
  <!-- the following overrides commons.xsl to ignore oasis cover and topics with @outputclass="appendix" (appendix topics will be handled separately) -->
  <xsl:template match="*[not(contains(@otherprops, 'oasis-cover')) ]" mode="processTopicTitle">
    <xsl:variable name="level">
      <!-- Though the context node is not an appendix, it may be the descendant of one -->
      <xsl:choose>
        <!-- This is changing::If I'm a descendant of an appendix, subtract one from the count to account for the fact that all level 1 appendices are nested in a container (in "topicgroup" style). From now on, anything that looks for $level will see the adjusted appendix level and the uneffected topic heading level. -->
        <xsl:when test="ancestor::*[contains(@outputclass, 'appendix')]">
          <xsl:value-of select="count(ancestor::*[contains(@class,' topic/topic ')])"/>
          <!--<xsl:value-of select="count(ancestor::*[contains(@class,' topic/topic ')])"/>-->
        </xsl:when>
        <!-- If there is no appendix in my blood line, count all of my ancestor topics -->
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
      <!-- If the topic which contains my topic contains "appendix" outputclass, then I should be treated as a hevel 1 appendix, even though my nesting order makes me a level 2. oasis rules require that each appendix start on a new page -->
      <!--<xsl:if test="../parent::*[contains(@outputclass, 'appendix')]">
        <xsl:attribute name="break-before">page</xsl:attribute>
      </xsl:if>-->
      <xsl:call-template name="processAttrSetReflection">
        <xsl:with-param name="attrSet" select="$attrSet1"/>
        <xsl:with-param name="path" select="'../../cfg/fo/attrs/commons-attr.xsl'"/>
      </xsl:call-template>
      <fo:block>
        <!-- s.park: added here; removed from a preceding fo:inline -->
        <xsl:attribute name="id">
          <xsl:value-of select="parent::node()/@id"/>
        </xsl:attribute>
        <!-- If I'm the title of the appendix topic container, make me disappear. -->
        <!--<xsl:if test="parent::*[contains(@outputclass, 'appendix')]">
          <!-\-<xsl:attribute name="color">#66116D</xsl:attribute>
          <xsl:attribute name="font-family">Arial, Helvetica, sans-serif</xsl:attribute>
          <xsl:attribute name="font-weight">bold</xsl:attribute>
          <xsl:attribute name="font-size">20pt</xsl:attribute>-\->
          <xsl:attribute name="keep-with-next">auto</xsl:attribute>
          <xsl:attribute name="color">white</xsl:attribute>
          <xsl:attribute name="font-family">Arial, Helvetica, sans-serif</xsl:attribute>
          <xsl:attribute name="font-size">0pt</xsl:attribute>
        </xsl:if>-->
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
    <!--<xsl:if test="$level = 0">
      <!-\- s.park: relevant only if using @outputclass='appendix' -\->
      <fo:block font-size="18pt" color="#66116D">
        <fo:marker marker-class-name="current-header">
          <xsl:call-template name="getTitle"/>
        </fo:marker>
        <xsl:comment>s.park; this is the appendix container</xsl:comment>
      </fo:block>
    </xsl:if>-->
    <xsl:if test="$level = 1">
      <!-- s.park: add choose to intercept appendix -->
      <xsl:choose>
        <xsl:when test="ancestor-or-self::*[contains(@outputclass, 'appendix')]">
          <!--<fo:block>
            <fo:marker marker-class-name="current-header">
              <xsl:call-template name="getTitle"/>
            </fo:marker>
            <xsl:comment>s.park; this is level1 appendix</xsl:comment>
            </fo:block>-->
          <fo:block>
            <fo:marker marker-class-name="current-header">
              <xsl:call-template name="getTitle"/>
            </fo:marker>
          </fo:block>
        </xsl:when>
        <xsl:otherwise>
          <fo:block>
            <fo:marker marker-class-name="current-header">
              <xsl:call-template name="getTitle"/>
            </fo:marker>
          </fo:block>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:if>
    <xsl:if test="$level = 2">
      <!-- Jan06-2010 Suite: adding keep-with-next to avoid widowed headings.-->
      <xsl:choose>
        <xsl:when test="ancestor-or-self::*[contains(@outputclass, 'appendix')]">
          <!--<fo:block keep-with-next="always">
            <fo:marker marker-class-name="current-h2">
              <xsl:call-template name="getTitle"/>
            </fo:marker>
            <fo:block>
              <xsl:comment>s.park; this is level2 appendix</xsl:comment>
            </fo:block>
            </fo:block>-->
          <fo:block keep-with-next="always">
            <fo:marker marker-class-name="current-h2">
              <xsl:call-template name="getTitle"/>
            </fo:marker>
          </fo:block>
        </xsl:when>
        <xsl:otherwise>
          <fo:block keep-with-next="always">
            <fo:marker marker-class-name="current-h2">
              <xsl:call-template name="getTitle"/>
            </fo:marker>
          </fo:block>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:if>
  </xsl:template>

  <!-- s.park 13 May 2010: added for numbering
  original: http://tech.groups.yahoo.com/group/dita-users/message/6084-->
  <!--
    Maximum level to which Topic titles are numbered.
    See "getTitleNumber" template below
  -->
  <xsl:key name="topicref-ids" match="*[contains(@class,' map/topicref ')][@id]" use="@id"/>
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
        <xsl:when test="not(parent::*[contains(@class,'topic/topic')])">
          <!-- Not working on a topic title, no number -->
        </xsl:when>
        <xsl:when test="key('topicref-ids',$uniqueid)[1]
             /*[contains(@class,' map/topicmeta ')]
             /*[contains(@class,' topic/data ')][@name='topicid']
             /*[contains(@class,' topic/data ')][@name='number']">
          <!-- Found the pre-generated number -->
          <xsl:value-of select="key('topicref-ids',$uniqueid)[1]
             /*[contains(@class,' map/topicmeta ')]
             /*[contains(@class,' topic/data ')][@name='topicid']
             /*[contains(@class,' topic/data ')][@name='number']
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

  <!-- Gets navigation title of current topic, used for bookmarks/TOC -->
  <xsl:template name="getNavTitle">
      <!-- topicNumber = the # of times this topic has appeared. When topicNumber=3,
           this copy of the topic is based on its third appearance in the map. -->
      <xsl:param name="topicNumber"/>
      <xsl:variable name="id" select="@id"/>
      <xsl:variable name="topicref" select="$map//*[@id = $id]"/>

      <xsl:choose>
          <xsl:when test="$topicNumber!='' and
                          $topicref and
                          $topicref[position()=$topicNumber]/@locktitle='yes' and
                          $topicref[position()=$topicNumber]/@navtitle">
              <xsl:if test="key('topicref-ids',$id)[number($topicNumber)]/*[contains(@class,' map/topicmeta ')]
                   /*[contains(@class,' topic/data ')][@name='topicid']
                   /*[contains(@class,' topic/data ')][@name='number']">
                <!-- Found the pre-generated number -->
                <xsl:value-of select="key('topicref-ids',$id)[number($topicNumber)]/*[contains(@class,' map/topicmeta ')]
                   /*[contains(@class,' topic/data ')][@name='topicid']
                   /*[contains(@class,' topic/data ')][@name='number']
                   /@value"/>
                <xsl:text> </xsl:text>
              </xsl:if>
              <xsl:value-of select="$topicref[position()=$topicNumber]/@navtitle"/>
          </xsl:when>
          <xsl:when test="$topicNumber='' and $topicref and $topicref/@locktitle='yes' and $topicref/@navtitle">
              <xsl:if test="key('topicref-ids',$id)/*[contains(@class,' map/topicmeta ')]
                   /*[contains(@class,' topic/data ')][@name='topicid']
                   /*[contains(@class,' topic/data ')][@name='number']">
                <!-- Found the pre-generated number -->
                <xsl:value-of select="key('topicref-ids',$id)/*[contains(@class,' map/topicmeta ')]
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
  </xsl:template>



  <!-- When you are of appendix blood, your ancestor count should be one less than the sum of your topic ancestors. Your number should be prefixed by the word "Appendix", and the format numbering for descendants must be alpha.num.num.num..... -->
  <xsl:template name="getAppendixNumber">
    <xsl:variable name="level" select="ancestor::*[contains(@class,' topic/topic ')]"/>
    <xsl:if test="not(count($level) &gt; $topicTitle.numLevel)">
      <xsl:text>Appendix </xsl:text>
      <!--(level <xsl:value-of select="count($level)"/>)-->
      <xsl:choose>
        <xsl:when test="count($level)=1">
          <xsl:number count="*[contains(@outputclass, 'appendix')]" level="single" format="A "
            from="A"/>
        </xsl:when>
        <xsl:otherwise>
          <!--<xsl:number
            count="*//*[contains(@outputclass, 'appendix')]//*[contains(@class,' topic/topic ')]"
            level="multiple" format="A.1"/>-->
          <xsl:number count="*/*[contains(@class,' topic/topic ')]" level="multiple" format="A.1"/>
        </xsl:otherwise>
      </xsl:choose>
      <!--<xsl:number
        count="*[contains(@class,' topic/topic ')][ancestor::*[contains(@outputclass, 'appendix')]]"
        level="multiple" format="A.1"/>-->
      <xsl:text> </xsl:text>
    </xsl:if>
    <!-- the choose is an artifact of a previous failed strategy; should simplify if no other purpose for choose is discovered -->
  </xsl:template>
  <!--<xsl:template name="getAppendixNumber">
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
      <xsl:when test="count($level)=1">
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
      </xsl:when>
      <!-\- the choose is an artifact of a previous failed strategy; should simplify if no other purpose for choose is discovered -\->
      <xsl:otherwise/>
      <!-\- no title numbering at nth level where n >
        $topicTitle.numLevel -\->
    </xsl:choose>
  </xsl:template>-->
  <!-- This template is called when no appendix is within the blood line. -->
  <!--<xsl:template name="getTitleNumber">
    <xsl:variable name="level"
      select="ancestor::*[
      contains(@class,' topic/topic ') and
      not(contains(@otherprops, 'oasis-cover'))]"/>
    <xsl:choose>
      <xsl:when test="count($level)=0">
        <xsl:for-each select="$level">
          <xsl:value-of select="count(preceding-sibling::*[contains(@class,' topic/topic ')]) + 1 "/>
          <xsl:text> </xsl:text>
        </xsl:for-each>
      </xsl:when>
      <xsl:when test="not(count($level) &gt; $topicTitle.numLevel)">
        <xsl:if test="ancestor::*[contains(@outputclass, 'appendix')]">
          <xsl:text>Appendix </xsl:text>
          <xsl:number
            count="*[
            contains(@class,' topic/topic ') and
            contains(@outputclass, 'appendix')]"
              level="single" format="A"/>
        </xsl:if>
        <xsl:choose>
          <xsl:when test="ancestor::*[contains(@outputclass, 'appendix')]">
            <xsl:number
              count="*[
              contains(@class,' topic/topic ') and
              contains(@outputclass, 'appendix')]"
              level="multiple" format="1.1 "/>
          </xsl:when>
          <xsl:otherwise>
            <xsl:number
              count="*[
            contains(@class,' topic/topic ') and
            not(contains(@otherprops, 'oasis-cover'))]"
              level="multiple" format="1.1 "/>
          </xsl:otherwise>
        </xsl:choose>
        <xsl:text> </xsl:text>
      </xsl:when>
      <!-\- the choose is an artifact of a previous failed strategy; should simplify if no other purpose for choose is discovered -\->
      <xsl:otherwise/>
      <!-\- no title numbering at nth level where n >
        $topicTitle.numLevel -\->
    </xsl:choose>
  </xsl:template>-->
  <!-- original, good:: -->
  <xsl:template name="getTitleNumber">
    <xsl:variable name="level"
      select="ancestor::*[       contains(@class,' topic/topic ') and       not(contains(@otherprops, 'oasis-cover'))]"/>
    <xsl:choose>
      <xsl:when test="count($level)=0">
        <xsl:for-each select="$level">
          <xsl:value-of select="count(preceding-sibling::*[contains(@class,' topic/topic ')]) + 1 "/>
          <xsl:text> </xsl:text>
        </xsl:for-each>
      </xsl:when>
      <xsl:when test="not(count($level) &gt; $topicTitle.numLevel)">
        <xsl:number
          count="*[           contains(@class,' topic/topic ') and           not(contains(@otherprops, 'oasis-cover'))]"
          level="multiple" format="1.1 "/>
        <xsl:text> </xsl:text>
      </xsl:when>
      <!-- the choose is an artifact of a previous failed strategy; should simplify if no other purpose for choose is discovered -->
      <xsl:otherwise/>
      <!-- no title numbering at nth level where n >
        $topicTitle.numLevel -->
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
              <xsl:when test="contains(@otherprops,'sortable')">
                <xsl:apply-templates select="*[contains(@class, ' topic/dlentry ')]">
                  <xsl:sort
                    select="opentopic-func:getSortString(normalize-space( opentopic-func:fetchValueableText(*[contains(@class, ' topic/dt ')]) ))"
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
        <xsl:apply-templates/>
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
          <xsl:apply-templates/>
        </fo:block>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  <xsl:template match="*[contains(@class, ' topic/dt ')]">
    <fo:block xsl:use-attribute-sets="dlentry.dt__content">
      <xsl:apply-templates/>
    </fo:block>
  </xsl:template>
  <xsl:template match="*[contains(@class, ' topic/dd ')]">
    <fo:block xsl:use-attribute-sets="dlentry.dd__content">
      <xsl:choose>
        <xsl:when test="../preceding-sibling::*[           contains(@class, ' topic/dlhead ')]"/>
        <xsl:otherwise>
          <xsl:attribute name="margin-left">.15in</xsl:attribute>
        </xsl:otherwise>
      </xsl:choose>
      <xsl:apply-templates/>
    </fo:block>
  </xsl:template>
  <!-- end definition list handling override -->

  <!-- Use the shortdesc generated in the map, rather than re-doing it -->
  <xsl:template name="insertLinkShortDesc">
		<xsl:param name="destination"/>
		<xsl:param name="element"/>
		<xsl:param name="linkScope"/>
        <xsl:choose>
            <xsl:when test="*[contains(@class,' topic/desc ')]">
                <fo:block xsl:use-attribute-sets="link__shortdesc">
                    <xsl:apply-templates select="*[contains(@class, ' topic/desc ')]"/>
                </fo:block>
            </xsl:when>
            <!-- External: do not attempt to retrieve. -->
            <xsl:when test="$linkScope='external'">
            </xsl:when>
            <!-- When the target has a short description and no local override, use the target -->
            <xsl:when test="$element/*[contains(@class, ' topic/shortdesc ')]">
                <fo:block xsl:use-attribute-sets="link__shortdesc">
                    <xsl:apply-templates select="$element/*[contains(@class, ' topic/shortdesc ')]"/>
                </fo:block>
            </xsl:when>
        </xsl:choose>
    </xsl:template>

</xsl:stylesheet>
