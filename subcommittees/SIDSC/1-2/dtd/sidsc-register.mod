<!--  
SIDSC Register elements
Copyright OASIS 2009-2010
Author: Seth Park

v1.2.00 (DITA 1.2, shell version 00)

  PUBLIC "-//OASIS//ELEMENTS DITA SIDSC Register//EN"
Delivered as file "sidsc-register.mod"
-->
<!--  architecture entities  -->
<!ENTITY % DITAArchNSPrefix "ditaarch">
<!ENTITY % arch-atts 
  "xmlns:%DITAArchNSPrefix;  CDATA #FIXED 'http://dita.oasis-open.org/architecture/2005/'
  %DITAArchNSPrefix;:DITAArchVersion CDATA '1.2' " >
  
<!--  element name entities  -->
 <!ENTITY % register  "register"  >
 <!ENTITY % registerName  "registerName"  >
 <!ENTITY % registerNameMore  "registerNameMore"  >
 <!ENTITY % registerBody  "registerBody"  >
 <!ENTITY % registerNameFull  "registerNameFull"  >
 <!ENTITY % registerBitsInLau  "registerBitsInLau"  >
 <!ENTITY % registerBriefDescription  "registerBriefDescription"  >
 <!ENTITY % registerDescription  "registerDescription"  >
 <!ENTITY % registerProperties  "registerProperties"  >
 <!ENTITY % registerPropset  "registerPropset"  >
 <!ENTITY % dimension  "dimension"  >
 <!ENTITY % dimensionIncrement  "dimensionIncrement"  >
 <!ENTITY % dimensionValue  "dimensionValue"  >
 <!ENTITY % unitQualifier  "unitQualifier" >
<!ENTITY % namePattern  "namePattern" >
 <!ENTITY % addressOffset  "addressOffset"  >
 <!ENTITY % registerSize  "registerSize"  >
 <!ENTITY % registerAccess  "registerAccess"  >
 <!ENTITY % registerResetValue  "registerResetValue"  >
 <!ENTITY % bitOrder  "bitOrder"  >
 <!ENTITY % resetTrig  "resetTrig"  >

<!-- domains attribute override -->
<!ENTITY included-domains ""  >

<!-- element declarations -->
<!-- LONG NAME: register      -->
<!ENTITY % register.content 
"((%registerName;),(%registerNameMore;),(%registerBody;),(%sidsc-bitField-info-types;)*)">
<!ENTITY % register.attributes 
'  id  ID  #REQUIRED
  conref  CDATA  #IMPLIED
  %select-atts;
  %localization-atts;
  %arch-atts;
  outputclass CDATA  #IMPLIED 
  domains  CDATA  "&included-domains;"'>
<!ELEMENT register  %register.content;>
<!ATTLIST register  %register.attributes;>

<!-- LONG NAME: registerName      -->
<!ENTITY % registerName.content "(%title.cnt;)* ">
<!ENTITY % registerName.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT registerName  %registerName.content;>
<!ATTLIST registerName  %registerName.attributes;>

<!-- LONG NAME: registerNameMore      -->
<!ENTITY % registerNameMore.content "((%registerNameFull;),(%registerBriefDescription;))">
<!ENTITY % registerNameMore.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT registerNameMore  %registerNameMore.content;>
<!ATTLIST registerNameMore  %registerNameMore.attributes;>

<!-- LONG NAME: registerNameFull      -->
<!ENTITY % registerNameFull.content "(%title.cnt;)* ">
<!ENTITY % registerNameFull.attributes 
"  %univ-atts;
  outputclass 
  CDATA #IMPLIED" >
<!ELEMENT registerNameFull  %registerNameFull.content;>
<!ATTLIST registerNameFull  %registerNameFull.attributes;>

<!-- LONG NAME: registerBriefDescription      -->
<!ENTITY % registerBriefDescription.content "(%title.cnt;)*">
<!ENTITY % registerBriefDescription.attributes 
"  %univ-atts;
  outputclass 
  CDATA #IMPLIED" >
<!ELEMENT registerBriefDescription  %registerBriefDescription.content;>
<!ATTLIST registerBriefDescription  %registerBriefDescription.attributes;>

<!-- LONG NAME: registerBody      -->
<!ENTITY % registerBody.content "((%registerDescription;), (%registerProperties;))">
<!ENTITY % registerBody.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT registerBody  %registerBody.content;>
<!ATTLIST registerBody  %registerBody.attributes;>

<!-- LONG NAME: registerDescription      -->
<!ENTITY % registerDescription.content " (#PCDATA | %body.cnt;)*">
<!ENTITY % registerDescription.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT registerDescription  %registerDescription.content;>
<!ATTLIST registerDescription  %registerDescription.attributes;>

<!-- LONG NAME: registerProperties      -->
<!ENTITY % registerProperties.content "(%registerPropset;)">
<!ENTITY % registerProperties.attributes "  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT registerProperties  %registerProperties.content;>
<!ATTLIST registerProperties  %registerProperties.attributes;>

<!-- LONG NAME: registerPropset      -->
<!ENTITY % registerPropset.content 
"((%registerBitsInLau;),(%addressOffset;),(%registerSize;),(%registerAccess;)?,
(%registerResetValue;)*,(%bitOrder;),(%resetTrig;)?,(%dimension;)?)">
<!ENTITY % registerPropset.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT registerPropset  %registerPropset.content;>
<!ATTLIST registerPropset  %registerPropset.attributes;>

<!-- LONG NAME: registerBitsInLau      -->
<!ENTITY % registerBitsInLau.content "(#PCDATA | %foreign; | %ph;)*">
<!ENTITY % registerBitsInLau.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT registerBitsInLau  %registerBitsInLau.content;>
<!ATTLIST registerBitsInLau  %registerBitsInLau.attributes;>

<!-- LONG NAME: addressOffset      -->
<!ENTITY % addressOffset.content "(#PCDATA)">
<!ENTITY % addressOffset.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT addressOffset  %addressOffset.content;>
<!ATTLIST addressOffset  %addressOffset.attributes;>

<!-- LONG NAME: registerSize      -->
<!ENTITY % registerSize.content "(#PCDATA)">
<!ENTITY % registerSize.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT registerSize  %registerSize.content;>
<!ATTLIST registerSize  %registerSize.attributes;>

<!-- LONG NAME: registerAccess      -->
<!ENTITY % registerAccess.content "(#PCDATA)">
<!ENTITY % registerAccess.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT registerAccess  %registerAccess.content;>
<!ATTLIST registerAccess  %registerAccess.attributes;>

<!-- LONG NAME: registerResetValue      -->
<!ENTITY % registerResetValue.content "(#PCDATA | %xref; | %fn;)*">
<!ENTITY % registerResetValue.attributes 
"  %id-atts;
  %select-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT registerResetValue  %registerResetValue.content;>
<!ATTLIST registerResetValue  %registerResetValue.attributes;>

<!-- LONG NAME: bitOrder      -->
<!ENTITY % bitOrder.content " (#PCDATA)">
<!ENTITY % bitOrder.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED " >
<!ELEMENT bitOrder  %bitOrder.content;>
<!ATTLIST bitOrder  %bitOrder.attributes;>

<!-- LONG NAME: resetTrig      -->
<!ENTITY % resetTrig.content "(#PCDATA)">
<!ENTITY % resetTrig.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT resetTrig  %resetTrig.content;>
<!ATTLIST resetTrig  %resetTrig.attributes;>

<!-- LONG NAME: dimension      -->
<!ENTITY % dimension.content 
"((%dimensionValue;),(%dimensionIncrement;),(%unitQualifier;)?,(%namePattern;)?)">
<!ENTITY % dimension.attributes 
"  %id-atts;
  %localization-atts;
  %select-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT dimension  %dimension.content;>
<!ATTLIST dimension  %dimension.attributes;>

<!-- LONG NAME: dimensionValue      -->
<!ENTITY % dimensionValue.content "(#PCDATA)">
<!ENTITY % dimensionValue.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED " >
<!ELEMENT dimensionValue  %dimensionValue.content;>
<!ATTLIST dimensionValue  %dimensionValue.attributes;>

<!-- LONG NAME: dimensionIncrement      -->
<!ENTITY % dimensionIncrement.content "(#PCDATA)">
<!ENTITY % dimensionIncrement.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT dimensionIncrement  %dimensionIncrement.content;>
<!ATTLIST dimensionIncrement  %dimensionIncrement.attributes;>

<!--  specialization attribute declarations  -->
<!ATTLIST register  %global-atts;  class CDATA "- topic/topic reference/reference sidsc-register/register ">
<!ATTLIST registerName  %global-atts;  class CDATA "- topic/title reference/title sidsc-register/registerName ">
<!ATTLIST registerNameMore  %global-atts;  class CDATA "- topic/abstract reference/abstract sidsc-register/registerNameMore ">
<!ATTLIST registerBody  %global-atts;  class CDATA "- topic/body reference/refbody sidsc-register/registerBody ">
<!ATTLIST registerNameFull  %global-atts;  class CDATA "- topic/shortdesc reference/shortdesc sidsc-register/registerNameFull ">
<!ATTLIST registerBitsInLau  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-register/registerBitsInLau ">
<!ATTLIST registerBriefDescription  %global-atts;  class CDATA "- topic/p reference/p sidsc-register/registerBriefDescription ">
<!ATTLIST registerDescription  %global-atts;  class CDATA "- topic/section reference/section sidsc-register/registerDescription ">
<!ATTLIST registerProperties  %global-atts;  class CDATA "- topic/simpletable dataTableDomain/dataTable sidsc-register/registerProperties ">
<!ATTLIST registerPropset  %global-atts;  class CDATA "- topic/strow dataTableDomain/dataRow sidsc-register/registerPropset ">
<!ATTLIST dimension  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-register/dimension ">
<!ATTLIST dimensionIncrement  %global-atts;  class CDATA "- topic/ph dataTableDomain/dataPhrase sidsc-register/dimensionIncrement ">
<!ATTLIST dimensionValue  %global-atts;  class CDATA "- topic/ph dataTableDomain/dataPhrase sidsc-register/dimensionValue ">
<!ATTLIST addressOffset  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-register/addressOffset ">
<!ATTLIST registerSize  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-register/registerSize ">
<!ATTLIST registerAccess  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-register/registerAccess ">
<!ATTLIST registerResetValue  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-register/registerResetValue ">
<!ATTLIST bitOrder  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-register/bitOrder ">
<!ATTLIST resetTrig  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-register/resetTrig ">
<!-- end sidsc-register.mod -->