<?xml version='1.0'?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:fo="http://www.w3.org/1999/XSL/Format" version="1.0">
    <xsl:variable name="default-font-size">10pt</xsl:variable>
    <!-- s.park: see http://color.shawnolson.net/ for help with deciphering colors -->
    <!-- modified May 2010 by seth park per issues reported on http://wiki.oasis-open.org/dita/PDFFormattingIssues. all added/removed/modified content is clearly indicated with comments-->
    <!-- s.park: added per issue #7; used "p" definitions -->
    <xsl:attribute-set name="shortdesc">
        <xsl:attribute name="text-indent">0em</xsl:attribute>
        <xsl:attribute name="space-before">0.6em</xsl:attribute>
        <xsl:attribute name="space-after">0.6em</xsl:attribute>
        <xsl:attribute name="space-after.optimum">3pt</xsl:attribute>
        <!-- s.park: had to manually define margin-left and font-size because there is no containing block, as there is for "p"
        update: 2010-06-02: per Mary McRae feedback, removing all margins-->
        <!--<xsl:attribute name="margin-left">25pt</xsl:attribute>-->
        <xsl:attribute name="font-size">10pt</xsl:attribute>
    </xsl:attribute-set>
    <!-- end added -->
    <!-- s.park: added to ensure changes in core "p" defintion to not cause misalignment with "shortdesc", which should be identical -->
    <xsl:attribute-set name="p">
        <xsl:attribute name="text-indent">0em</xsl:attribute>
        <xsl:attribute name="space-before">0.6em</xsl:attribute>
        <xsl:attribute name="space-after">0.6em</xsl:attribute>
        <xsl:attribute name="space-after.optimum">3pt</xsl:attribute>
        <xsl:attribute name="font-size">10pt</xsl:attribute>
    </xsl:attribute-set>
    <!-- s.park: adding to control title formatting -->
    <!-- h9 -->
    <xsl:attribute-set name="topic.topic.topic.topic.topic.topic.topic.topic.topic.title">
<!--    <xsl:attribute name="margin-top">10pt</xsl:attribute> -->
        <xsl:attribute name="margin-top">0pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">10pt</xsl:attribute>
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">11pt</xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="font-style">italic</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="color">#66116D</xsl:attribute>
    </xsl:attribute-set>
    <!-- h8 -->
    <xsl:attribute-set name="topic.topic.topic.topic.topic.topic.topic.topic.title">
<!--    <xsl:attribute name="margin-top">10pt</xsl:attribute> -->
        <xsl:attribute name="margin-top">0pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">10pt</xsl:attribute>
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">11pt</xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="font-style">italic</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="color">#66116D</xsl:attribute>
    </xsl:attribute-set>
    <!-- h7 -->
    <xsl:attribute-set name="topic.topic.topic.topic.topic.topic.topic.title">
<!--    <xsl:attribute name="margin-top">10pt</xsl:attribute> -->
        <xsl:attribute name="margin-top">0pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">10pt</xsl:attribute>
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">11pt</xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="font-style">italic</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="color">#66116D</xsl:attribute>
    </xsl:attribute-set>
    <!-- h6 -->
    <xsl:attribute-set name="topic.topic.topic.topic.topic.topic.title">
<!--    <xsl:attribute name="margin-top">10pt</xsl:attribute> -->
        <xsl:attribute name="margin-top">0pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">10pt</xsl:attribute>
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">11pt</xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="font-style">italic</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="color">#66116D</xsl:attribute>
    </xsl:attribute-set>
    <!-- h5 -->

    <xsl:attribute-set name="topic.topic.topic.topic.topic.title">
<!--    <xsl:attribute name="margin-top">10pt</xsl:attribute> -->
        <xsl:attribute name="margin-top">0pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">10pt</xsl:attribute>
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">12pt</xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="color">#66116D</xsl:attribute>
    </xsl:attribute-set>
    <!-- h4 -->
    <xsl:attribute-set name="topic.topic.topic.topic.title">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">12pt</xsl:attribute>
        <!--<xsl:attribute name="font-style">italic</xsl:attribute>-->
        <xsl:attribute name="space-before.conditionality">discard</xsl:attribute>
<!--    <xsl:attribute name="margin-top">0pt</xsl:attribute> -->
        <xsl:attribute name="margin-top">10pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">10pt</xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="color">#66116D</xsl:attribute>
    </xsl:attribute-set>
    <!-- h3 -->
    <xsl:attribute-set name="topic.topic.topic.title">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="space-before.conditionality">discard</xsl:attribute>
<!--    <xsl:attribute name="margin-top">1pc</xsl:attribute> -->
        <xsl:attribute name="margin-top">0pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">10pt</xsl:attribute>
        <xsl:attribute name="font-size">13pt</xsl:attribute>
        <!--<xsl:attribute name="font-style">italic</xsl:attribute>-->
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="color">#66116D</xsl:attribute>
    </xsl:attribute-set>
    <!-- h2 -->

    <xsl:attribute-set name="topic.topic.title">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <!--<xsl:attribute name="border-bottom">1pt solid black</xsl:attribute>-->
        <xsl:attribute name="space-before.optimum">15pt</xsl:attribute>
        <xsl:attribute name="space-before.conditionality">discard</xsl:attribute>
<!--    <xsl:attribute name="margin-top">1pc</xsl:attribute> -->
        <xsl:attribute name="margin-top">0pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">10pt</xsl:attribute>
        <xsl:attribute name="border-bottom">none</xsl:attribute>
        <xsl:attribute name="font-size">14pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
<!--    <xsl:attribute name="padding-top">1pc</xsl:attribute> -->
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="color">#66116D</xsl:attribute>
    </xsl:attribute-set>
    <!-- h1 -->
    <xsl:attribute-set name="topic.title">
      <!-- RDA: Changed Arial Narrow to Arial, which looks closer to the public review -->
        <xsl:attribute name="font-family">Arial</xsl:attribute>
        <!--<xsl:attribute name="border-bottom">3pt solid black</xsl:attribute>-->
        <!--<xsl:attribute name="color">blue</xsl:attribute>-->
        <xsl:attribute name="border-bottom">none</xsl:attribute>
        <!--<xsl:attribute name="border-top">solid medium rgb(222,169,0)</xsl:attribute>-->
        <xsl:attribute name="border-top">solid medium #66116D</xsl:attribute>
        <xsl:attribute name="margin-top">0pc</xsl:attribute>
        <xsl:attribute name="margin-bottom">1.4pc</xsl:attribute>
        <xsl:attribute name="font-size">18pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="padding-top">1.4pc</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="color">#66116D</xsl:attribute>
    </xsl:attribute-set>
    <!-- this attribute-set will make the index label appear to disappear -->
    <xsl:attribute-set name="index.null">
      <!-- RDA: Changed Arial Narrow to Arial, which looks closer to the public review -->
        <xsl:attribute name="font-family">Arial</xsl:attribute>
        <xsl:attribute name="border-bottom">none</xsl:attribute>
        <xsl:attribute name="color">white</xsl:attribute>
        <xsl:attribute name="border-bottom">none</xsl:attribute>
        <xsl:attribute name="border-top">none</xsl:attribute>
        <xsl:attribute name="border-top">none</xsl:attribute>
        <xsl:attribute name="margin-top">0pc</xsl:attribute>
        <xsl:attribute name="margin-bottom">0pc</xsl:attribute>
        <xsl:attribute name="font-size">0pt</xsl:attribute>
        <xsl:attribute name="font-weight">normal</xsl:attribute>
        <xsl:attribute name="padding-top">0pc</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">auto</xsl:attribute>
    </xsl:attribute-set>

    <xsl:attribute-set name="body">
        <!-- s.park: removed margin-left defintion, as it overrides element-defined margins -->
        <!--<xsl:attribute name="margin-left">5pt</xsl:attribute>-->
        <!-- end remove -->
        <xsl:attribute name="font-size">
            <xsl:value-of select="$default-font-size"/>
        </xsl:attribute>
        <xsl:attribute name="line-height">13pt</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__fo__root">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">10pt</xsl:attribute>
        <xsl:attribute name="id">fo-root-do-not-change</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="topic">
        <xsl:attribute name="font-size">8pt</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__frontmatter__title">
        <xsl:attribute name="margin-top">35mm</xsl:attribute>
        <!-- RDA: Changed Arial Narrow to Arial, which looks closer to the public review -->
          <xsl:attribute name="font-family">Arial</xsl:attribute>
        <xsl:attribute name="font-size">20pt</xsl:attribute>
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
        <xsl:attribute name="font-weight">normal</xsl:attribute>
        <xsl:attribute name="padding-top">14pt</xsl:attribute>
        <xsl:attribute name="padding-bottom">0pt</xsl:attribute>
        <xsl:attribute name="margin-left">5mm</xsl:attribute>
        <xsl:attribute name="line-height">120%</xsl:attribute>
        <xsl:attribute name="text-align">left</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__frontmatter__subtitle">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">14pt</xsl:attribute>
        <xsl:attribute name="font-weight">normal</xsl:attribute>
        <xsl:attribute name="margin-left">30mm</xsl:attribute>
        <xsl:attribute name="text-align">left</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__hw_supertitle">
        <xsl:attribute name="font-family">Arial</xsl:attribute>
        <xsl:attribute name="font-size">10pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="margin-left">5mm</xsl:attribute>
        <xsl:attribute name="margin-top">30mm</xsl:attribute>
        <xsl:attribute name="text-align">left</xsl:attribute>
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__frontmatter__owner">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">10pt</xsl:attribute>
        <xsl:attribute name="font-weight">normal</xsl:attribute>
        <xsl:attribute name="line-height">normal</xsl:attribute>
        <xsl:attribute name="margin-left">5mm</xsl:attribute>
        <xsl:attribute name="text-align">left</xsl:attribute>
        <xsl:attribute name="margin-top">8mm</xsl:attribute>
        <!--        <xsl:attribute name="background-color">blue</xsl:attribute>-->
    </xsl:attribute-set>
    <xsl:attribute-set name="__frontmatter__owner__container">
        <xsl:attribute name="position">absolute</xsl:attribute>
        <xsl:attribute name="top">170mm</xsl:attribute>
        <xsl:attribute name="bottom">20mm</xsl:attribute>
        <xsl:attribute name="right">15mm</xsl:attribute>
        <xsl:attribute name="left">30mm</xsl:attribute>
        <!--<xsl:attribute name="background-color">red</xsl:attribute>-->
    </xsl:attribute-set>
    <xsl:attribute-set name="fig.title">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">10pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="font-style">italic</xsl:attribute>
        <xsl:attribute name="space-before.optimum">5pt</xsl:attribute>
        <xsl:attribute name="space-after.optimum">10pt</xsl:attribute>
        <xsl:attribute name="keep-with-previous.within-page">always</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="author">
        <xsl:attribute name="font-family">Serif</xsl:attribute>
        <xsl:attribute name="font-size">12pt</xsl:attribute>
        <xsl:attribute name="font-weight">normal</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="section.title">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">10pt</xsl:attribute>
        <xsl:attribute name="font-style">italic</xsl:attribute>
        <xsl:attribute name="margin-top">10pt</xsl:attribute>
        <!-- s.park: treating section titles as non-titles; numbering and negative indent removed -->
        <!--<xsl:attribute name="margin-left">-25pt</xsl:attribute>-->
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <!--<xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>-->
        <xsl:attribute name="space-before.optimum">18pt</xsl:attribute>
    </xsl:attribute-set>
    <!-- Suite Solutions: adding index title format-->
    <xsl:attribute-set name="__index__label" use-attribute-sets="index.null">
        <xsl:attribute name="color">white</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__toc__title">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <!--<xsl:attribute name="color">green</xsl:attribute>-->
        <xsl:attribute name="line-height">200%</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__toc__header">
        <!-- s.park: now same as h1 -->
      <!-- RDA: Changed Arial Narrow to Arial, which looks closer to the public review -->
        <xsl:attribute name="font-family">Arial</xsl:attribute>
        <xsl:attribute name="border-bottom">none</xsl:attribute>
        <xsl:attribute name="border-top">solid medium #66616D</xsl:attribute>
        <xsl:attribute name="margin-top">0pc</xsl:attribute>
        <xsl:attribute name="margin-bottom">1.4pc</xsl:attribute>
        <xsl:attribute name="font-size">18pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="padding-top">1.4pc</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="color">#66116D</xsl:attribute>
        <!--        <xsl:attribute name="font-family">Arial Narrow</xsl:attribute>
        <!-\-<xsl:attribute name="color">magenta</xsl:attribute>-\->
        <xsl:attribute name="margin-top">24pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">24pt</xsl:attribute>
        <xsl:attribute name="font-size">18pt</xsl:attribute>
        <xsl:attribute name="font-weight">normal</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
        <xsl:attribute name="border-top-style">none</xsl:attribute>-->
    </xsl:attribute-set>
    <xsl:attribute-set name="__body__odd__header">
        <xsl:attribute name="text-align">right</xsl:attribute>
        <xsl:attribute name="margin-right">60pt</xsl:attribute>
        <xsl:attribute name="margin-top">16pt</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__body__even__header">
        <xsl:attribute name="margin-left">60pt</xsl:attribute>
        <xsl:attribute name="margin-top">16pt</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__body__odd__footer">
        <!--<xsl:attribute name="text-align">right</xsl:attribute>-->
        <xsl:attribute name="margin-right">0pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">0pt</xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
        <!--<xsl:attribute name="border-top">solid thin rgb(222,169,0)</xsl:attribute>-->
        <!--<xsl:attribute name="border-top">solid thin rgb(0,0,0)</xsl:attribute>-->
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__body__even__footer">
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">0pt</xsl:attribute>
        <xsl:attribute name="margin-right">0pt</xsl:attribute>
        <xsl:attribute name="padding-top">0pt</xsl:attribute>
        <!--<xsl:attribute name="border-top">solid thin rgb(222,169,0)</xsl:attribute>-->
        <!--<xsl:attribute name="border-top">solid thin rgb(0,0,0)</xsl:attribute>-->
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__body__even__footer__pagenum">
        <!--<xsl:attribute name="background-color">rgb(222,169,0)</xsl:attribute>-->
        <xsl:attribute name="background-color">white</xsl:attribute>
        <xsl:attribute name="padding">4pt</xsl:attribute>
        <xsl:attribute name="padding-top">5pt</xsl:attribute>
        <!--<xsl:attribute name="color">white</xsl:attribute>-->
        <xsl:attribute name="color">black</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__body__odd__footer__pagenum">
        <!--<xsl:attribute name="background-color">rgb(222,169,0)</xsl:attribute>-->
        <xsl:attribute name="background-color">white</xsl:attribute>
        <xsl:attribute name="padding">4pt</xsl:attribute>
        <xsl:attribute name="padding-top">5pt</xsl:attribute>
        <!--<xsl:attribute name="color">white</xsl:attribute>-->
        <xsl:attribute name="color">black</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__toc__even__footer__pagenum">
        <!--<xsl:attribute name="background-color">rgb(222,169,0)</xsl:attribute>-->
        <xsl:attribute name="background-color">white</xsl:attribute>
        <xsl:attribute name="padding">4pt</xsl:attribute>
        <xsl:attribute name="padding-top">5pt</xsl:attribute>
        <!--<xsl:attribute name="color">white</xsl:attribute>-->
        <xsl:attribute name="color">black</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__toc__odd__footer__pagenum">
        <!--<xsl:attribute name="background-color">rgb(222,169,0)</xsl:attribute>-->
        <xsl:attribute name="background-color">white</xsl:attribute>
        <xsl:attribute name="padding">4pt</xsl:attribute>
        <xsl:attribute name="padding-top">5pt</xsl:attribute>
        <!--<xsl:attribute name="color">white</xsl:attribute>-->
        <xsl:attribute name="color">black</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__toc__odd__header">
        <xsl:attribute name="text-align">right</xsl:attribute>
        <xsl:attribute name="margin-right">60pt</xsl:attribute>
        <xsl:attribute name="margin-top">16pt</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__toc__even__header">
        <xsl:attribute name="margin-left">60pt</xsl:attribute>
        <xsl:attribute name="margin-top">16pt</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__toc__odd__footer">
        <xsl:attribute name="text-align">right</xsl:attribute>
        <xsl:attribute name="margin-right">60pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">46pt</xsl:attribute>
        <xsl:attribute name="margin-left">60pt</xsl:attribute>
        <xsl:attribute name="padding-top">7pt</xsl:attribute>
        <!--<xsl:attribute name="border-top">solid thin rgb(222,169,0)</xsl:attribute>-->
        <!--<xsl:attribute name="border-top">solid thin rgb(0,0,0)</xsl:attribute>-->
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__toc__even__footer">
        <xsl:attribute name="margin-left">60pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">46pt</xsl:attribute>
        <xsl:attribute name="margin-right">60pt</xsl:attribute>
        <xsl:attribute name="padding-top">7pt</xsl:attribute>
        <!--<xsl:attribute name="border-top">solid thin rgb(222,169,0)</xsl:attribute>-->
        <!--<xsl:attribute name="border-top">solid thin rgb(0,0,0)</xsl:attribute>-->
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__index__odd__header">
        <xsl:attribute name="text-align">right</xsl:attribute>
        <xsl:attribute name="margin-right">60pt</xsl:attribute>
        <xsl:attribute name="margin-top">16pt</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__index__even__header">
        <xsl:attribute name="margin-left">60pt</xsl:attribute>
        <xsl:attribute name="margin-top">16pt</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__index__odd__footer">
        <xsl:attribute name="text-align">right</xsl:attribute>
        <xsl:attribute name="margin-right">60pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">16pt</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__index__even__footer">
        <xsl:attribute name="margin-left">60pt</xsl:attribute>
        <xsl:attribute name="margin-bottom">16pt</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="topic__shortdesc" use-attribute-sets="body">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="border-left">none</xsl:attribute>
        <xsl:attribute name="font-style">normal</xsl:attribute>
        <xsl:attribute name="padding-left">0pt</xsl:attribute>
        <xsl:attribute name="padding-right">0pt</xsl:attribute>
        <xsl:attribute name="space-before">0em</xsl:attribute>
        <xsl:attribute name="space-after">0em</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="desc">
        <xsl:attribute name="border-left-width">0pt</xsl:attribute>
        <xsl:attribute name="border-right-width">0pt</xsl:attribute>
        <xsl:attribute name="line-height">0.8</xsl:attribute>
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="font-style">italic</xsl:attribute>
    </xsl:attribute-set>
    <!--
        This block would stop page blanks being inserted when a section/chapter ends on a right hand page
	(and therefore preventing a new section/chapter starting on a left hand page.

    <xsl:attribute-set name="__force__page__count">

	<xsl:attribute name="force-page-count">auto</xsl:attribute>
    </xsl:attribute-set>

    -->
    <xsl:attribute-set name="__toc__topic__content">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-size">10pt</xsl:attribute>
        <xsl:attribute name="last-line-end-indent">-22pt</xsl:attribute>
        <xsl:attribute name="end-indent">22pt</xsl:attribute>
        <xsl:attribute name="text-indent">-.2in</xsl:attribute>
        <xsl:attribute name="text-align">left</xsl:attribute>
        <xsl:attribute name="text-align-last">justify</xsl:attribute>
        <xsl:attribute name="font-size">
            <xsl:variable name="level"
                select="count(ancestor-or-self::*[contains(@class, ' topic/topic ') or contains(@class, ' topic/section ')])"/>
            <xsl:choose>
                <xsl:when test="$level = 1">10pt</xsl:when>
                <xsl:otherwise>10pt</xsl:otherwise>
            </xsl:choose>
        </xsl:attribute>
        <xsl:attribute name="font-weight">
            <xsl:variable name="level"
                select="count(ancestor-or-self::*[contains(@class, ' topic/topic ') or contains(@class, ' topic/section ')])"/>
            <xsl:choose>
                <xsl:when test="$level = 1">bold</xsl:when>
                <xsl:otherwise>normal</xsl:otherwise>
            </xsl:choose>
        </xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="__toc__indent">
        <xsl:attribute name="margin-left">
            <xsl:variable name="level"
                select="count(ancestor-or-self::*[contains(@class, ' topic/topic ') or contains(@class, ' topic/section ')])"/>
            <xsl:value-of select="concat(string(12 + number($level) * 20), 'pt')"/>
        </xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="entry.codeph">
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <!--<xsl:if test="ancestor-or-self::*[contains(@class, ' topic/entry')]">-->
        <xsl:attribute name="font-size">6pt</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="codeph">
        <xsl:attribute name="font-style">normal</xsl:attribute>
        <!--The following test doesn't work if the table is scaled... HW -->
        <!--<xsl:variable name="element_location" select="count(ancestor-or-self::*[contains(@class, ' topic/entry ')])"/>-->
    </xsl:attribute-set>
    <xsl:attribute-set name="codeblock">
        <xsl:attribute name="font-size">8pt</xsl:attribute>
        <xsl:attribute name="font-style">normal</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="example.title">
        <!--<xsl:attribute name="background-color">rgb(59,0,111)</xsl:attribute>-->
        <xsl:attribute name="font-size">10pt</xsl:attribute>
        <!--<xsl:attribute name="color">white</xsl:attribute>-->
        <xsl:attribute name="color">black</xsl:attribute>
        <xsl:attribute name="font-family">Sans</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="keep-with-next.within-column">always</xsl:attribute>
        <xsl:attribute name="space-after.optimum">5pt</xsl:attribute>
        <xsl:attribute name="font-style">normal</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="example">
        <!--
            s.park: removed italics per #6
        -->
        <!--<xsl:attribute name="background-color">blue</xsl:attribute>-->
        <xsl:attribute name="line-height">12pt</xsl:attribute>
        <xsl:attribute name="space-before">0.6em</xsl:attribute>
        <xsl:attribute name="font-size">9pt</xsl:attribute>
        <!--<xsl:attribute name="color">rgb(59,0,111)</xsl:attribute>-->
        <xsl:attribute name="color">black</xsl:attribute>
        <!--<xsl:attribute name="font-style">italic</xsl:attribute>-->
        <xsl:attribute name="border">none</xsl:attribute>
        <xsl:attribute name="border-bottom">none</xsl:attribute>
        <xsl:attribute name="padding">5pt</xsl:attribute>
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="margin-right">0pt</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="cmd">
        <xsl:attribute name="keep-with-next">5</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="body__toplevel">
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="font-size">
            <xsl:value-of select="$default-font-size"/>
        </xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="body__secondLevel">
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="font-size">
            <xsl:value-of select="$default-font-size"/>
        </xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="body">
        <xsl:attribute name="margin-left">0pt</xsl:attribute>
        <xsl:attribute name="font-size">
            <xsl:value-of select="$default-font-size"/>
        </xsl:attribute>
    </xsl:attribute-set>
    <!-- tables -->
    <xsl:attribute-set name="thead.row.entry">
        <!--head cell-->
        <xsl:attribute name="background-color">white</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="sthead.stentry__keycol-content">
        <xsl:attribute name="margin">3pt 3pt 3pt 3pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="background-color">white</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="strow.stentry__keycol-content">
        <xsl:attribute name="margin">3pt 3pt 3pt 3pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="background-color">white</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="property.entry__keycol-content">
        <xsl:attribute name="margin">3pt 3pt 3pt 3pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="background-color">white</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="prophead.entry__keycol-content">
        <xsl:attribute name="margin">3pt 3pt 3pt 3pt</xsl:attribute>
        <xsl:attribute name="font-weight">bold</xsl:attribute>
        <xsl:attribute name="background-color">white</xsl:attribute>
    </xsl:attribute-set>
    <xsl:attribute-set name="strow.stentry"> </xsl:attribute-set>
    <!-- Changed to start chapter on next page without a blank -->
    <xsl:attribute-set name="__force__page__count">
        <xsl:attribute name="force-page-count">auto</xsl:attribute>
    </xsl:attribute-set>
</xsl:stylesheet>
