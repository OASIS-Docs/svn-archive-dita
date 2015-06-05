<?xml version="1.0"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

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
      <xsl:attribute name="class">topictitle<xsl:value-of select="$headinglevel"/></xsl:attribute>
      <xsl:call-template name="commonattributes">
        <xsl:with-param name="default-output-class">topictitle<xsl:value-of select="$headinglevel"/></xsl:with-param>
      </xsl:call-template>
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
    <xsl:value-of select="$section-number"/><xsl:text> </xsl:text>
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

<xsl:template name="ol-child-links">
  <xsl:if
      test="descendant::*[contains(@class, ' topic/link ')][@role = 'child' or @role = 'descendant'][not(ancestor::*[contains(@class, ' topic/linklist ')])]">
  <xsl:value-of select="$newline"/><xsl:variable name="theseLinks">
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
      <xsl:if test="$theseLinks!=''">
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
      <xsl:text>&lt;</xsl:text>
      <xsl:apply-templates/>
      <xsl:text>&gt;</xsl:text>
    </code>
  </xsl:template>
  
  <xsl:template match="*[contains(@class, ' xml-d/xmlatt ')]" priority="10">
    <code class="xmlatt">
      <xsl:text>@</xsl:text>
      <xsl:apply-templates/>
    </code>
  </xsl:template>
  
  <xsl:template match="*[contains(@class, ' xml-d/textentity ')]" priority="10">
    <code class="textentity">
      <xsl:text>&amp;</xsl:text>
      <xsl:apply-templates/>
      <xsl:text>;</xsl:text>
    </code>
  </xsl:template>
  
  <xsl:template match="*[contains(@class, ' xml-d/parameterentity ')]" priority="10">
    <code class="parameterentity">
      <xsl:text>%</xsl:text>
      <xsl:apply-templates/>
      <xsl:text>;</xsl:text>
    </code>
  </xsl:template>
  
  <xsl:template match="*[contains(@class, ' xml-d/numcharref ')]" priority="10">
    <code class="numcharref">
      <xsl:text>&amp;#</xsl:text>
      <xsl:apply-templates/>
      <xsl:text>;</xsl:text>
    </code>
  </xsl:template>
  
  <xsl:template match="*[contains(@class, ' xml-d/xmlpi ')]" priority="10">
    <code class="xmlpi">
      <xsl:text>&lt;?</xsl:text>
      <xsl:apply-templates/>
      <xsl:text> ?&gt;</xsl:text>
    </code>
  </xsl:template>
  
  <xsl:template match="*[contains(@class, ' markup-d/markupname ')]" priority="9">
    <code class="xsdsimpletype">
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

</xsl:stylesheet>
