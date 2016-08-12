<?xml version="1.0"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:fo="http://www.w3.org/1999/XSL/Format" version="1.0">
    <xsl:variable name="default-font-size">10pt</xsl:variable>

<!-- s.park: see http://color.shawnolson.net/ for help with deciphering colors -->
    
    <!-- Eberlein: Is this necessary? -->
    <xsl:variable name="default-inline-monospace-size">10.5pt</xsl:variable>

  <!-- s.park: see http://color.shawnolson.net/ for help with deciphering colors -->

  <!-- Eberlein: Is this necessary? -->
  <xsl:variable name="page-margin-top">26mm</xsl:variable>

  <!-- s.park: see http://color.shawnolson.net/ for help with deciphering colors -->

  <!-- Eberlein: Is this necessary? -->
  <xsl:variable name="tableHeaderCellHighlightBGColor">#E8E8E8</xsl:variable>

  <!-- Eberlein: Is this necessary? -->
  <xsl:variable name="toc.text-indent">14pt</xsl:variable>
    
    <xsl:attribute-set name="horizontal-rule">
    <xsl:attribute name="border-top-color">#888888</xsl:attribute>
    <xsl:attribute name="border-top-style">solid</xsl:attribute>
    <xsl:attribute name="border-top-width">1px</xsl:attribute>
  </xsl:attribute-set>

  <!-- The following attribute sets define they presentation of content on the cover. 
    The attribute set name corresponds to the outputclass value in the oasis cover topic. 
    The OASIS cover topic is any topic referenced from the map with @otherprops="frontmatter". -->
  <xsl:attribute-set name="oasis-head">
    <!-- Tagsmiths: Changed color 15apr15-->
    <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
    <xsl:attribute name="font-family">Arial</xsl:attribute>
    <xsl:attribute name="font-weight">bold</xsl:attribute>
    <xsl:attribute name="keep-with-next">always</xsl:attribute>
  </xsl:attribute-set>
  <xsl:attribute-set name="main-document-title" use-attribute-sets="horizontal-rule">
    <xsl:attribute name="text-align">left</xsl:attribute>
    <xsl:attribute name="font-size">24pt</xsl:attribute>
    <xsl:attribute name="padding-before">4pt</xsl:attribute>
    <xsl:attribute name="margin-bottom">10pt</xsl:attribute>
  </xsl:attribute-set>


  <xsl:attribute-set name="note" use-attribute-sets="common.block">
    <xsl:attribute name="margin-left">
      <xsl:call-template name="getNoteMargin"/>
    </xsl:attribute>
    <xsl:attribute name="margin-right">
      <xsl:call-template name="getNoteMargin"/>
    </xsl:attribute>
  </xsl:attribute-set>
  <xsl:template name="getNoteMargin">
    <xsl:choose>
      <xsl:when
        test="ancestor::*[contains(@class, ' topic/table ') or contains(@class, ' topic/simpletable ')]"
        >4pt</xsl:when>
      <xsl:otherwise>8pt</xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:attribute-set name="oasis-h2">
    <xsl:attribute name="font-size">18pt</xsl:attribute>
    <!-- Tagsmiths: Added bold -29oct13 -->
    <xsl:attribute name="font-weight">bold</xsl:attribute>
    <!-- Tagsmiths: Changed color 15apr15-->
    <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
    <xsl:attribute name="margin-bottom">11pt</xsl:attribute>
  </xsl:attribute-set>
  <xsl:attribute-set name="oasis-h3">
    <xsl:attribute name="font-size">12pt</xsl:attribute>
    <xsl:attribute name="font-weight">bold</xsl:attribute>
    <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
  </xsl:attribute-set>
  <xsl:attribute-set name="cover_category_label">
    <xsl:attribute name="text-align">left</xsl:attribute>
    <xsl:attribute name="font-size">10pt</xsl:attribute>
  </xsl:attribute-set>
  <xsl:attribute-set name="cover_category_label_spacing">
    <xsl:attribute name="margin-top">8pt</xsl:attribute>
  </xsl:attribute-set>
  <!--<xsl:attribute-set name="cover_category_body">
    <xsl:attribute name="font-family">Arial</xsl:attribute>
    <xsl:attribute name="text-align">left</xsl:attribute>
    <xsl:attribute name="margin-left">0in</xsl:attribute>
    <xsl:attribute name="font-style">normal</xsl:attribute>
  </xsl:attribute-set>-->
  <!--<xsl:attribute-set name="cover_category_body_indent">
    <xsl:attribute name="font-family">Arial</xsl:attribute>
    <xsl:attribute name="text-align">left</xsl:attribute>
    <xsl:attribute name="margin-left">.25in</xsl:attribute>
    <xsl:attribute name="font-style">normal</xsl:attribute>
  </xsl:attribute-set>-->
  <!--<xsl:attribute-set name="cover_paras">
    <xsl:attribute name="space-after">8pt</xsl:attribute>
  </xsl:attribute-set>-->
  <!-- Tagsmiths: Added this. -30oct13 -->
  <xsl:attribute-set name="cover_sl">
    <xsl:attribute name="provisional-distance-between-starts">0mm</xsl:attribute>
    <xsl:attribute name="provisional-label-separation">0mm</xsl:attribute>
    <xsl:attribute name="keep-with-previous.within-page">always</xsl:attribute>
  </xsl:attribute-set>
  <!-- Tagsmiths: Added this. -30oct13 -->
  <xsl:attribute-set name="cover_p">
    <xsl:attribute name="text-indent">0em</xsl:attribute>
    <xsl:attribute name="space-after">0.6em</xsl:attribute>
  </xsl:attribute-set>
  <!-- Tagsmiths: Added this. -30oct13 -->
  <xsl:attribute-set name="cover_xref">
    <xsl:attribute name="color">blue</xsl:attribute>
    <xsl:attribute name="text-decoration">underline</xsl:attribute>
  </xsl:attribute-set>
  <xsl:attribute-set name="frontmatter-indent">
    <xsl:attribute name="margin-left">0.5in</xsl:attribute>
  </xsl:attribute-set>

  <xsl:attribute-set name="body">
        <xsl:attribute name="font-size">
            <xsl:value-of select="$default-font-size"/>
        </xsl:attribute>
        <xsl:attribute name="line-height">13pt</xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="body__toplevel">
        <xsl:attribute name="font-size">
            <xsl:value-of select="$default-font-size"/>
        </xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="body__secondLevel">
        <xsl:attribute name="font-size">
            <xsl:value-of select="$default-font-size"/>
        </xsl:attribute>        
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
    </xsl:attribute-set>
    
    <!-- 29 May 2011: Eberlein, attempting to get <codeblock to render properly. Not yet successful. -->
    <xsl:attribute-set name="codeblock">
        <xsl:attribute name="font-style">normal</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="inline_monospace">
        <xsl:attribute name="font-style">normal</xsl:attribute>
    <xsl:attribute name="font-family">
      <xsl:choose>
        <xsl:when test="ancestor-or-self::*[contains(@class, ' topic/title ') or contains(@class, ' topic/dt ')]"
          >inherit</xsl:when>
        <xsl:otherwise>monospace</xsl:otherwise>
      </xsl:choose>
    </xsl:attribute>
    <xsl:attribute name="font-size">
      <xsl:choose>
        <xsl:when test="ancestor::*[contains(@class, ' topic/title ')]">inherit</xsl:when>
        <xsl:when
          test="ancestor::*[contains(@class, ' topic/table ') or contains(@class, ' topic/simpletable ')]">
          <xsl:text>9.5pt</xsl:text>
        </xsl:when>
        <xsl:otherwise>
          <xsl:value-of select="$default-inline-monospace-size"/>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:attribute>
  </xsl:attribute-set>
    
    <xsl:attribute-set name="codeph" use-attribute-sets="inline_monospace">
  </xsl:attribute-set>
  
  <xsl:attribute-set name="tt" use-attribute-sets="inline_monospace">
  </xsl:attribute-set>
  
  <xsl:attribute-set name="oper" use-attribute-sets="inline_monospace">
  </xsl:attribute-set>
  
  <xsl:attribute-set name="delim" use-attribute-sets="inline_monospace">
  </xsl:attribute-set>
  
  <xsl:attribute-set name="sep" use-attribute-sets="inline_monospace">
  </xsl:attribute-set>
  
  <xsl:attribute-set name="apiname" use-attribute-sets="inline_monospace">
  </xsl:attribute-set>
  
  <xsl:attribute-set name="kwd" use-attribute-sets="inline_monospace">
  </xsl:attribute-set>
  
  <xsl:attribute-set name="fragref" use-attribute-sets="inline_monospace">
  </xsl:attribute-set>
  
  <xsl:attribute-set name="msgph" use-attribute-sets="inline_monospace">
  </xsl:attribute-set>
  
  <xsl:attribute-set name="cmdname" use-attribute-sets="inline_monospace">
  </xsl:attribute-set>
  
  <xsl:attribute-set name="filepath" use-attribute-sets="inline_monospace">
  </xsl:attribute-set>
  
  <xsl:attribute-set name="userinput" use-attribute-sets="inline_monospace">
  </xsl:attribute-set>
  
  <xsl:attribute-set name="systemoutput" use-attribute-sets="inline_monospace">
  </xsl:attribute-set>

  <xsl:attribute-set name="cmd">
        <xsl:attribute name="keep-with-next">5</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="desc">
        <xsl:attribute name="border-left-width">0pt</xsl:attribute>
        <xsl:attribute name="border-right-width">0pt</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="font-style">italic</xsl:attribute>
        <xsl:attribute name="line-height">0.8</xsl:attribute>
    </xsl:attribute-set>
    
    <!-- 2 March 2014, Eberlein: Added to override horrid default style -->
    <xsl:attribute-set name="draft-comment" use-attribute-sets="common.border">
        <xsl:attribute name="background-color">#BDFCC9</xsl:attribute>
        <xsl:attribute name="color">#000000</xsl:attribute>
        <xsl:attribute name="padding-before">5pt</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="entry.codeph">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">6pt</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="example">
        <!-- 28 May 2012, Eberlein: Added border attributes to override defaults in the PDF plug-in -->
        <xsl:attribute name="border-bottom-style">none</xsl:attribute>
        <xsl:attribute name="border-left-style">none</xsl:attribute>
        <xsl:attribute name="border-right-style">none</xsl:attribute>
        <xsl:attribute name="border-top-style">none</xsl:attribute>
        <xsl:attribute name="color">black</xsl:attribute>
        <xsl:attribute name="font-family">Arial</xsl:attribute>
        <xsl:attribute name="font-size">10pt</xsl:attribute>
        <xsl:attribute name="line-height">13pt</xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="margin-right">0pt</xsl:attribute> 
        <xsl:attribute name="padding">0pt</xsl:attribute>
        <xsl:attribute name="space-before">0.6em</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="example.codeblock">
        <xsl:attribute name="font-family">Monospaced</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="line-height">80%</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="example.title" use-attribute-sets="section.title">
    <!--
    <xsl:attribute name="color">black</xsl:attribute>
    <xsl:attribute name="font-family">Sans</xsl:attribute>
    <xsl:attribute name="font-size">10pt</xsl:attribute>
    <xsl:attribute name="font-style">normal</xsl:attribute>
    <xsl:attribute name="font-weight">bold</xsl:attribute>
    <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
    <xsl:attribute name="space-after.optimum">5pt</xsl:attribute>
    -->
  </xsl:attribute-set>
    
    <xsl:attribute-set name="fig.title">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">9.5pt</xsl:attribute>
        <xsl:attribute name="font-style">normal</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute> 
        <xsl:attribute name="keep-with-previous.within-page">always</xsl:attribute>
        <xsl:attribute name="space-after.optimum">10pt</xsl:attribute>
        <xsl:attribute name="space-before.optimum">5pt</xsl:attribute>
    </xsl:attribute-set>
    
    <!-- this attribute-set will make the index label appear to disappear -->
    <xsl:attribute-set name="index.null">
        <xsl:attribute name="border-bottom">none</xsl:attribute>
        <xsl:attribute name="border-top">none</xsl:attribute>
        <xsl:attribute name="color">white</xsl:attribute>
        <xsl:attribute name="font-family">Arial</xsl:attribute>
        <xsl:attribute name="font-size">0pt</xsl:attribute>
        <xsl:attribute name="font-weight">normal</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">auto</xsl:attribute>
        <xsl:attribute name="margin-bottom">0pc</xsl:attribute>
        <xsl:attribute name="margin-top">0pc</xsl:attribute>
        <xsl:attribute name="padding-top">0pc</xsl:attribute>
    </xsl:attribute-set>
    
    <!-- s.park: added to ensure changes in core "p" defintion to not cause misalignment with "shortdesc", which should be identical -->
    <xsl:attribute-set name="p">
        <xsl:attribute name="font-size">10pt</xsl:attribute>
        <xsl:attribute name="space-after">0.6em</xsl:attribute>
        <xsl:attribute name="space-after.optimum">3pt</xsl:attribute>
        <xsl:attribute name="space-before">
      <xsl:choose>
        <xsl:when test="parent::*[contains(@class, ' topic/dd ')] and count(preceding-sibling::*) = 0">0em</xsl:when>
        <xsl:otherwise>0.6em</xsl:otherwise>
      </xsl:choose>
    </xsl:attribute>
        <xsl:attribute name="text-indent">0em</xsl:attribute>
    </xsl:attribute-set>  
    
    <xsl:attribute-set name="pagenum">
    <xsl:attribute name="font-style">italic</xsl:attribute>
    <xsl:attribute name="font-weight">normal</xsl:attribute>
  <xsl:attribute name="font-size">smaller</xsl:attribute>
  </xsl:attribute-set>

  <xsl:attribute-set name="pre" use-attribute-sets="base-font common.block">
    <xsl:attribute name="white-space-treatment">preserve</xsl:attribute>
    <xsl:attribute name="white-space-collapse">false</xsl:attribute>
    <xsl:attribute name="linefeed-treatment">preserve</xsl:attribute>
    <xsl:attribute name="wrap-option">wrap</xsl:attribute>
    <xsl:attribute name="background-color">#f0f0f0</xsl:attribute>
    <xsl:attribute name="font-family">
      <xsl:choose>
        <xsl:when test="ancestor-or-self::*[contains(@class, ' topic/title ') or contains(@class, ' topic/dt ')]"
          >inherit</xsl:when>
        <xsl:otherwise>monospace</xsl:otherwise>
      </xsl:choose>
    </xsl:attribute>
    <xsl:attribute name="font-size">
      <xsl:choose>
        <xsl:when test="ancestor-or-self::*[contains(@class, ' topic/title ') or contains(@class, ' topic/dt ')]"
          >inherit</xsl:when>
        <xsl:otherwise>
          <xsl:value-of select="$default-font-size"/>
        </xsl:otherwise>
      </xsl:choose>
    </xsl:attribute>
    <xsl:attribute name="line-height">106%</xsl:attribute>
  </xsl:attribute-set>


  <xsl:attribute-set name="section.title">
        <xsl:attribute name="color">#66116D</xsl:attribute>
    <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">11.5pt</xsl:attribute>
        <xsl:attribute name="font-style">normal</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="margin-top">10pt</xsl:attribute>
        <xsl:attribute name="space-before.optimum">18pt</xsl:attribute>
        <!-- s.park: treating section titles as non-titles; numbering and negative indent removed -->
        <!--<xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>-->
        <!--<xsl:attribute name="margin-left">-25pt</xsl:attribute>-->
    </xsl:attribute-set>
       
    <!-- modified May 2010 by seth park per issues reported on http://wiki.oasis-open.org/dita/PDFFormattingIssues. all added/removed/modified content is clearly indicated with comments-->
    <!-- s.park: added per issue #7; used "p" definitions -->
    <xsl:attribute-set name="shortdesc">
        <xsl:attribute name="font-size">10pt</xsl:attribute>
        <xsl:attribute name="space-after">0.6em</xsl:attribute>
        <xsl:attribute name="space-after.optimum">3pt</xsl:attribute>
        <xsl:attribute name="space-before">0.6em</xsl:attribute>
        <xsl:attribute name="text-indent">0em</xsl:attribute>
    </xsl:attribute-set> 

    <!-- Eberlein: Is this necessary? -->
    <xsl:attribute-set name="term">
    <xsl:attribute name="border-left-width">0pt</xsl:attribute>
    <xsl:attribute name="border-right-width">0pt</xsl:attribute>
    <xsl:attribute name="font-style">italic</xsl:attribute>
    </xsl:attribute-set>

  <!-- Eberlein: Is this necessary? -->
  <xsl:attribute-set name="topic">
        <xsl:attribute name="font-size">8pt</xsl:attribute>
    </xsl:attribute-set>
        
    <!-- h1 -->
    <xsl:attribute-set name="topic.title" use-attribute-sets="horizontal-rule">
        <!-- RDA: Changed Arial Narrow to Arial, which looks closer to the public review -->
        <xsl:attribute name="color">#66116D</xsl:attribute>
        <xsl:attribute name="font-family">Arial</xsl:attribute>
        <xsl:attribute name="font-size">18pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="border-bottom">none</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="margin-bottom">4pt</xsl:attribute>
        <xsl:attribute name="margin-top">0pc</xsl:attribute>
        <xsl:attribute name="padding-top">7pt</xsl:attribute>
    </xsl:attribute-set>  
    
    <!-- h2 -->
    <xsl:attribute-set name="topic.topic.title">
        <!-- 28 May 2012, Eberlein: Added @name="border-bottom-style" to overide defaults in PDF plug-in -->
        <xsl:attribute name="border-bottom-style">none</xsl:attribute>
        <xsl:attribute name="color">#66116D</xsl:attribute>
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">14pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="margin-bottom">4pt</xsl:attribute>
        <xsl:attribute name="margin-top">8pt</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
        <xsl:attribute name="space-before.optimum">15pt</xsl:attribute>
        <xsl:attribute name="space-before.conditionality">discard</xsl:attribute>
    </xsl:attribute-set>
    
    <!-- h3 -->
    <xsl:attribute-set name="topic.topic.topic.title">
        <xsl:attribute name="color">#66116D</xsl:attribute>
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">13pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="margin-bottom">2pt</xsl:attribute>
        <xsl:attribute name="margin-top">6pt</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
        <xsl:attribute name="space-before.conditionality">discard</xsl:attribute>
    </xsl:attribute-set>
           
    <!-- h4 -->
    <xsl:attribute-set name="topic.topic.topic.topic.title">
        <xsl:attribute name="color">#66116D</xsl:attribute>
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">12pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="margin-bottom">2pt</xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="margin-top">6pt</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
        <xsl:attribute name="space-before.conditionality">discard</xsl:attribute>
    </xsl:attribute-set>
    
    <!-- h5 -->
    <xsl:attribute-set name="topic.topic.topic.topic.topic.title">
        <xsl:attribute name="color">#66116D</xsl:attribute>
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">12pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="margin-bottom">2pt</xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="margin-top">6pt</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
    </xsl:attribute-set>
    
    <!-- h6 -->
    <xsl:attribute-set name="topic.topic.topic.topic.topic.topic.title">
        <xsl:attribute name="color">#66116D</xsl:attribute>
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">11.5pt</xsl:attribute>
        <xsl:attribute name="font-style">italic</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="margin-bottom">2pt</xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="margin-top">6pt</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
    </xsl:attribute-set>
        
    <!-- h7 -->
    <xsl:attribute-set name="topic.topic.topic.topic.topic.topic.topic.title">
        <xsl:attribute name="color">#66116D</xsl:attribute>
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">11.5pt</xsl:attribute>
        <xsl:attribute name="font-style">italic</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="margin-bottom">2pt</xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="margin-top">6pt</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
    </xsl:attribute-set>
    
   <!-- h8 -->
    <xsl:attribute-set name="topic.topic.topic.topic.topic.topic.topic.topic.title">
        <xsl:attribute name="color">#66116D</xsl:attribute>
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">11.5pt</xsl:attribute>
        <xsl:attribute name="font-style">italic</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="margin-bottom">2pt</xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="margin-top">6pt</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
    </xsl:attribute-set>
    
    <!-- h9 -->
    <xsl:attribute-set name="topic.topic.topic.topic.topic.topic.topic.topic.topic.title">
        <xsl:attribute name="color">#66116D</xsl:attribute>
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">11.5pt</xsl:attribute>
        <xsl:attribute name="font-style">italic</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="margin-bottom">2pt</xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="margin-top">6pt</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
    </xsl:attribute-set> 
    
    <xsl:attribute-set name="__body__even__footer">
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">0pt</xsl:attribute>
        <xsl:attribute name="margin-left">-0.8125in</xsl:attribute>
        <xsl:attribute name="margin-right">-0.8125in</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
    </xsl:attribute-set>
    
    <!-- Eberlein: Is this used or necessary? -->
    <xsl:attribute-set name="topic__shortdesc" use-attribute-sets="body">
        <xsl:attribute name="border-left">none</xsl:attribute>
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-style">normal</xsl:attribute>
        <xsl:attribute name="padding-left">0pt</xsl:attribute>
        <xsl:attribute name="padding-right">0pt</xsl:attribute>
        <xsl:attribute name="space-after">0em</xsl:attribute>
        <xsl:attribute name="space-before">0em</xsl:attribute>
    </xsl:attribute-set>
    
    
    <xsl:attribute-set name="__body__even__footer__pagenum">
        <xsl:attribute name="background-color">white</xsl:attribute>
        <xsl:attribute name="color">black</xsl:attribute>
        <xsl:attribute name="padding">4pt</xsl:attribute>
        <xsl:attribute name="padding-top">5pt</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="__body__odd__footer">
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">0pt</xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="margin-right">0pt</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="__body__odd__footer__pagenum">
        <xsl:attribute name="background-color">white</xsl:attribute>
        <xsl:attribute name="color">black</xsl:attribute>
        <xsl:attribute name="padding">4pt</xsl:attribute>
        <xsl:attribute name="padding-top">5pt</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="__body__even__header">
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="margin-left">60pt</xsl:attribute>
        <xsl:attribute name="margin-top">16pt</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="__body__odd__header">
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="margin-right">60pt</xsl:attribute>
        <xsl:attribute name="margin-top">16pt</xsl:attribute>
        <xsl:attribute name="text-align">right</xsl:attribute>
    </xsl:attribute-set>  
    
    <xsl:attribute-set name="__fo__root">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">10pt</xsl:attribute>
        <xsl:attribute name="id">fo-root-do-not-change</xsl:attribute>
    </xsl:attribute-set>
 
    <!-- Start chapter on next page without a blank -->
    <xsl:attribute-set name="__force__page__count">
        <xsl:attribute name="force-page-count">auto</xsl:attribute>
    </xsl:attribute-set>

    <xsl:attribute-set name="__frontmatter__owner">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">10pt</xsl:attribute>
        <xsl:attribute name="font-weight">normal</xsl:attribute>
        <xsl:attribute name="line-height">normal</xsl:attribute>
        <xsl:attribute name="margin-left">5mm</xsl:attribute>
        <xsl:attribute name="margin-top">8mm</xsl:attribute>
        <xsl:attribute name="text-align">left</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="__frontmatter__owner__container">
        <xsl:attribute name="bottom">20mm</xsl:attribute>
        <xsl:attribute name="left">30mm</xsl:attribute>
        <xsl:attribute name="position">absolute</xsl:attribute>
        <xsl:attribute name="right">15mm</xsl:attribute>
        <xsl:attribute name="top">170mm</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="__frontmatter__subtitle">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">14pt</xsl:attribute>
        <xsl:attribute name="font-weight">normal</xsl:attribute>
        <xsl:attribute name="margin-left">30mm</xsl:attribute>
        <xsl:attribute name="text-align">left</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="__frontmatter__title">
        <xsl:attribute name="margin-top">35mm</xsl:attribute>
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
        <xsl:attribute name="font-family">Arial</xsl:attribute>
        <xsl:attribute name="font-size">20pt</xsl:attribute>
        <xsl:attribute name="font-weight">normal</xsl:attribute>
        <xsl:attribute name="line-height">120%</xsl:attribute>
        <xsl:attribute name="margin-left">5mm</xsl:attribute>
        <xsl:attribute name="padding-bottom">0pt</xsl:attribute>
        <xsl:attribute name="padding-top">14pt</xsl:attribute>
        <xsl:attribute name="text-align">left</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="__hw_supertitle">
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
        <xsl:attribute name="font-family">Arial</xsl:attribute>
        <xsl:attribute name="font-size">10pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="margin-left">5mm</xsl:attribute>
        <xsl:attribute name="margin-top">30mm</xsl:attribute>
        <xsl:attribute name="text-align">left</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="__index__even__footer">
        <xsl:attribute name="margin-left">60pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">16pt</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="__index__even__header">
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="margin-left">60pt</xsl:attribute>
        <xsl:attribute name="margin-top">16pt</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="__index__odd__footer">
        <xsl:attribute name="margin-bottom">16pt</xsl:attribute>
        <xsl:attribute name="margin-right">60pt</xsl:attribute>
        <xsl:attribute name="text-align">right</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="__index__odd__header">
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="margin-right">60pt</xsl:attribute>
        <xsl:attribute name="margin-top">16pt</xsl:attribute>
        <xsl:attribute name="text-align">right</xsl:attribute>
    </xsl:attribute-set>
    
    <!-- Suite Solutions: adding index title format-->
    <xsl:attribute-set name="__index__label" use-attribute-sets="index.null">
        <xsl:attribute name="color">white</xsl:attribute>        
    </xsl:attribute-set> 
    
    <xsl:attribute-set name="__toc__even__footer">
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">46pt</xsl:attribute>
        <xsl:attribute name="margin-left">60pt</xsl:attribute>
        <xsl:attribute name="margin-right">60pt</xsl:attribute>
        <xsl:attribute name="padding-top">7pt</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="__toc__even__header">
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="margin-left">60pt</xsl:attribute>
        <xsl:attribute name="margin-top">16pt</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="__toc__header" use-attribute-sets="horizontal-rule">
        <!-- s.park: now same as h1 -->
        <xsl:attribute name="border-bottom">none</xsl:attribute>
        <xsl:attribute name="color">#66116D</xsl:attribute>
        <xsl:attribute name="font-family">Arial</xsl:attribute>
        <xsl:attribute name="font-size">18pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="margin-bottom">8.4pt</xsl:attribute>
        <xsl:attribute name="margin-top">0pt</xsl:attribute>
        <xsl:attribute name="padding-top">2pt</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="__toc__indent">
        <xsl:attribute name="margin-left">
            <xsl:variable name="level"
                select="count(ancestor-or-self::*[contains(@class, ' topic/topic ') or contains(@class, ' topic/section ')])"/>
            <xsl:value-of select="concat(string(14 + number($level - 1) * 14), 'pt')"/>
        </xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="__toc__odd__footer">
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">46pt</xsl:attribute>
        <xsl:attribute name="margin-left">60pt</xsl:attribute>
        <xsl:attribute name="margin-right">60pt</xsl:attribute>
        <xsl:attribute name="padding-top">7pt</xsl:attribute>
        <xsl:attribute name="text-align">right</xsl:attribute>
    </xsl:attribute-set>
        
    <xsl:attribute-set name="__toc__odd__footer__pagenum">
        <xsl:attribute name="background-color">white</xsl:attribute>
        <xsl:attribute name="padding">4pt</xsl:attribute>
        <xsl:attribute name="padding-top">5pt</xsl:attribute>
    </xsl:attribute-set>    

    <xsl:attribute-set name="__toc__odd__header">
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="margin-right">60pt</xsl:attribute>
        <xsl:attribute name="margin-top">16pt</xsl:attribute>
        <xsl:attribute name="text-align">right</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="__toc__title">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="line-height">200%</xsl:attribute>
    </xsl:attribute-set>
    
    <!-- Eberlein: Contains multiple values for @name="font-size" -->
    <xsl:attribute-set name="__toc__chapter__content" use-attribute-sets="__toc__topic__content">
    <xsl:attribute name="font-size">inherit</xsl:attribute>
    <xsl:attribute name="font-weight">inherit</xsl:attribute>
    <xsl:attribute name="padding-top">0pt</xsl:attribute>
  </xsl:attribute-set>
  
  <xsl:attribute-set name="__toc__appendix__content" use-attribute-sets="__toc__topic__content">
    <xsl:attribute name="font-size">inherit</xsl:attribute>
    <xsl:attribute name="font-weight">inherit</xsl:attribute>
    <xsl:attribute name="padding-top">0pt</xsl:attribute>
  </xsl:attribute-set>

  <xsl:attribute-set name="__toc__link">
    <xsl:attribute name="line-height">140%</xsl:attribute>
  </xsl:attribute-set>

  <xsl:attribute-set name="__toc__topic__content">
        <xsl:attribute name="end-indent">22pt</xsl:attribute>
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">10pt</xsl:attribute>
        <xsl:attribute name="last-line-end-indent">-22pt</xsl:attribute>
        <xsl:attribute name="text-align">left</xsl:attribute>
        <xsl:attribute name="text-align-last">justify</xsl:attribute>
        <xsl:attribute name="text-indent">-.2in</xsl:attribute>
        <xsl:attribute name="font-weight">normal</xsl:attribute>
        </xsl:attribute-set>
    
    <!-- tables: Do any of these work? -->
    <xsl:attribute-set name="__toc__indent">
    <xsl:attribute name="start-indent">
      <xsl:variable name="level"
        select="count(ancestor-or-self::*[contains(@class, ' topic/topic ')])"/>
      <xsl:value-of
        select="concat('(', string($level - 1), ' * ', $toc.toc-indent, ') + ', $toc.text-indent)"/>
    </xsl:attribute>
  </xsl:attribute-set>

  <!-- tables: Do any of these work? -->
  <xsl:attribute-set name="thead.row.entry">
        <xsl:attribute name="background-color">white</xsl:attribute>
    </xsl:attribute-set>
    
    <!-- 29 May 2012, Eberlein: Modifying to override default plug-in -->
    <xsl:attribute-set name="simpletable">
    <xsl:attribute name="font-size">9.5pt</xsl:attribute>
    <!--It is a table container -->
    <xsl:attribute name="width">100%</xsl:attribute>
    <xsl:attribute name="space-before">8pt</xsl:attribute>
    <xsl:attribute name="space-after">10pt</xsl:attribute>
  </xsl:attribute-set>

  <xsl:attribute-set name="sthead.stentry">
    <xsl:attribute name="background-color">
      <xsl:value-of select="$tableHeaderCellHighlightBGColor"/>
    </xsl:attribute>
  </xsl:attribute-set>

  <!-- 29 May 2012, Eberlein: Modifying to override default plug-in -->
  <xsl:attribute-set name="sthead.stentry__keycol-content">
        <xsl:attribute name="background-color">inherit</xsl:attribute>
        <xsl:attribute name="end-indent">3pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="space-after">3pt</xsl:attribute>
        <xsl:attribute name="space-after.conditionality">retain</xsl:attribute>
        <xsl:attribute name="space-before">3pt</xsl:attribute>
        <xsl:attribute name="space-before.conditionality">retain</xsl:attribute>
        <xsl:attribute name="start-indent">3pt</xsl:attribute>
    </xsl:attribute-set>
    
    <!-- 29 May 2012, Eberlein: Adding to override default plug-in -->
    <xsl:attribute-set name="strow.stentry__keycol-content">
        <xsl:attribute name="background-color">white</xsl:attribute>
        <xsl:attribute name="end-indent">3pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="space-after">3pt</xsl:attribute>
        <xsl:attribute name="space-after.conditionality">retain</xsl:attribute>
        <xsl:attribute name="space-before">3pt</xsl:attribute>
        <xsl:attribute name="space-before.conditionality">retain</xsl:attribute>
        <xsl:attribute name="start-indent">3pt</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="property.entry__keycol-content">
        <xsl:attribute name="margin">3pt 3pt 3pt 3pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="background-color">white</xsl:attribute>
    </xsl:attribute-set>
    
    <xsl:attribute-set name="tbody.row">
    <xsl:attribute name="keep-together.within-page">1</xsl:attribute>
  </xsl:attribute-set>
    
<xsl:attribute-set name="common.table.body.entry">
    <xsl:attribute name="space-before">3pt</xsl:attribute>
    <xsl:attribute name="space-before.conditionality">retain</xsl:attribute>
    <xsl:attribute name="space-after">3pt</xsl:attribute>
    <xsl:attribute name="space-after.conditionality">retain</xsl:attribute>
    <xsl:attribute name="start-indent">3pt</xsl:attribute>
    <xsl:attribute name="end-indent">3pt</xsl:attribute>
    <xsl:attribute name="font-size">9.5pt</xsl:attribute>
  </xsl:attribute-set>

  <xsl:attribute-set name="thead.row.entry">
    <xsl:attribute name="background-color">
      <xsl:value-of select="$tableHeaderCellHighlightBGColor"/>
    </xsl:attribute>
  </xsl:attribute-set>

  <xsl:attribute-set name="common.table.head.entry">
    <xsl:attribute name="font-weight">bold</xsl:attribute>
  </xsl:attribute-set>

  <xsl:attribute-set name="table.title">
    <xsl:attribute name="font-family">Sans</xsl:attribute>
    <xsl:attribute name="font-size">9.5pt</xsl:attribute>
    <xsl:attribute name="font-style">normal</xsl:attribute>
    <xsl:attribute name="font-weight">bold</xsl:attribute>
    <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
    <xsl:attribute name="space-after.optimum">10pt</xsl:attribute>
    <xsl:attribute name="space-before.optimum">5pt</xsl:attribute>
  </xsl:attribute-set>
  
  <!--Unordered list-->
  <xsl:attribute-set name="ul" use-attribute-sets="common.block">
    <xsl:attribute name="provisional-distance-between-starts"
      >3mm</xsl:attribute>
    <xsl:attribute name="provisional-label-separation">1mm</xsl:attribute>
    <xsl:attribute name="space-after.optimum">6pt</xsl:attribute>
    <xsl:attribute name="space-before.optimum">6pt</xsl:attribute>
    <xsl:attribute name="keep-with-previous.within-column">always</xsl:attribute>
  </xsl:attribute-set>
  
  <xsl:attribute-set name="ul.li">
    <xsl:attribute name="space-after.optimum">6pt</xsl:attribute>
    <xsl:attribute name="space-before.optimum">6pt</xsl:attribute>
  </xsl:attribute-set>
  
  <xsl:attribute-set name="ul.li__label">
    <xsl:attribute name="keep-together.within-line">always</xsl:attribute>
    <xsl:attribute name="keep-with-next.within-line">always</xsl:attribute>
    <xsl:attribute name="end-indent">label-end()</xsl:attribute>
  </xsl:attribute-set>
  
  <!--Ordered list-->
  <xsl:attribute-set name="ol" use-attribute-sets="common.block">
    <xsl:attribute name="provisional-distance-between-starts"
      >7mm</xsl:attribute>
    <xsl:attribute name="provisional-label-separation">2mm</xsl:attribute>
    <xsl:attribute name="space-after.optimum">6pt</xsl:attribute>
    <xsl:attribute name="space-before.optimum">6pt</xsl:attribute>
    <xsl:attribute name="keep-with-previous.within-column">always</xsl:attribute>
  </xsl:attribute-set>
  
  
  <xsl:attribute-set name="ol.li">
    <xsl:attribute name="space-after.optimum">6pt</xsl:attribute>
    <xsl:attribute name="space-before.optimum">6pt</xsl:attribute>
  </xsl:attribute-set>
  
  <xsl:attribute-set name="ol.li__label__content">
    <xsl:attribute name="text-align">right</xsl:attribute>
    <xsl:attribute name="font-weight">normal</xsl:attribute>
  </xsl:attribute-set>

<xsl:attribute-set name="dlentry.dt__content.cover">
    <xsl:attribute name="font-weight">bold</xsl:attribute>
    <xsl:attribute name="keep-with-next">always</xsl:attribute>
    <xsl:attribute name="margin-left">0in</xsl:attribute>
  </xsl:attribute-set>

<xsl:attribute-set name="xref">
    <xsl:attribute name="color">blue</xsl:attribute>
    <xsl:attribute name="font-style">
      <xsl:choose>
        <xsl:when test="ancestor::*[@outputclass = 'cover']">normal</xsl:when>
        <xsl:otherwise>italic</xsl:otherwise>
      </xsl:choose>
    </xsl:attribute>
  </xsl:attribute-set>
  
  <xsl:attribute-set name="revised">
    <xsl:attribute name="color">red</xsl:attribute>
  </xsl:attribute-set>
  
  <!-- Tagsmiths: Override attrs for u. 11aug16 -->
  <xsl:attribute-set name="u">
    <xsl:attribute name="color">green</xsl:attribute>
  </xsl:attribute-set>
    
  <!-- Tagsmiths: Specify attrs for line-through. 11aug16 -->
  <xsl:attribute-set name="line-through">
    <xsl:attribute name="text-decoration">line-through</xsl:attribute>
    <xsl:attribute name="color">red</xsl:attribute>
  </xsl:attribute-set>

</xsl:stylesheet>
