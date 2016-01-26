<!--  
SIDSC Address Block elements
Copyright OASIS 2009
Author: Seth Park

v1.2.00 (DITA 1.2, shell version 00)

PUBLIC "-//OASIS//ELEMENTS DITA SIDSC Address Block//EN"
Delivered as file "sidsc-addressBlock.mod"
-->
<!--  architecture entities  -->
<!ENTITY % DITAArchNSPrefix "ditaarch">
<!ENTITY % arch-atts "xmlns:%DITAArchNSPrefix; CDATA #FIXED
  'http://dita.oasis-open.org/architecture/2005/' %DITAArchNSPrefix;:DITAArchVersion CDATA  '1.1'" >
  
<!-- element name entities -->
 <!ENTITY % addressBlock  "addressBlock"  >
 <!ENTITY % addressBlockName  "addressBlockName"  >
 <!ENTITY % addressBlockBriefDescription  "addressBlockBriefDescription">
 <!ENTITY % addressBlockBody  "addressBlockBody"  >
 <!ENTITY % addressBlockDescription  "addressBlockDescription"  >
 <!ENTITY % addressBlockProperties  "addressBlockProperties"  >
  <!ENTITY % addressBlockPropset  "addressBlockPropset"  >
 <!ENTITY % baseAddress  "baseAddress"  >
 <!ENTITY % range  "range"  >
 <!ENTITY % width  "width"  >
 <!ENTITY % byteOrder  "byteOrder"  >

<!-- domains attribute override -->
<!ENTITY included-domains ""  >

<!-- element declarations -->
<!-- LONG NAME: addressBlock  -->
<!ENTITY % addressBlock.content 
"  ((%addressBlockName;), 
  (%addressBlockBriefDescription;), 
  (%addressBlockBody;),
  (%sidsc-register-info-types;)*) ">
<!ENTITY % addressBlock.attributes 
'  id  ID  #REQUIRED
  conref  CDATA  #IMPLIED
  %select-atts;
  %localization-atts;
  %arch-atts;
  outputclass 
  CDATA  #IMPLIED
  domains  CDATA  "&included-domains;" '>
<!ELEMENT addressBlock  %addressBlock.content;>
<!ATTLIST addressBlock  %addressBlock.attributes;>

<!-- LONG NAME: addressBlockName  -->
<!ENTITY % addressBlockName.content "(%title.cnt;)*">
<!ENTITY % addressBlockName.attributes 
"  %id-atts;
  %localization-atts;
  outputclass  CDATA  #IMPLIED " >
<!ELEMENT addressBlockName  %addressBlockName.content;>
<!ATTLIST addressBlockName  %addressBlockName.attributes;>

<!-- LONG NAME: addressBlockBriefDescription  -->
<!ENTITY % addressBlockBriefDescription.content "(%title.cnt;)*">
<!ENTITY % addressBlockBriefDescription.attributes 
"  %univ-atts;
  outputclass  CDATA #IMPLIED " >
<!ELEMENT addressBlockBriefDescription  %addressBlockBriefDescription.content;>
<!ATTLIST addressBlockBriefDescription  %addressBlockBriefDescription.attributes;>

<!-- LONG NAME: addressBlockBody  -->
<!ENTITY % addressBlockBody.content "((%addressBlockDescription;), (%addressBlockProperties;))">
<!ENTITY % addressBlockBody.attributes 
'  %id-atts;
  %localization-atts;
  outputclass  CDATA  #IMPLIED'>
<!ELEMENT addressBlockBody  %addressBlockBody.content;>
<!ATTLIST addressBlockBody  %addressBlockBody.attributes;>

<!-- LONG NAME: addressBlockDescription  -->
<!ENTITY % addressBlockDescription.content "((%body.cnt;)*)">
<!ENTITY % addressBlockDescription.attributes 
"  %id-atts;
  %localization-atts;
  outputclass  CDATA  #IMPLIED" >
<!ELEMENT addressBlockDescription  %addressBlockDescription.content;>
<!ATTLIST addressBlockDescription  %addressBlockDescription.attributes;>

<!-- LONG NAME: addressBlockProperties  -->
<!ENTITY % addressBlockProperties.content "(%addressBlockPropset;)">
<!ENTITY % addressBlockProperties.attributes 
"  %id-atts;
  %localization-atts;
  outputclass  CDATA  #IMPLIED " >
<!ELEMENT addressBlockProperties  %addressBlockProperties.content;>
<!ATTLIST addressBlockProperties  %addressBlockProperties.attributes;>

<!-- LONG NAME: addressBlockPropset  -->
<!ENTITY % addressBlockPropset.content "((%baseAddress;),(%range;)?,(%width;)?,(%byteOrder;))">
<!ENTITY % addressBlockPropset.attributes 
"  %id-atts;
  %localization-atts;
  outputclass  CDATA  #IMPLIED" >
<!ELEMENT addressBlockPropset  %addressBlockPropset.content;>
<!ATTLIST addressBlockPropset  %addressBlockPropset.attributes;>

<!-- LONG NAME: baseAddress  -->
<!ENTITY % baseAddress.content "(#PCDATA)">
<!ENTITY % baseAddress.attributes 
"  %id-atts;
  %localization-atts;
  outputclass  CDATA  #IMPLIED" >
<!ELEMENT baseAddress  %baseAddress.content;>
<!ATTLIST baseAddress  %baseAddress.attributes;>

<!-- LONG NAME: range  -->
<!ENTITY % range.content "(#PCDATA)">
<!ENTITY % range.attributes 
" %id-atts;
  %localization-atts;
  outputclass  CDATA  #IMPLIED" >
<!ELEMENT range  %range.content;>
<!ATTLIST range  %range.attributes;>

<!-- LONG NAME: width  -->
<!ENTITY % width.content " (#PCDATA)">
<!ENTITY % width.attributes 
"  %id-atts;
  %localization-atts;
  outputclass  CDATA  #IMPLIED" >
<!ELEMENT width  %width.content;>
<!ATTLIST width  %width.attributes;>

<!-- LONG NAME: byteOrder  -->
<!ENTITY % byteOrder.content "(#PCDATA)">
<!ENTITY % byteOrder.attributes 
"  %id-atts;
  %localization-atts;
  outputclass  CDATA  #IMPLIED" >
<!ELEMENT byteOrder  %byteOrder.content;>
<!ATTLIST byteOrder  %byteOrder.attributes;>
  
<!--  specialization attribute declarations  -->
<!ATTLIST addressBlock  %global-atts;  class CDATA "- topic/topic reference/reference sidsc-addressBlock/addressBlock ">
<!ATTLIST addressBlockName  %global-atts;  class CDATA "- topic/title reference/title sidsc-addressBlock/addressBlockName ">
<!ATTLIST addressBlockBriefDescription  %global-atts;  class CDATA "- topic/shortdesc reference/shortdesc sidsc-addressBlock/addressBlockBriefDescription ">
<!ATTLIST addressBlockBody  %global-atts;  class CDATA "- topic/body reference/refbody sidsc-addressBlock/addressBlockBody ">
<!ATTLIST addressBlockDescription  %global-atts;  class CDATA "- topic/section reference/section sidsc-addressBlock/addressBlockDescription ">
<!ATTLIST addressBlockProperties  %global-atts;  class CDATA "- topic/simpletable dataTableDomain/dataTable sidsc-addressBlock/addressBlockProperties ">
<!ATTLIST addressBlockPropset  %global-atts;  class CDATA "- topic/strow dataTableDomain/dataRow sidsc-addressBlock/addressBlockPropset ">
<!ATTLIST baseAddress  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-addressBlock/baseAddress ">
<!ATTLIST range  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-addressBlock/range ">
<!ATTLIST width  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-addressBlock/width ">
<!ATTLIST byteOrder  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-addressBlock/byteOrder ">
<!-- end sidsc-addressBlock.mod -->