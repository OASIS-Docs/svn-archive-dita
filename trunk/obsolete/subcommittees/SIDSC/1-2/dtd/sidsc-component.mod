<!--  
SIDSC Component elements
Copyright OASIS 2009-2010
Author: Seth Park
 
 v1.2.00 (DITA 1.2, shell version 00)

PUBLIC "-//OASIS//ELEMENTS DITA SIDSC Component//EN"
Delivered as file "sidsc-component.mod"
-->
<!--  architecture entities  -->
<!ENTITY % DITAArchNSPrefix "ditaarch">
<!ENTITY % arch-atts 
  "xmlns:%DITAArchNSPrefix;  CDATA #FIXED 'http://dita.oasis-open.org/architecture/2005/'
  %DITAArchNSPrefix;:DITAArchVersion CDATA '1.2' " >

<!-- element name entities -->
 <!ENTITY % sidsc-component  "sidsc-component" >
 <!ENTITY % componentName  "componentName">
 <!ENTITY % componentBriefDescription  "componentBriefDescription" >
 <!ENTITY % componentBody  "componentBody" >
 <!ENTITY % componentDescription  "componentDescription" >
 <!ENTITY % unitAddress  "unitAddress" >
 <!ENTITY % componentInstanceVariables  "componentInstanceVariables"  >
 <!ENTITY % componentData  "componentData" >
 <!ENTITY % componentDataKey  "componentDataKey">
 <!ENTITY % componentDataValue  "componentDataValue"  >  
 <!ENTITY % instanceParameters  "instanceParameters"  >

<!-- domains attribute override -->
<!ENTITY included-domains "" >

<!-- element decl. -->
<!-- LONG NAME: sidsc-component      -->
<!ENTITY % sidsc-component.content 
"((%componentName;),(%data;)*,(%componentBriefDescription;), (%componentBody;), (%sidsc-memoryMap-info-types;)*)">
<!ENTITY % sidsc-component.attributes 
' id  ID  #REQUIRED
  conref  CDATA  #IMPLIED
  %select-atts;
  %localization-atts;
  %arch-atts;
  outputclass CDATA  #IMPLIED
  domains  CDATA  "&included-domains;" '>
<!ELEMENT sidsc-component  %sidsc-component.content;>
<!ATTLIST sidsc-component  %sidsc-component.attributes;>

<!-- LONG NAME: componentName      -->
<!ENTITY % componentName.content "(%title.cnt;)*">
<!ENTITY % componentName.attributes 
"  %id-atts;
  %localization-atts;
  outputclass  CDATA  #IMPLIED" >
<!ELEMENT componentName  %componentName.content;>
<!ATTLIST componentName  %componentName.attributes;>

<!-- LONG NAME: componentBriefDescription      -->
<!ENTITY % componentBriefDescription.content "(%title.cnt;)*">
<!ENTITY % componentBriefDescription.attributes 
"  %univ-atts;
  outputclass CDATA #IMPLIED" >
<!ELEMENT componentBriefDescription  %componentBriefDescription.content;>
<!ATTLIST componentBriefDescription  %componentBriefDescription.attributes;>

<!-- LONG NAME: componentBody      -->
<!ENTITY % componentBody.content 
"((%body.cnt;)*, (%componentDescription;), (%unitAddress;)?,(%componentInstanceVariables;)?)">
<!ENTITY % componentBody.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA #IMPLIED" >
<!ELEMENT componentBody  %componentBody.content;>
<!ATTLIST componentBody  %componentBody.attributes;>

<!-- LONG NAME: componentDescription      -->
<!ENTITY % componentDescription.content "(%section.notitle.cnt;)*">
<!ENTITY % componentDescription.attributes 
"  %id-atts;
  %localization-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT componentDescription  %componentDescription.content;>
<!ATTLIST componentDescription  %componentDescription.attributes;>

<!-- LONG NAME: unitAddress      -->
<!ENTITY % unitAddress.content "(#PCDATA)">
<!ENTITY % unitAddress.attributes 
"  %id-atts;
  %localization-atts;
  outputclass  CDATA  #IMPLIED " >
<!ELEMENT unitAddress  %unitAddress.content;>
<!ATTLIST unitAddress  %unitAddress.attributes;>

<!-- LONG NAME: componentInstanceVariables      -->
<!ENTITY % componentInstanceVariables.content "((%componentData;)*)">
<!ENTITY % componentInstanceVariables.attributes 
"  spectitle  CDATA  #IMPLIED
  %univ-atts;
  outputclass CDATA #IMPLIED" >
<!ELEMENT componentInstanceVariables  %componentInstanceVariables.content;>
<!ATTLIST componentInstanceVariables  %componentInstanceVariables.attributes;>

<!-- LONG NAME: componentData      -->
<!ENTITY % componentData.content 
"((((%componentDataKey;),(%componentDataValue;)) | (%instanceParameters;)))*">
<!ENTITY % componentData.attributes 
" %univ-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT componentData  %componentData.content;>
<!ATTLIST componentData  %componentData.attributes;>

<!-- LONG NAME: componentDataKey      -->
<!ENTITY % componentDataKey.content "(%term.cnt;)*">
<!ENTITY % componentDataKey.attributes 
"  %univ-atts;
  outputclass  CDATA #IMPLIED" >
<!ELEMENT componentDataKey  %componentDataKey.content;>
<!ATTLIST componentDataKey  %componentDataKey.attributes;>

<!-- LONG NAME: componentDataValue      -->
<!ENTITY % componentDataValue.content "(%defn.cnt;)*">
<!ENTITY % componentDataValue.attributes 
"  %univ-atts;
  outputclass CDATA  #IMPLIED" >
<!ELEMENT componentDataValue  %componentDataValue.content;>
<!ATTLIST componentDataValue  %componentDataValue.attributes;>

<!-- LONG NAME: instanceParameters      -->
<!ENTITY % instanceParameters.content "((%ph;)*)">
<!ENTITY % instanceParameters.attributes 
"  %univ-atts;
  outputclass CDATA #IMPLIED" >
<!ELEMENT instanceParameters  %instanceParameters.content;>
<!ATTLIST instanceParameters  %instanceParameters.attributes;>

<!--  specialization attribute declarations  -->
<!ATTLIST sidsc-component  %global-atts;  class CDATA "- topic/topic reference/reference sidsc-component/sidsc-component ">
<!ATTLIST componentName  %global-atts;  class CDATA "- topic/title reference/title sidsc-component/componentName ">
<!ATTLIST componentBriefDescription  %global-atts;  class CDATA "- topic/shortdesc reference/shortdesc sidsc-component/componentBriefDescription ">
<!ATTLIST componentBody  %global-atts;  class CDATA "- topic/body reference/refbody sidsc-component/componentBody ">
<!ATTLIST componentDescription  %global-atts;  class CDATA "- topic/section reference/section sidsc-component/componentDescription ">
<!ATTLIST unitAddress  %global-atts;  class CDATA "- topic/p reference/p sidsc-component/unitAddress ">
<!ATTLIST componentInstanceVariables  %global-atts; class CDATA "- topic/simpletable dataTableDomain/dataTable/componentInstanceVariables ">
<!ATTLIST componentData  %global-atts; class CDATA "- topic/strow dataTableDomain/dataRow sidsc-component/componentData ">
<!ATTLIST componentDataKey  %global-atts; class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-component/componentDataKey ">
<!ATTLIST componentDataValue  %global-atts; class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-component/componentDataValue ">
<!ATTLIST instanceParameters  %global-atts; class CDATA "- topic/stentry dataTableDomain/dataEntry sidsc-component/instanceParameters ">
<!-- end sidsc-component.mod -->