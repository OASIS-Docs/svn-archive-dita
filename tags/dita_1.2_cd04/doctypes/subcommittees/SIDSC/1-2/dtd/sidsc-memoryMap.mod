<!--  
SIDSC Memory Map
Copyright OASIS 2009-2010
Author: Seth Park
 
 v1.2.00 (DITA 1.2, version 00)

PUBLIC "-//OASIS//ELEMENTS DITA SIDSC Memory Map//EN"
Delivered as file "sidsc-memoryMap.mod"
-->
<!--  architecture entities  -->
<!ENTITY % DITAArchNSPrefix "ditaarch">
<!ENTITY % arch-atts 
  "xmlns:%DITAArchNSPrefix;  CDATA #FIXED 'http://dita.oasis-open.org/architecture/2005/'
  %DITAArchNSPrefix;:DITAArchVersion CDATA '1.2' " >
  
<!-- element name entities -->
 <!ENTITY % memoryMap  "memoryMap" >
 <!ENTITY % memoryMapName  "memoryMapName" >
 <!ENTITY % memoryMapBody  "memoryMapBody" >
 <!ENTITY % bitsInLau  "bitsInLau" >
 <!ENTITY % memoryMapClass  "memoryMapClass" >
 
<!-- domains attribute override -->
<!ENTITY included-domains ""  >

<!-- element declarations -->
<!-- LONG NAME: memoryMap      -->
<!ENTITY % memoryMap.content 
"((%memoryMapName;),(%memoryMapBody;),(%sidsc-addressBlock-info-types;)*)">
<!ENTITY % memoryMap.attributes 
'  id  ID  #REQUIRED
  conref  CDATA  #IMPLIED
  %select-atts;
  %localization-atts;
  %arch-atts;
  outputclass CDATA  #IMPLIED
  domains  CDATA  "&included-domains;" '>
<!ELEMENT memoryMap  %memoryMap.content;>
<!ATTLIST memoryMap  %memoryMap.attributes;>

<!-- LONG NAME: memoryMapName      -->
<!ENTITY % memoryMapName.content "(%title.cnt;)*">
<!ENTITY % memoryMapName.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA #IMPLIED" >
<!ELEMENT memoryMapName  %memoryMapName.content;>
<!ATTLIST memoryMapName  %memoryMapName.attributes;>

<!-- LONG NAME: memoryMapBody      -->
<!ENTITY % memoryMapBody.content "((%bitsInLau;),(%memoryMapClass;))">
<!ENTITY % memoryMapBody.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT memoryMapBody  %memoryMapBody.content;>
<!ATTLIST memoryMapBody  %memoryMapBody.attributes;>

<!-- LONG NAME: bitsInLau      -->
<!ENTITY % bitsInLau.content "(#PCDATA)">
<!ENTITY % bitsInLau.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT bitsInLau  %bitsInLau.content;>
<!ATTLIST bitsInLau  %bitsInLau.attributes;>

<!-- LONG NAME: memoryMapClass      -->
<!ENTITY % memoryMapClass.content "(#PCDATA)">
<!ENTITY % memoryMapClass.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED " >
<!ELEMENT memoryMapClass  %memoryMapClass.content;>
<!ATTLIST memoryMapClass  %memoryMapClass.attributes;>

<!--  specialization attribute declarations  -->
<!ATTLIST memoryMap  %global-atts;  class CDATA "- topic/topic reference/reference sidsc-memoryMap/memoryMap ">
<!ATTLIST memoryMapName  %global-atts;  class CDATA "- topic/title reference/title sidsc-memoryMap/memoryMapName ">
<!ATTLIST memoryMapBody  %global-atts;  class CDATA "- topic/body reference/refbody sidsc-memoryMap/memoryMapBody ">
<!ATTLIST bitsInLau  %global-atts;  class CDATA "- topic/p reference/p sidsc-memoryMap/bitsInLau ">
<!ATTLIST memoryMapClass  %global-atts;  class CDATA "- topic/p reference/p sidsc-memoryMap/memoryMapClass ">
<!-- end sidsc-memoryMap.mod -->