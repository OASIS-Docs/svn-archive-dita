<!--  
SIDSC Design Map elements
Copyright OASIS 2009-2010
Author: Seth Park
 
 v1.2.00 (DITA 1.2, version 00)
 
 PUBLIC "-//OASIS//DTD DITA SIDSC Design//EN"
Delivered as file "sidsc-design.mod"
-->
<!--  architecture entities  -->
<!ENTITY % DITAArchNSPrefix "ditaarch">
<!ENTITY % arch-atts 
     "xmlns:%DITAArchNSPrefix;  CDATA #FIXED 'http://dita.oasis-open.org/architecture/2005/'
      %DITAArchNSPrefix;:DITAArchVersion CDATA '1.2' " >

<!-- element name entities -->
<!ENTITY % sidsc-design "sidsc-design" >  
<!ENTITY % component-ref "component-ref" >
<!ENTITY % parameter "parameter" >
<!ENTITY % key "key" >
<!ENTITY % value "value" >

<!-- domains attribute override -->
<!ENTITY included-domains "" >

<!-- element decl. -->
<!-- LONG NAME: sidsc-design      -->
<!ENTITY % sidsc-design.content "((%component-ref;)*, (%reltable;?))">
<!ENTITY % sidsc-design.attributes 
'  title  CDATA  #IMPLIED
  id  ID  #IMPLIED
  conref  CDATA  #IMPLIED
  anchorref  CDATA  #IMPLIED
  outputclass  CDATA  #IMPLIED
  %localization-atts;
  %arch-atts;
  domains  CDATA  "&included-domains;" 
  %topicref-atts;
  %select-atts;'>
<!ELEMENT sidsc-design  %sidsc-design.content;>
<!ATTLIST sidsc-design  %sidsc-design.attributes;>

<!-- LONG NAME: component-ref      -->
<!ENTITY % component-ref.content " (%parameter; |%ph;)*">
<!ENTITY % component-ref.attributes 
"  navtitle  CDATA  #IMPLIED
  href  CDATA  #IMPLIED
  keyref  CDATA  #IMPLIED
  query  CDATA  #IMPLIED
  copy-to  CDATA  #IMPLIED
  outputclass CDATA  #IMPLIED
  %topicref-atts;
  %select-atts;" >
<!ELEMENT component-ref  %component-ref.content;>
<!ATTLIST component-ref  %component-ref.attributes;>
 
 <!-- LONG NAME: parameter      -->
<!ENTITY % parameter.content "((%key;),(%value;)*) ">
<!ENTITY % parameter.attributes "%univ-atts;" >
<!ELEMENT parameter  %parameter.content;>
<!ATTLIST parameter  %parameter.attributes;>
 
 <!-- LONG NAME: key      -->
<!ENTITY % key.content "(%data.cnt;)* ">
<!ENTITY % key.attributes "%univ-atts;" >
<!ELEMENT key  %key.content;>
<!ATTLIST key  %key.attributes;>

<!-- LONG NAME: value      -->
<!ENTITY % value.content "(%data.cnt;)*">
<!ENTITY % value.attributes "%univ-atts;" >
<!ELEMENT value  %value.content;>
<!ATTLIST value  %value.attributes;>

<!--  specialization attribute declarations  -->
<!ATTLIST sidsc-design  %global-atts; class CDATA "- map/map sidsc-design/sidsc-design ">
<!ATTLIST component-ref  %global-atts; class CDATA "- map/topicref sidsc-design/component-ref ">
<!ATTLIST parameter  %global-atts; class CDATA "+ map/topicref mapgroup-d/keydef sidsc-design/parameter ">
<!ATTLIST key  %global-atts; class CDATA "- map/topicmeta sidsc-design/key ">
<!ATTLIST value  %global-atts; class CDATA "- map/topicmeta sidsc-design/value ">
<!-- end sidsc-design.mod -->