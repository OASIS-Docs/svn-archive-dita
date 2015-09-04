<?xml version='1.0'?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:fo="http://www.w3.org/1999/XSL/Format" version="2.0">
 
 <!--                   CHANGE LOG                                      -->
 <!-- 4 Sept 2015: Eberlein, added "no-italics" attribute set.          -->
 
 <!-- Cover page  -->
 <!-- Eberlein, 31 August 2015: Check to see if some attributes could be specified -->
 <!--                           in a common set. Currently as-is from 1.8.5 plug-in -->
 
 <xsl:attribute-set name="main-document-title">
  <xsl:attribute name="text-align">left</xsl:attribute>
  <xsl:attribute name="font-size">24pt</xsl:attribute>
  <xsl:attribute name="padding-before">4pt</xsl:attribute>
  <xsl:attribute name="margin-bottom">10pt</xsl:attribute>
 </xsl:attribute-set>
 
 <xsl:attribute-set name="oasis-head">
  <xsl:attribute name="color">#A1985A</xsl:attribute>
  <xsl:attribute name="font-family">serif</xsl:attribute>
  <xsl:attribute name="font-weight">normal</xsl:attribute>
  <xsl:attribute name="keep-with-next">always</xsl:attribute>
 </xsl:attribute-set>
 
 <xsl:attribute-set name="oasis-h2">
  <xsl:attribute name="font-size">16pt</xsl:attribute>
  <xsl:attribute name="font-weight">normal</xsl:attribute>
  <xsl:attribute name="color">#A1985A</xsl:attribute>
  <xsl:attribute name="font-family">serif</xsl:attribute>
  <xsl:attribute name="margin-bottom">11pt</xsl:attribute>
 </xsl:attribute-set>
 
 <xsl:attribute-set name="oasis-h3">
  <xsl:attribute name="font-size">14pt</xsl:attribute>
  <xsl:attribute name="font-weight">bold</xsl:attribute>
  <xsl:attribute name="color">#A1985A</xsl:attribute>
  <xsl:attribute name="font-family">serif</xsl:attribute>
 </xsl:attribute-set>
 
 <xsl:attribute-set name="cover_category_label">
  <xsl:attribute name="text-align">left</xsl:attribute>
  <xsl:attribute name="font-size">12pt</xsl:attribute>
  <xsl:attribute name="font-weight">bold</xsl:attribute>
  <xsl:attribute name="color">#A1985A</xsl:attribute>
  <xsl:attribute name="font-family">serif</xsl:attribute>
 </xsl:attribute-set>
 
 <xsl:attribute-set name="cover_category_label_spacing">
  <xsl:attribute name="margin-top">8pt</xsl:attribute>
 </xsl:attribute-set>
 
 <xsl:attribute-set name="frontmatter-indent">
  <!-- Eberlein 27 Augist 2015: Commented this out to remove identation from cover page. -->
  <!-- <xsl:attribute name="margin-left">0.5in</xsl:attribute>-->
 </xsl:attribute-set>
 
 <xsl:attribute-set name="dlentry.dt__content.cover">
  <xsl:attribute name="font-weight">bold</xsl:attribute>
  <xsl:attribute name="keep-with-next">always</xsl:attribute>
  <!--<xsl:attribute name="margin-left">0in</xsl:attribute>-->
 </xsl:attribute-set>
 
 <xsl:attribute-set name="cover_xref">
  <xsl:attribute name="font-style">normal</xsl:attribute>
  <xsl:attribute name="color">blue</xsl:attribute>
  <xsl:attribute name="text-decoration">underline</xsl:attribute>
 </xsl:attribute-set>
 
 <xsl:attribute-set name="frontmatter-indent">
  <!-- Eberlein 27 Augist 2015: Commented this out to remove identation from cover page. -->
  <!-- <xsl:attribute name="margin-left">0.5in</xsl:attribute>-->
 </xsl:attribute-set>
 
 <xsl:attribute-set name="cover_sl">
  <xsl:attribute name="provisional-distance-between-starts">0mm</xsl:attribute>
  <xsl:attribute name="provisional-label-separation">0mm</xsl:attribute>
  <xsl:attribute name="keep-with-previous.within-page">always</xsl:attribute>
 </xsl:attribute-set>
 
 <xsl:attribute-set name="cover_p">
  <xsl:attribute name="text-indent">0em</xsl:attribute>
  <xsl:attribute name="space-after">0.6em</xsl:attribute>
 </xsl:attribute-set>
 
 <xsl:attribute-set name="no-italics" use-attribute-sets="common.link">
  <xsl:attribute name="font-style">normal</xsl:attribute>
 </xsl:attribute-set>

</xsl:stylesheet>