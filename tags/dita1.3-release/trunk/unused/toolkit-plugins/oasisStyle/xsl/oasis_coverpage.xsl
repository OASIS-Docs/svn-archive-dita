<?xml version="1.0"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

  <xsl:param name="DITAEXT" select="'.xml'"/>
  <xsl:param name="OUTEXT" select="'.html'"/>
  <!-- Valid format values: xhtml, htmlhelp -->
  <xsl:param name="FORMAT" select="'xhtml'"/>

  <xsl:output 
    doctype-public="-//W3C//DTD XHTML 1.0 Transitional//EN"
    doctype-system="http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd"
    method="xhtml"
    indent="no"/>

  <xsl:variable name="newline"><xsl:text>
</xsl:text></xsl:variable>
  <xsl:variable name="tcPage"><xsl:value-of select="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='technicalCommittee']/@href"/></xsl:variable>
  <xsl:variable name="tcIpr"><xsl:value-of select="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='iprPolicy']/@href"/></xsl:variable>

  <xsl:template match="/">
    <html><xsl:value-of select="$newline"/>
      <head><xsl:value-of select="$newline"/>
        <meta http-equiv="Content-Type" content="text/html; charset=utf-8" /><xsl:value-of select="$newline"/>
        <meta content="Copyright © OASIS Open 2010" name="copyright" /><xsl:value-of select="$newline"/>
        <meta content=" Copyright © OASIS 2010" name="DC.rights.owner" /><xsl:value-of select="$newline"/>
        <link href="http://docs.oasis-open.org/templates/css/OASIS_Specification_Template_v1-0.css" rel="stylesheet" type="text/css" /><xsl:value-of select="$newline"/>
        <title><xsl:value-of select="$newline"/>
          <xsl:apply-templates select="/*/*[@outputclass='specificationTitles']/*[@outputclass='specificationShorttitle']"/><xsl:value-of select="$newline"/>
        </title><xsl:value-of select="$newline"/>
        <xsl:if test="$FORMAT!='htmlhelp'">
          <xsl:if test="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='thisVersion']/*[@format='html']/@href"><xsl:value-of select="$newline"/>
            <!--<base>
              <xsl:attribute name="href">
                <xsl:value-of select="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='thisVersion']/*[@format='html']/@href"/>
              </xsl:attribute>
            </base><xsl:value-of select="$newline"/>-->
          </xsl:if>
        </xsl:if>
      </head><xsl:value-of select="$newline"/>
      <body><xsl:value-of select="$newline"/>
        <p><img src="http://docs.oasis-open.org/templates/OASISLogo.jpg" alt="OASIS logo" width="203" height="54" /></p><xsl:value-of select="$newline"/>

        <div><xsl:value-of select="$newline"/>
          <xsl:apply-templates select="/*/*[@outputclass='specificationTitles']"/>
          <xsl:apply-templates select="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='specificationURIs']"/>
          <xsl:apply-templates select="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='thisVersion']"/>
          <xsl:apply-templates select="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='previousVersion']"/>
          <xsl:apply-templates select="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='latestVersion']"/>
          <xsl:apply-templates select="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='technicalCommittee']"/>
          <xsl:apply-templates select="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='tcChair']"/>
          <xsl:apply-templates select="/" mode="specEditors"/>
          <xsl:apply-templates select="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='relatedWork']"/>
          <xsl:apply-templates select="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='declaredNamespace']"/>
          <xsl:apply-templates select="/*/*[contains(@class,' bookmap/bookmeta ')]/*[contains(@class,' map/shortdesc ')]"/>
          <xsl:apply-templates select="/" mode="Status"/>
          <xsl:apply-templates select="/" mode="Notices"/>
        </div><xsl:value-of select="$newline"/>
        <div><xsl:value-of select="$newline"/>
          <xsl:if test="$FORMAT!='htmlhelp'">
            <p class="heading1">Table of Contents</p><xsl:value-of select="$newline"/>
            <xsl:apply-templates select="/*/*[contains(@class,' bookmap/chapter ')]" mode="toc"/>
            <xsl:apply-templates select="/*/*[contains(@class,' bookmap/appendix ')]" mode="toc"/>
          </xsl:if>
          <p></p><xsl:value-of select="$newline"/>
          <div class="familylinks"><xsl:value-of select="$newline"/>
            <div class="titlepageinfodescription">
              <xsl:variable name="firstTopic">
                <xsl:value-of select="/*/*[contains(@class,' bookmap/chapter ')][@href][1]/@href"/>
              </xsl:variable>
              <xsl:variable name="hoverHelp">
                <xsl:apply-templates select="/*/*[contains(@class,' bookmap/chapter ')][@href][1]/*[contains(@class,' map/topicmeta ')]/*[contains(@class,' map/shortdesc ')]"/>
              </xsl:variable>
              <strong>Next topic:</strong>
              <xsl:text> </xsl:text>
              <a>
                <xsl:attribute name="href">
                  <xsl:value-of select="substring-before($firstTopic,$DITAEXT)"/>
                  <xsl:value-of select="$OUTEXT"/>
                </xsl:attribute>
                <xsl:if test="normalize-space($hoverHelp)!=''">
                  <xsl:attribute name="title">
                    <xsl:value-of select="normalize-space($hoverHelp)"/>
                  </xsl:attribute>
                  <xsl:apply-templates select="/*/*[contains(@class,' bookmap/chapter ')][@href][1]" mode="getNum"/>
                  <xsl:text> </xsl:text>
                  <xsl:apply-templates select="/*/*[contains(@class,' bookmap/chapter ')][@href][1]" mode="getTitle"/>
                </xsl:if>
              </a>
            </div><xsl:value-of select="$newline"/>
          </div><xsl:value-of select="$newline"/>
        </div><xsl:value-of select="$newline"/>
      </body><xsl:value-of select="$newline"/>
    </html>
  </xsl:template>

  <xsl:template match="*[@outputclass='specificationTitles']">
    <xsl:apply-templates mode="spectitles"/>
  </xsl:template>
  <xsl:template match="*[@outputclass='specificationTitle']" mode="spectitles">
    <p class="title"><xsl:apply-templates/></p><xsl:value-of select="$newline"/>
  </xsl:template>
  <xsl:template match="*[@outputclass='specificationLevel']" mode="spectitles">
    <p class="subtitle"><xsl:apply-templates/></p><xsl:value-of select="$newline"/>
  </xsl:template>
  <xsl:template match="*[@outputclass='specificationApproved']" mode="spectitles">
    <p class="subtitle"><xsl:apply-templates/></p><xsl:value-of select="$newline"/>
  </xsl:template>
  <xsl:template match="*[@outputclass='specificationShorttitle']" mode="spectitles"/>
  <xsl:template match="*" mode="spectitles">
    <p class="subtitle"><xsl:apply-templates/></p><xsl:value-of select="$newline"/>
  </xsl:template>
  <xsl:template match="text()" mode="spectitles">
    <xsl:choose>
      <xsl:when test="normalize-space(.)=''"/>
      <xsl:otherwise><xsl:value-of select="."/></xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template match="*[@outputclass='specificationURIs']">
    <p class="titlepageinfo">Specification URIs:</p><xsl:value-of select="$newline"/>
    <xsl:if test="normalize-space(.)!=''">
      <p class="titlepageinfodescription"><xsl:apply-templates/></p><xsl:value-of select="$newline"/>
    </xsl:if>
  </xsl:template>

  <xsl:template match="*[@outputclass='thisVersion']">
    <p class="titlepageinfo">This Version:</p><xsl:value-of select="$newline"/>
    <xsl:choose>
      <xsl:when test="*"><xsl:apply-templates/></xsl:when>
      <xsl:otherwise><p class="titlepageinfodescription">Not applicable</p><xsl:value-of select="$newline"/></xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  <xsl:template match="*[@outputclass='previousVersion']">
    <p class="titlepageinfo">Previous Version:</p><xsl:value-of select="$newline"/>
    <xsl:choose>
      <xsl:when test="*"><xsl:apply-templates/></xsl:when>
      <xsl:otherwise><p class="titlepageinfodescription">Not applicable</p><xsl:value-of select="$newline"/></xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  <xsl:template match="*[@outputclass='latestVersion']">
    <p class="titlepageinfo">Latest Version:</p><xsl:value-of select="$newline"/>
    <xsl:choose>
      <xsl:when test="*"><xsl:apply-templates/></xsl:when>
      <xsl:otherwise><p class="titlepageinfodescription">Not applicable</p><xsl:value-of select="$newline"/></xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template match="*[@outputclass='authoritativeVersion']">
    <p class="titlepageinfodescription">
      <a href="{@href}">
        <xsl:value-of select="@href"/>
      </a>
      <xsl:text> (Authoritative version)</xsl:text>
    </p><xsl:value-of select="$newline"/>
  </xsl:template>

  <xsl:template match="*[@outputclass='versionLink']">
    <p class="titlepageinfodescription">
      <a href="{@href}"><xsl:value-of select="@href"/></a>
    </p><xsl:value-of select="$newline"/>
  </xsl:template>

  <xsl:template match="*[@outputclass='technicalCommittee']">
    <p class="titlepageinfo">Technical Committee:</p><xsl:value-of select="$newline"/>
    <xsl:if test="normalize-space(.)!=''">
      <p class="titlepageinfodescription">
        <a href="{$tcPage}"><xsl:apply-templates/></a>
      </p><xsl:value-of select="$newline"/>
    </xsl:if>
  </xsl:template>

  <xsl:template match="*[@outputclass='tcChair']">
    <p class="titlepageinfo">Chair</p><xsl:value-of select="$newline"/>
    <xsl:if test="normalize-space(.)!=''">
      <p class="titlepageinfodescription"><xsl:apply-templates/></p><xsl:value-of select="$newline"/>
    </xsl:if>
  </xsl:template>

  <xsl:template match="/" mode="specEditors">
    <xsl:if test="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='specEditor']">
      <xsl:choose>
        <xsl:when test="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='specEditor'][2]">
          <p class="titlepageinfo">Editors:</p><xsl:value-of select="$newline"/>
        </xsl:when>
        <xsl:otherwise>
          <p class="titlepageinfo">Editor:</p><xsl:value-of select="$newline"/>
        </xsl:otherwise>
      </xsl:choose>
      <xsl:apply-templates select="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='specEditor']"/>
    </xsl:if>
  </xsl:template>

  <xsl:template match="*[@outputclass='specEditor']">
    <p class="titlepageinfodescription"><xsl:apply-templates/></p><xsl:value-of select="$newline"/>
  </xsl:template>

  <xsl:template match="*[@outputclass='relatedWork']">
    <p class="titlepageinfo">Related Work:</p><xsl:value-of select="$newline"/>
    <xsl:if test="*[@outputclass='supercedesWork']">
      <p class="titlepageinfodescription">This specification replaces or supercedes:</p><xsl:value-of select="$newline"/>
      <xsl:apply-templates select="*[@outputclass='supercedesWork']"/>
    </xsl:if>
    <xsl:if test="*[@outputclass='relatedToWork']">
      <p class="titlepageinfodescription">This specification is related to:</p><xsl:value-of select="$newline"/>
      <xsl:apply-templates select="*[@outputclass='relatedToWork']"/>
    </xsl:if>
  </xsl:template>

  <xsl:template match="*[@outputclass='supercedesWork' or @outputclass='relatedToWork']">
    <p class="relatedwork">
      <xsl:apply-templates/>
      <xsl:text> (</xsl:text>
      <a href="{@href}"><xsl:value-of select="@href"/></a>
      <xsl:text>)</xsl:text>
    </p><xsl:value-of select="$newline"/>
  </xsl:template>

  <xsl:template match="*[@outputclass='declaredNamespace']">
    <p class="titlepageinfo">Declared XML Namespace:</p><xsl:value-of select="$newline"/>
    <xsl:choose>
      <xsl:when test="normalize-space(.)!=''">
        <p class="titlepageinfodescription"><xsl:apply-templates/></p><xsl:value-of select="$newline"/>
      </xsl:when>
      <xsl:otherwise>
        <p class="titlepageinfodescription">None</p><xsl:value-of select="$newline"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template match="/*/*[contains(@class,' bookmap/bookmeta ')]/*[contains(@class,' map/shortdesc ')]">
    <p class="titlepageinfo">Abstract:</p><xsl:value-of select="$newline"/>
    <p class="abstract"><xsl:apply-templates/></p><xsl:value-of select="$newline"/>
  </xsl:template>

  <xsl:template match="/" mode="Status">
    <p class="titlepageinfo">Status:</p><xsl:value-of select="$newline"/>
    <p class="abstract">This document was last revised or approved by the OASIS Darwin Information Typing Architecture (DITA) TC on the above date. The level of approval is also listed above. Check the "Latest Version" or "Latest Approved Version" location noted above for possible later revisions of this document.</p><xsl:value-of select="$newline"/>
    <p class="abstract">Technical Committee members should send comments on this specification to the Technical Committee’s email list. Others should send comments to the Technical Committee by using the “Send A Comment” button on the Technical Committee’s web page at <a href="{$tcPage}"><xsl:value-of select="$tcPage"/></a>. </p><xsl:value-of select="$newline"/>
    <p class="abstract">For information on whether any patents have been disclosed that may be essential to implementing this specification, and any offers of patent licensing terms, please refer to the Intellectual Property Rights section of the Technical Committee web page (<a href="{$tcIpr}"><xsl:value-of select="$tcIpr"/></a>.</p><xsl:value-of select="$newline"/>
    <p class="abstract">The non-normative errata page for this specification is located at <a href="{$tcPage}"><xsl:value-of select="$tcPage"/></a>.</p><xsl:value-of select="$newline"/>
  </xsl:template>

  <xsl:template match="/" mode="Notices">
    <p class="notices">Notices</p><xsl:value-of select="$newline"/>
    <p class="normal">Copyright © OASIS® 2010. All Rights Reserved.</p><xsl:value-of select="$newline"/>
    <p class="normal"> All capitalized terms in the following text have the meanings assigned to them in the OASIS Intellectual Property Rights Policy (the "OASIS IPR Policy"). The full Policy may be found at the OASIS website.</p><xsl:value-of select="$newline"/>
    <p class="normal">This document and translations of it may be copied and furnished to others, and derivative works that comment on or otherwise explain it or assist in its implementation may be prepared, copied, published, and distributed, in whole or in part, without restriction of any kind, provided that the above copyright notice and this section are included on all such copies and derivative works. However, this document itself may not be modified in any way, including by removing the copyright notice or references to OASIS, except as needed for the purpose of developing any document or deliverable produced by an OASIS Technical Committee (in which case the rules applicable to copyrights, as set forth in the OASIS IPR Policy, must be followed) or as required to translate it into languages other than English. </p><xsl:value-of select="$newline"/>
    <p class="normal">The limited permissions granted above are perpetual and will not be revoked by OASIS or its successors or assigns. </p><xsl:value-of select="$newline"/>
    <p class="normal">This document and the information contained herein is provided on an "AS IS" basis and OASIS DISCLAIMS ALL WARRANTIES, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO ANY WARRANTY THAT THE USE OF THE INFORMATION HEREIN WILL NOT INFRINGE ANY OWNERSHIP RIGHTS OR ANY IMPLIED WARRANTIES OF MERCHANTABILITY OR FITNESS FOR A PARTICULAR PURPOSE. </p><xsl:value-of select="$newline"/>
    <p class="normal">OASIS requests that any OASIS Party or any other party that believes it has patent claims that would necessarily be infringed by implementations of this OASIS Committee Specification or OASIS Standard, to notify OASIS TC Administrator and provide an indication of its willingness to grant patent licenses to such patent claims in a manner consistent with the IPR Mode of the OASIS Technical Committee that produced this specification.</p><xsl:value-of select="$newline"/>
    <p class="normal">OASIS invites any party to contact the OASIS TC Administrator if it is aware of a claim of ownership of any patent claims that would necessarily be infringed by implementations of this specification by a patent holder that is not willing to provide a license to such patent claims in a manner consistent with the IPR Mode of the OASIS Technical Committee that produced this specification. OASIS may include such claims on its website, but disclaims any obligation to do so.</p><xsl:value-of select="$newline"/>
    <p class="normal">OASIS takes no position regarding the validity or scope of any intellectual property or other rights that might be claimed to pertain to the implementation or use of the technology described in this document or the extent to which any license under such rights might or might not be available; neither does it represent that it has made any effort to identify any such rights. Information on OASIS' procedures with respect to rights in any document or deliverable produced by an OASIS Technical Committee can be found on the OASIS website. Copies of claims of rights made available for publication and any assurances of licenses to be made available, or the result of an attempt made to obtain a general license or permission for the use of such proprietary rights by implementers or users of this OASIS Committee Specification or OASIS Standard, can be obtained from the OASIS TC Administrator. OASIS makes no representation that any information or list of intellectual property rights will at any time be complete, or that any claims in such list are, in fact, Essential Claims.</p><xsl:value-of select="$newline"/>
    <p class="normal"><xsl:apply-templates select="/*/*[contains(@class,' bookmap/bookmeta ')]/*[@outputclass='specTrademarks']"/></p><xsl:value-of select="$newline"/>
  </xsl:template>

  <xsl:template match="*[contains(@class,' topic/xref ')]">
    <a href="{@href}">
      <xsl:choose>
        <xsl:when test="normalize-space(.)!=''"><xsl:apply-templates/></xsl:when>
        <xsl:otherwise><xsl:value-of select="@href"/></xsl:otherwise>
      </xsl:choose>
    </a>
  </xsl:template>

  <xsl:template match="*" mode="getTitle">
    <xsl:choose>
      <xsl:when test="*[contains(@class,' map/topicmeta ')]/*[contains(@class,' topic/navtitle ')]">
        <xsl:apply-templates select="*[contains(@class,' map/topicmeta ')]/*[contains(@class,' topic/navtitle ')]"/>
      </xsl:when>
      <xsl:when test="@navtitle"><xsl:value-of select="@navtitle"/></xsl:when>
    </xsl:choose>
  </xsl:template>
  <xsl:template match="*[contains(@class,' bookmap/chapter ')]" mode="getNum">
    <xsl:choose>
      <xsl:when test="contains(*[contains(@class,' map/topicmeta ')]
                                              /*[contains(@class,' topic/data ')][@name='topicid']
                                              /*[contains(@class,' topic/data ')][@name='number']
                                              /@value, '.0')">
        <xsl:value-of select="substring-before(*[contains(@class,' map/topicmeta ')]
                                                  /*[contains(@class,' topic/data ')][@name='topicid']
                                                  /*[contains(@class,' topic/data ')][@name='number']
                                                  /@value,'.0')"/>
      </xsl:when>
      <xsl:otherwise>
        <xsl:value-of select="*[contains(@class,' map/topicmeta ')]
                                 /*[contains(@class,' topic/data ')][@name='topicid']
                                 /*[contains(@class,' topic/data ')][@name='number']
                                 /@value"/>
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
    <xsl:value-of select="*[contains(@class,' map/topicmeta ')]
                                              /*[contains(@class,' topic/data ')][@name='topicid']
                                              /*[contains(@class,' topic/data ')][@name='number']
                                              /@value"/>
  </xsl:template>
  <xsl:template match="*" mode="getId">
    <xsl:value-of select="substring-after(*[contains(@class,' map/topicmeta ')]
                                              /*[contains(@class,' topic/data ')][@name='topicid']
                                              /@value,'#')"/>
  </xsl:template>

  <xsl:template match="*" mode="toc">
    <xsl:param name="indent" select="''"/>
    <xsl:variable name="thistitle">
      <xsl:apply-templates select="." mode="getTitle"/>
    </xsl:variable>
    <xsl:choose>
      <xsl:when test="normalize-space($thistitle)!=''">
        <xsl:variable name="topicNum"><xsl:apply-templates select="." mode="getNum"/></xsl:variable>
        <xsl:variable name="topicId"><xsl:apply-templates select="." mode="getId"/></xsl:variable>
        <xsl:variable name="basename" select="substring-before(@href,$DITAEXT)"/>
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
                <xsl:when test="contains(@href,'#')"><xsl:value-of select="substring-after(@href,'#')"/></xsl:when>
                <xsl:otherwise><xsl:value-of select="$topicId"/></xsl:otherwise>
              </xsl:choose>
            </xsl:attribute>
            <xsl:value-of select="$thistitle"/>
          </a>
        </p><xsl:value-of select="$newline"/>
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
      <xsl:otherwise><xsl:value-of select="."/></xsl:otherwise>
    </xsl:choose>
  </xsl:template>

</xsl:stylesheet>
