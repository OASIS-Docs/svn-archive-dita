<!--  
SIDSC Bit Field
Copyright OASIS 2009-2010
Author: Seth Park
 
 v1.2.00 (DITA 1.2, version 00)
 
PUBLIC "-//OASIS//ELEMENTS DITA SIDSC Bit Field//EN"
Delivered as file "sidsc-bitField.mod"
-->
<!--  architecture entities  -->
<!ENTITY % DITAArchNSPrefix "ditaarch">
<!ENTITY % arch-atts 
  "xmlns:%DITAArchNSPrefix;  CDATA #FIXED 'http://dita.oasis-open.org/architecture/2005/'
  %DITAArchNSPrefix;:DITAArchVersion CDATA '1.2' " >
  
<!-- domain-specific entities (element groups) -->
<!ENTITY % dataEntry.basetypes "%ph; | %xref; | %fn; ">
  
<!-- element name entities -->
 <!ENTITY % bitField  "bitField"  >
 <!ENTITY % bitFieldName  "bitFieldName"  >
 <!ENTITY % bitFieldBriefDescription  "bitFieldBriefDescription"  >
 <!ENTITY % bitFieldDescription  "bitFieldDescription"  >
 <!ENTITY % bitFieldProperties  "bitFieldProperties"  >
 <!ENTITY % bitFieldPropset "bitFieldPropset" >
 <!ENTITY % bitFieldBody  "bitFieldBody"  >
 <!ENTITY % bitNumbers  "bitNumbers"  >
 <!ENTITY % bitWidth  "bitWidth"  >
 <!ENTITY % bitOffset  "bitOffset"  >
 <!ENTITY % bitFieldAccess  "bitFieldAccess"  >
 <!ENTITY % bitFieldRadix  "bitFieldRadix"  >
 <!ENTITY % bitFieldReset  "bitFieldReset"  >
 <!ENTITY % bitFieldResetValue  "bitFieldResetValue"  >
 <!ENTITY % bitFieldResetTrig  "bitFieldResetTrig"  >
 <!ENTITY % bitFieldResetValueSource  "bitFieldResetValueSource"  >
 <!ENTITY % bitFieldValues  "bitFieldValues"  >
  <!ENTITY % bitFieldValueGroup  "bitFieldValueGroup"  >
 <!ENTITY % bitFieldValue  "bitFieldValue"  >
 <!ENTITY % bitFieldValueName  "bitFieldValueName"  >
 <!ENTITY % bitFieldValueDescription  "bitFieldValueDescription"  >

<!-- domains attribute override -->
<!ENTITY included-domains ""  >

<!-- common entities -->
<!ENTITY % bf.entry.atts 
"  %univ-atts;
  specentry CDATA #IMPLIED">


<!-- LONG NAME: bitField  -->
<!ENTITY % bitField.content "((%bitFieldName;),(%bitFieldBriefDescription;), (%bitFieldBody;))">
<!ENTITY % bitField.attributes 
'  id  ID  #REQUIRED
  conref  CDATA  #IMPLIED
  %select-atts;
  %localization-atts;
  %arch-atts;
  outputclass CDATA  #IMPLIED
  domains  CDATA  "&included-domains;"'>
<!ELEMENT bitField  %bitField.content;>
<!ATTLIST bitField  %bitField.attributes;>

<!-- LONG NAME: bitFieldName  -->
<!ENTITY % bitFieldName.content "(%title.cnt;)*">
<!ENTITY % bitFieldName.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT bitFieldName  %bitFieldName.content;>
<!ATTLIST bitFieldName  %bitFieldName.attributes;>

<!-- LONG NAME: bitFieldBriefDescription  -->
<!ENTITY % bitFieldBriefDescription.content "( #PCDATA | %body.cnt;  )*">
<!ENTITY % bitFieldBriefDescription.attributes 
"  %univ-atts;
  outputclass CDATA #IMPLIED" >
<!ELEMENT bitFieldBriefDescription  %bitFieldBriefDescription.content;>
<!ATTLIST bitFieldBriefDescription  %bitFieldBriefDescription.attributes;>

<!-- LONG NAME: bitFieldBody  -->
<!ENTITY % bitFieldBody.content "((%bitFieldDescription;), (%bitFieldProperties;),(%bitFieldValues;)?)">
<!ENTITY % bitFieldBody.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT bitFieldBody  %bitFieldBody.content;>
<!ATTLIST bitFieldBody  %bitFieldBody.attributes;>

<!-- LONG NAME: bitFieldDescription  -->
<!ENTITY % bitFieldDescription.content "(%section.notitle.cnt;)*">
<!ENTITY % bitFieldDescription.attributes "  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT bitFieldDescription  %bitFieldDescription.content;>
<!ATTLIST bitFieldDescription  %bitFieldDescription.attributes;>

<!-- LONG NAME: bitFieldProperties  -->
<!ENTITY % bitFieldProperties.content "(%bitFieldPropset;)">
<!ENTITY % bitFieldProperties.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT bitFieldProperties  %bitFieldProperties.content;>
<!ATTLIST bitFieldProperties  %bitFieldProperties.attributes;>

<!-- LONG NAME: bitFieldPropset  -->
<!ENTITY % bitFieldPropset.content 
"(((%bitNumbers;)?, ((%bitWidth;), (%bitOffset;)?)),(%bitFieldAccess;)?,(%bitFieldRadix;)?,(%bitFieldReset;)*)">
<!ENTITY % bitFieldPropset.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA #IMPLIED" >
<!ELEMENT bitFieldPropset  %bitFieldPropset.content;>
<!ATTLIST bitFieldPropset  %bitFieldPropset.attributes;>

<!-- LONG NAME: bitNumbers  -->
<!ENTITY % bitNumbers.content "(#PCDATA) ">
<!ELEMENT bitNumbers  %bitNumbers.content;>
<!ATTLIST bitNumbers  %bf.entry.atts;>

<!-- LONG NAME: bitWidth  -->
<!ENTITY % bitWidth.content "(#PCDATA)">
<!ELEMENT bitWidth  %bitWidth.content;>
<!ATTLIST bitWidth  %bf.entry.atts;>

<!-- LONG NAME: bitOffset  -->
<!ENTITY % bitOffset.content "(#PCDATA) ">
<!ELEMENT bitOffset  %bitOffset.content;>
<!ATTLIST bitOffset  %bf.entry.atts;>

<!-- LONG NAME: bitFieldAccess  -->
<!ENTITY % bitFieldAccess.content "(#PCDATA) ">
<!ELEMENT bitFieldAccess  %bitFieldAccess.content;>
<!ATTLIST bitFieldAccess  %bf.entry.atts;>

<!-- LONG NAME: bitFieldRadix  -->
<!ENTITY % bitFieldRadix.content "(#PCDATA)">
<!ELEMENT bitFieldRadix  %bitFieldRadix.content;>
<!ATTLIST bitFieldRadix  %bf.entry.atts;>

<!-- LONG NAME: bitFieldReset  -->
<!ENTITY % bitFieldReset.content 
"(((%bitFieldResetValue;) | (%bitFieldResetValueSource;)),(%bitFieldResetTrig;)?)">
<!ENTITY % bitFieldReset.attributes 
"  %id-atts;
  %select-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT bitFieldReset  %bitFieldReset.content;>
<!ATTLIST bitFieldReset  %bitFieldReset.attributes;> 

<!-- LONG NAME: bitFieldResetValue  -->
<!ENTITY % bitFieldResetValue.content "(#PCDATA | %dataEntry.basetypes;)*">
<!ELEMENT bitFieldResetValue  %bitFieldResetValue.content;>
<!ATTLIST bitFieldResetValue  %bf.entry.atts;>

<!-- LONG NAME: bitFieldResetValueSource  -->
<!ENTITY % bitFieldResetValueSource.content "(#PCDATA | %ph;)*">
<!ELEMENT bitFieldResetValueSource  %bitFieldResetValueSource.content;>
<!ATTLIST bitFieldResetValueSource  %bf.entry.atts;>

<!-- LONG NAME: bitFieldResetTrig  -->
<!ENTITY % bitFieldResetTrig.content "(#PCDATA)">
<!ELEMENT bitFieldResetTrig  %bitFieldResetTrig.content;>
<!ATTLIST bitFieldResetTrig  %bf.entry.atts;>

<!-- LONG NAME: bitFieldValues  -->
<!ENTITY % bitFieldValues.content "(%bitFieldValueGroup;)+">
<!ENTITY % bitFieldValues.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT bitFieldValues  %bitFieldValues.content;>
<!ATTLIST bitFieldValues  %bitFieldValues.attributes;>
  
<!-- LONG NAME: bitFieldValueGroup  -->
<!ENTITY % bitFieldValueGroup.content 
"((%bitFieldValue;)?,(%bitFieldValueName;)?,(%bitFieldValueDescription;)?)">
<!ENTITY % bitFieldValueGroup.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT bitFieldValueGroup  %bitFieldValueGroup.content;>
<!ATTLIST bitFieldValueGroup  %bitFieldValueGroup.attributes;>
  
<!-- LONG NAME: bitFieldValue  -->
<!ENTITY % bitFieldValue.content " (#PCDATA) ">
<!ELEMENT bitFieldValue  %bitFieldValue.content;>
<!ATTLIST bitFieldValue  %bf.entry.atts;>

<!-- LONG NAME: bitFieldValueName  -->
<!ENTITY % bitFieldValueName.content "(#PCDATA)">
<!ELEMENT bitFieldValueName  %bitFieldValueName.content;>
<!ATTLIST bitFieldValueName  %bf.entry.atts;>

<!-- LONG NAME: bitFieldValueDescription  -->
<!ENTITY % bitFieldValueDescription.content "(%tblcell.cnt;)*">
<!ELEMENT bitFieldValueDescription  %bitFieldValueDescription.content;>
<!ATTLIST bitFieldValueDescription  %bf.entry.atts;>

<!--  specialization attribute declarations  -->
<!ATTLIST bitField  %global-atts;  class CDATA "- topic/topic reference/reference sidsc-bitField/bitField ">
<!ATTLIST bitFieldName  %global-atts;  class CDATA "- topic/title reference/title sidsc-bitField/bitFieldName ">
<!ATTLIST bitFieldBriefDescription  %global-atts;  class CDATA "- topic/shortdesc reference/shortdesc sidsc-bitField/bitFieldBriefDescription ">
<!ATTLIST bitFieldDescription  %global-atts;  class CDATA "- topic/section reference/section sidsc-bitField/bitFieldDescription ">
<!ATTLIST bitFieldProperties  %global-atts;  class CDATA "- topic/simpletable dataTableDomain/dataTable sidsc-bitField/bitFieldProperties ">
<!ATTLIST bitFieldPropset  %global-atts; class CDATA "- topic/strow dataTableDomain/dataRow sidsc-bitField/bitFieldPropset ">
<!ATTLIST bitFieldBody  %global-atts;  class CDATA "- topic/body reference/refbody sidsc-bitField/bitFieldBody ">
<!ATTLIST bitNumbers  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-bitField/bitNumbers ">
<!ATTLIST bitWidth  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-bitField/bitWidth ">
<!ATTLIST bitOffset  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-bitField/bitOffset ">
<!ATTLIST bitFieldAccess  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-bitField/bitFieldAccess ">
<!ATTLIST bitFieldRadix  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-bitField/bitFieldRadix ">
<!ATTLIST bitFieldReset  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-bitField/bitFieldReset ">
<!ATTLIST bitFieldResetValue  %global-atts;  class CDATA "- topic/ph dataTableDomain/dataPhrase sidsc-bitField/bitFieldResetValue ">
<!ATTLIST bitFieldResetTrig  %global-atts;  class CDATA "- topic/ph dataTableDomain/dataPhrase sidsc-bitField/bitFieldResetTrig ">
<!ATTLIST bitFieldResetValueSource  %global-atts;  class CDATA "- topic/ph dataTableDomain/dataPhrase sidsc-bitField/bitFieldResetValueSource ">
<!ATTLIST bitFieldValues  %global-atts;  class CDATA "- topic/simpletable dataTableDomain/dataTable sidsc-bitField/bitFieldValues ">
<!ATTLIST bitFieldValueGroup  %global-atts;  class CDATA "- topic/strow dataTableDomain/dataRow sidsc-bitField/bitFieldGroup ">
<!ATTLIST bitFieldValue  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-bitField/bitFieldValue ">
<!ATTLIST bitFieldValueName  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-bitField/bitFieldValueName ">
<!ATTLIST bitFieldValueDescription  %global-atts;  class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-bitField/bitFieldValueDescription ">
<!-- end sidsc-bitField.mod -->