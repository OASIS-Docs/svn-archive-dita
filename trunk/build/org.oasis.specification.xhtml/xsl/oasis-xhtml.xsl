<?xml version="1.0"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:dita-ot="http://dita-ot.sourceforge.net/ns/201007/dita-ot" exclude-result-prefixes="dita-ot"
  version="1.0">

  <xsl:param name="INPUTMAP"/>
  <xsl:param name="PATH2PROJ">
    <xsl:call-template name="get-path2project">
      <xsl:with-param name="s">
        <xsl:value-of select="processing-instruction('path2project')"/>
      </xsl:with-param>
    </xsl:call-template>
  </xsl:param>
  <xsl:variable name="topic-id-anchor" select="/*/@id | /dita/*[1]/@id"/>

  <xsl:template match="*[contains(@class, ' topic/topic ')]/*[contains(@class, ' topic/title ')]">
    <xsl:param name="headinglevel">
      <xsl:choose>
        <xsl:when test="count(ancestor::*[contains(@class, ' topic/topic ')]) > 6">6</xsl:when>
        <xsl:otherwise>
          <xsl:value-of select="count(ancestor::*[contains(@class, ' topic/topic ')])"/>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:param>
    <xsl:element name="h{$headinglevel}">
      <xsl:call-template name="commonattributes">
        <xsl:with-param name="default-output-class">topictitle<xsl:value-of select="$headinglevel"
          /></xsl:with-param>
      </xsl:call-template>
      <xsl:attribute name="class">
        <xsl:value-of select="concat('topictitle', $headinglevel)"/>
        <!--Tagsmiths: Put in a class to indicate that the title is part of a revised topic. 24aug16 -->
        <xsl:if test="ancestor::*[child::ditaval-startprop]">
          <xsl:text> red</xsl:text>
        </xsl:if>
      </xsl:attribute>
      <xsl:if
        test="
          generate-id(.) = generate-id(/*[contains(@class, ' topic/topic ')]/*[contains(@class, ' topic/title ')]) or
          generate-id(.) = generate-id(/dita/*[contains(@class, ' topic/topic ')][1]/*[contains(@class, ' topic/title ')])">
        <xsl:apply-templates select="." mode="get-section-number"/>
      </xsl:if>
      <xsl:apply-templates/>
    </xsl:element>
    <xsl:value-of select="$newline"/>
  </xsl:template>

  <xsl:template match="*" mode="get-section-number">
    <xsl:variable name="topic-id-with-xtrf">
      <xsl:value-of select="/*[1]/@xtrf"/>
      <xsl:text>#</xsl:text>
      <xsl:value-of select="/*/@id | /dita/*[1]/@id"/>
    </xsl:variable>
    <xsl:variable name="section-number"
      select="
        document(concat($PATH2PROJ, $INPUTMAP), /)
        //*[contains(@class, ' topic/data ')][@name = 'topicid'][@value = $topic-id-with-xtrf]
        /*[contains(@class, ' topic/data ')][@name = 'number']/@value"/>

    <!--<xsl:message>Map: <xsl:value-of select="$PATH2PROJ"/><xsl:value-of select="$INPUTMAP"/>
This topic's ID: <xsl:value-of select="$topic-id-with-xtrf"/>
found? <xsl:if test="document(concat($PATH2PROJ,$INPUTMAP),/)//*[contains(@class,' topic/data ')][@name='topicid'][@value=$topic-id-with-xtrf]">FOUND IN THE MAP!</xsl:if>
Section#: <xsl:value-of select="document(concat($PATH2PROJ,$INPUTMAP),/)
                            //*[contains(@class,' topic/data ')][@name='topicid'][@value=$topic-id-with-xtrf]
                             /*[contains(@class,' topic/data ')][@name='number']/@value"/>
By which I mean: <xsl:value-of select="$section-number"/></xsl:message>-->
    <xsl:if test="$section-number != ''">
      <xsl:value-of select="$section-number"/>
      <xsl:text> </xsl:text>
    </xsl:if>
  </xsl:template>

  <xsl:template match="*" mode="add-section-number-to-link">
    <xsl:if
      test="
        @xtrf = /*/@xtrf and
        not(processing-instruction()[name() = 'ditaot'][. = 'usertext']) and
        not(@scope = 'external' or @scope = 'peer') and
        (not(@format) or @format = 'dita' or @format = 'DITA') and
        contains(@href, $DITAEXT)">
      <!-- If the link was hard coded in this topic (not added by a map), 
         and the linktext itself was NOT hardcoded, 
         need to get the section # from the target -->
      <xsl:variable name="filename">
        <xsl:value-of select="substring-before(@href, $DITAEXT)"/>
        <xsl:value-of select="$DITAEXT"/>
      </xsl:variable>
      <xsl:apply-templates select="document($filename, /)" mode="get-section-number"/>
    </xsl:if>
  </xsl:template>

  <!-- Add section numbers to hard-coded links (unless linktext was author specified) -->
  <xsl:template match="*[contains(@class, ' topic/linktext ')]" name="topic.linktext">
    <xsl:apply-templates select="parent::*" mode="add-section-number-to-link"/>
    <xsl:apply-templates select="* | text()"/>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/dt ')]">
    <xsl:variable name="dtcount">
      <xsl:number count="*[contains(@class, ' topic/dt ')]"/>
    </xsl:variable>
    <xsl:variable name="dt-class">
      <xsl:choose>
        <!-- Is the dt enclosed with [ ... ]? The substring stuff is used to see whether
           the string ends with ']' (ends-with is not available in XPath 1.0). -->
        <xsl:when
          test="starts-with(normalize-space(.), '[') and substring(normalize-space(.), (string-length(normalize-space(.)) - 1) + 1) = ']'">
          <xsl:text>dlterm oasis-style-reference</xsl:text>
        </xsl:when>
        <xsl:otherwise>
          <xsl:text>dlterm</xsl:text>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:variable>
    <dt class="{$dt-class}">
      <!-- Get xml:lang and ditaval styling from DLENTRY, then override with local -->
      <xsl:apply-templates select="../@xml:lang"/>
      <xsl:apply-templates
        select="../*[contains(@class, ' ditaot-d/ditaval-startprop ')]/@outputclass"
        mode="add-ditaval-style"/>
      <xsl:call-template name="commonattributes">
        <xsl:with-param name="default-output-class" select="$dt-class"/>
      </xsl:call-template>
      <xsl:call-template name="setidaname"/>
      <!-- handle ID on a DLENTRY -->
      <xsl:if test="$dtcount = 1 and parent::*/@id">
        <xsl:call-template name="parent-id"/>
      </xsl:if>
      <!-- Use flags from parent dlentry, if present -->
      <xsl:apply-templates select="../*[contains(@class, ' ditaot-d/ditaval-startprop ')]"
        mode="out-of-line"/>
      <xsl:apply-templates/>
      <xsl:apply-templates select="../*[contains(@class, ' ditaot-d/ditaval-endprop ')]"
        mode="out-of-line"/>
      <xsl:apply-templates select="." mode="pull-in-title">
        <xsl:with-param name="type" select="' dt '"/>
        <xsl:with-param name="displaytext">
          <xsl:apply-templates select="." mode="dita-ot:text-only"/>
        </xsl:with-param>
      </xsl:apply-templates>
    </dt>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/p ')]" name="topic.p">
    <!-- To ensure XHTML validity, need to determine whether the DITA kids are block elements.
      If so, use div_class="p" instead of p -->
    <xsl:choose>
      <xsl:when
        test="
          descendant::*[contains(@class, ' topic/pre ')] or
          descendant::*[contains(@class, ' topic/ul ')] or
          descendant::*[contains(@class, ' topic/sl ')] or
          descendant::*[contains(@class, ' topic/ol ')] or
          descendant::*[contains(@class, ' topic/lq ')] or
          descendant::*[contains(@class, ' topic/dl ')] or
          descendant::*[contains(@class, ' topic/note ')] or
          descendant::*[contains(@class, ' topic/lines ')] or
          descendant::*[contains(@class, ' topic/fig ')] or
          descendant::*[contains(@class, ' topic/table ')] or
          descendant::*[contains(@class, ' topic/simpletable ')]">
        <div class="p">
          <xsl:call-template name="commonattributes"/>
          <xsl:call-template name="setid"/>
          <xsl:apply-templates/>
        </div>
      </xsl:when>
      <xsl:when test="parent::*[contains(@class, ' topic/dd ')] and count(preceding-sibling::*) = 0">
        <xsl:apply-templates/>
      </xsl:when>
      <xsl:otherwise>
        <p>
          <xsl:call-template name="commonattributes"/>
          <xsl:call-template name="setid"/>
          <xsl:apply-templates/>
        </p>
      </xsl:otherwise>
    </xsl:choose>
    <xsl:value-of select="$newline"/>
  </xsl:template>

  <xsl:template name="ol-child-links">
    <xsl:if
      test="descendant::*[contains(@class, ' topic/link ')][@role = 'child' or @role = 'descendant'][not(ancestor::*[contains(@class, ' topic/linklist ')])]">
      <xsl:value-of select="$newline"/>
      <xsl:variable name="theseLinks">
        <!--once you've tested that at least one child/descendant exists, apply templates to only the unique ones-->
        <xsl:apply-templates
          select="
            descendant::*
            [generate-id(.) = generate-id(key('link', concat(ancestor::*[contains(@class, ' topic/related-links ')]/parent::*[contains(@class, ' topic/topic ')]/@id, ' ', @href, @type, @role, @platform, @audience, @importance, @outputclass, @keyref, @scope, @format, @otherrole, @product, @otherprops, @rev, @class, child::*))[1])]
            [contains(@class, ' topic/link ')]
            [@role = 'child' or @role = 'descendant']
            [parent::*/@collection-type = 'sequence']
            [not(ancestor-or-self::*[contains(@class, ' topic/linklist ')])]"
        />
      </xsl:variable>
      <xsl:if test="$theseLinks != ''">
        <ul class="linkpreviews">
          <xsl:value-of select="$newline"/>
          <!--once you've tested that at least one child/descendant exists, apply templates to only the unique ones-->
          <xsl:copy-of select="$theseLinks"/>
        </ul>
      </xsl:if>
      <xsl:value-of select="$newline"/>
    </xsl:if>
  </xsl:template>

  <xsl:template match="*" mode="peek">
    <xsl:text>&#x0a;</xsl:text>
    <xsl:text>class=</xsl:text>
    <xsl:value-of select="@class"/>
    <xsl:text> </xsl:text>
    <xsl:text>href=</xsl:text>
    <xsl:value-of select="@href"/>
    <xsl:text> </xsl:text>
    <xsl:text>role=</xsl:text>
    <xsl:value-of select="@role"/>
    <xsl:text> </xsl:text>
    <xsl:text>parent collection-type=</xsl:text>
    <xsl:value-of select="parent::*/@collection-type"/>
    <xsl:text>&#x0a;</xsl:text>
    <xsl:apply-templates mode="peek"/>
  </xsl:template>

  <xsl:template name="processFTR">
    <xsl:if test="string-length($FTRFILE) > 0">
      <xsl:apply-templates select="document($FTRFILE, /)" mode="fix-ftr"/>
    </xsl:if>
    <xsl:text>
</xsl:text>
  </xsl:template>

  <xsl:template match="* | text() | @*" mode="fix-ftr">
    <xsl:copy>
      <xsl:apply-templates select="@* | text() | *" mode="fix-ftr"/>
    </xsl:copy>
  </xsl:template>

  <xsl:template match="a/@href[normalize-space(../text()) = 'main page']" mode="fix-ftr">
    <xsl:attribute name="href">
      <xsl:choose>
        <xsl:when test="contains(., '://')">
          <xsl:value-of select="."/>
        </xsl:when>
        <xsl:otherwise>
          <xsl:value-of select="$PATH2PROJ"/>
          <xsl:value-of select="."/>
        </xsl:otherwise>
      </xsl:choose>
      <xsl:text>#</xsl:text>
      <xsl:value-of select="$topic-id-anchor"/>
    </xsl:attribute>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' xml-d/xmlelement ')]" priority="20">
    <code class="xmlelement">
      <!-- Tagsmiths: Call commonattributes to enable revision styling. 24aug16 -->
      <xsl:call-template name="commonattributes"/>
      <xsl:apply-templates/>
    </code>
  </xsl:template>

  <!-- Tagsmiths: Add a text node template to place < and > inside of revision flagging start/end. 24aug16 -->
  <xsl:template match="*[contains(@class, ' xml-d/xmlelement ')]/text()" priority="10">
    <xsl:text>&lt;</xsl:text>
    <xsl:value-of select="."/>
    <xsl:text>&gt;</xsl:text>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' xml-d/xmlatt ')]" priority="10">
    <code class="xmlatt">
      <!-- Tagsmiths: Call commonattributes to enable revision styling. 24aug16 -->
      <xsl:call-template name="commonattributes"/>
      <xsl:apply-templates/>
    </code>
  </xsl:template>

  <!-- Tagsmiths: Add a text node template to place @ inside of revision flagging start. 24aug16 -->
  <xsl:template match="*[contains(@class, ' xml-d/xmlatt ')]/text()" priority="10">
    <xsl:text>@</xsl:text>
    <xsl:value-of select="."/>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' xml-d/textentity ')]" priority="10">
    <code class="textentity">
      <!-- Tagsmiths: Call commonattributes to enable revision styling. 24aug16 -->
      <xsl:call-template name="commonattributes"/>
      <xsl:apply-templates/>
    </code>
  </xsl:template>

  <!-- Tagsmiths: Add a text node template to place * and ; inside of revision flagging start/end. 24aug16 -->
  <xsl:template match="*[contains(@class, ' xml-d/textentity ')]/text()" priority="10">
    <xsl:text>&amp;</xsl:text>
    <xsl:value-of select="."/>
    <xsl:text>;</xsl:text>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' xml-d/parameterentity ')]" priority="10">
    <code class="parameterentity">
      <!-- Tagsmiths: Call commonattributes to enable revision styling. 24aug16 -->
      <xsl:call-template name="commonattributes"/>
      <xsl:apply-templates/>
    </code>
  </xsl:template>

  <!-- Tagsmiths: Add a text node template to place % and ; inside of revision flagging start/end. 24aug16 -->
  <xsl:template match="*[contains(@class, ' xml-d/parameterentity ')]/text()" priority="10">
    <xsl:text>%</xsl:text>
    <xsl:value-of select="."/>
    <xsl:text>;</xsl:text>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' xml-d/numcharref ')]" priority="10">
    <code class="numcharref">
      <!-- Tagsmiths: Call commonattributes to enable revision styling. 24aug16 -->
      <xsl:call-template name="commonattributes"/>
      <xsl:apply-templates/>
    </code>
  </xsl:template>

  <!-- Tagsmiths: Add a text node template to place &# and ; inside of revision flagging start/end. 24aug16 -->
  <xsl:template match="*[contains(@class, ' xml-d/numcharref ')]/text()" priority="10">
    <xsl:text>&amp;#</xsl:text>
    <xsl:value-of select="."/>
    <xsl:text>;</xsl:text>
  </xsl:template>


  <xsl:template match="*[contains(@class, ' xml-d/xmlpi ')]" priority="10">
    <code class="xmlpi">
      <!-- Tagsmiths: Call commonattributes to enable revision styling. 24aug16 -->
      <xsl:call-template name="commonattributes"/>
      <xsl:apply-templates/>
    </code>
  </xsl:template>

  <!-- Tagsmiths: Add a text node template to place <? and ?> inside of revision flagging start/end. 24aug16 -->
  <xsl:template match="*[contains(@class, ' xml-d/xmlpi ')]/text()" priority="10">
    <xsl:text>&lt;?</xsl:text>
    <xsl:value-of select="."/>
    <xsl:text> ?&gt;</xsl:text>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' markup-d/markupname ')]" priority="9">
    <code class="xsdsimpletype">
      <!-- Tagsmiths: Call commonattributes to enable revision styling. 24aug16 -->
      <xsl:call-template name="commonattributes"/>
      <xsl:apply-templates/>
    </code>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' topic/keyword ')]" name="topic.keyword">
    <xsl:choose>
      <xsl:when test="@keyref">
        <xsl:apply-templates select="." mode="turning-to-link">
          <xsl:with-param name="keys" select="@keyref"/>
          <xsl:with-param name="type" select="'keyword'"/>
        </xsl:apply-templates>
      </xsl:when>
      <xsl:when test="ancestor::*[contains(@class, ' topic/title ')]">
        <xsl:apply-templates/>
      </xsl:when>
      <xsl:otherwise>
        <span class="keyword">
          <xsl:call-template name="commonattributes"/>
          <xsl:call-template name="setidaname"/>
          <xsl:apply-templates/>
        </span>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template name="place-fig-lbl">
    <xsl:param name="stringName"/>
    <!-- Number of fig/title's including this one -->
    <xsl:variable name="fig-count-actual"
      select="count(preceding::*[contains(@class, ' topic/fig ')]/*[contains(@class, ' topic/title ')]) + 1"/>
    <xsl:variable name="ancestorlang">
      <xsl:call-template name="getLowerCaseLang"/>
    </xsl:variable>
    <div class="figcapblock">
      <xsl:choose>
        <!-- title -or- title & desc -->
        <xsl:when test="*[contains(@class, ' topic/title ')]">
          <span class="figcap">
            <xsl:choose>
              <!-- Hungarian: "1. Figure " -->
              <xsl:when
                test="((string-length($ancestorlang) = 5 and contains($ancestorlang, 'hu-hu')) or (string-length($ancestorlang) = 2 and contains($ancestorlang, 'hu')))">
                <xsl:value-of select="$fig-count-actual"/>
                <xsl:text>. </xsl:text>
                <xsl:call-template name="getString">
                  <xsl:with-param name="stringName" select="'Figure'"/>
                </xsl:call-template>
                <xsl:text> </xsl:text>
              </xsl:when>
              <xsl:otherwise>
                <xsl:call-template name="getString">
                  <xsl:with-param name="stringName" select="'Figure'"/>
                </xsl:call-template>
                <xsl:text> </xsl:text>
                <xsl:value-of select="$fig-count-actual"/>
                <xsl:text>. </xsl:text>
              </xsl:otherwise>
            </xsl:choose>
            <xsl:apply-templates select="*[contains(@class, ' topic/title ')]" mode="figtitle"/>
          </span>
          <xsl:if test="*[contains(@class, ' topic/desc ')]">
            <xsl:text>. </xsl:text>
            <span class="figdesc">
              <xsl:for-each select="*[contains(@class, ' topic/desc ')]">
                <xsl:call-template name="commonattributes"/>
              </xsl:for-each>
              <xsl:apply-templates select="*[contains(@class, ' topic/desc ')]" mode="figdesc"/>
            </span>
          </xsl:if>
        </xsl:when>
        <!-- desc -->
        <xsl:when test="*[contains(@class, ' topic/desc ')]">
          <span class="figdesc">
            <xsl:for-each select="*[contains(@class, ' topic/desc ')]">
              <xsl:call-template name="commonattributes"/>
            </xsl:for-each>
            <xsl:apply-templates select="*[contains(@class, ' topic/desc ')]" mode="figdesc"/>
          </span>
        </xsl:when>
      </xsl:choose>
    </div>
  </xsl:template>

  <!-- Tagsmiths: Insert Google Analytics tracking script. 09aug16 -->
  <xsl:template match="/|node()|@*" mode="gen-user-head">
    <script type="text/javascript">
      (function(i,s,o,g,r,a,m){i['GoogleAnalyticsObject']=r;i[r]=i[r]||function(){
      (i[r].q=i[r].q||[]).push(arguments)},i[r].l=1*new Date();a=s.createElement(o),
      m=s.getElementsByTagName(o)[0];a.async=1;a.src=g;m.parentNode.insertBefore(a,m)
      })(window,document,'script','https://www.google-analytics.com/analytics.js','ga');      
      ga('create', 'UA-82127846-1', 'auto');
      ga('send', 'pageview');      
    </script>
  </xsl:template>

  <xsl:template
    match="
      *[contains(@class, ' topic/section ')]/*[contains(@class, ' topic/title ')] |
      *[contains(@class, ' topic/example ')]/*[contains(@class, ' topic/title ')]"
    name="topic.section_title">
    <xsl:param name="headLevel">
      <xsl:variable name="headCount">
        <xsl:value-of select="count(ancestor::*[contains(@class, ' topic/topic ')]) + 1"/>
      </xsl:variable>
      <xsl:choose>
        <xsl:when test="$headCount > 6">h6</xsl:when>
        <xsl:otherwise>h<xsl:value-of select="$headCount"/></xsl:otherwise>
      </xsl:choose>
    </xsl:param>
    <xsl:element name="{$headLevel}">
      <xsl:call-template name="commonattributes"/>
      <xsl:attribute name="class">
        <xsl:text>sectiontitle</xsl:text>
        <!--Tagsmiths: Put in a class to indicate that the title is part of a revised topic. 24aug16 -->
        <xsl:if test="ancestor::*[child::ditaval-startprop]">
          <xsl:text> red</xsl:text>
        </xsl:if>
      </xsl:attribute>
      <xsl:apply-templates/>
    </xsl:element>
  </xsl:template>


</xsl:stylesheet>
