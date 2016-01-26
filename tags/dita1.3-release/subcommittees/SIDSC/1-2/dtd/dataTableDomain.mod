<!--  
SIDSC Data Table Domain
Copyright OASIS 2009-2010
Author: Seth Park
 
 PUBLIC "-//OASIS//ELEMENTS DITA SIDSC Data Table Domain//EN" 
Delivered as file "dataTableDomain.mod"
-->
<!-- domain-specific entities (element groups) -->
<!ENTITY % dataEntry.basetypes "%ph; | %xref; | %fn;">

<!-- element name entities -->
<!ENTITY % dataTable  "dataTable"  >
<!ENTITY % dataRow  "dataRow "  >
<!ENTITY % dataEntry  "dataEntry"  >
<!ENTITY % dataPhrase  "dataPhrase" >
<!ENTITY % dataGroup  "dataGroup"  >
<!ENTITY % dataInstance  "dataInstance"  >
<!ENTITY % dataInstanceValue  "dataInstanceValue"  >
<!ENTITY % dataInstanceMeaning  "dataInstanceMeaning" >

<!-- element declarations -->
<!-- LONG NAME: dataTable  -->
<!ENTITY % dataTable.content "(%dataRow;)+">
<!ENTITY % dataTable.attributes 
"  relcolwidth CDATA #IMPLIED
  keycol NMTOKEN #IMPLIED
  refcols NMTOKENS #IMPLIED
  %display-atts;
  %univ-atts;
  spectitle CDATA #IMPLIED
  outputclass CDATA #IMPLIED " >
<!ELEMENT dataTable  %dataTable.content;>
<!ATTLIST dataTable  %dataTable.attributes;>

<!-- LONG NAME: dataRow  -->
<!ENTITY % dataRow.content "(%dataEntry;)">
<!ENTITY % dataRow.attributes "%univ-atts;" >
<!ELEMENT dataRow  %dataRow.content;>
<!ATTLIST dataRow  %dataRow.attributes;>

<!-- LONG NAME: dataEntry  -->
<!ENTITY % dataEntry.content " (#PCDATA | %dataPhrase; | %dataGroup; | %dataEntry.basetypes;)*">
<!ENTITY % dataEntry.attributes 
"%univ-atts; 
specentry CDATA #IMPLIED" >
<!ELEMENT dataEntry  %dataEntry.content;>
<!ATTLIST dataEntry  %dataEntry.attributes;>

<!-- LONG NAME: dataGroup  -->
<!ENTITY % dataGroup.content "(%dataInstance;)">
<!ENTITY % dataGroup.attributes "%univ-atts; " >
<!ELEMENT dataGroup  %dataGroup.content;>
<!ATTLIST dataGroup  %dataGroup.attributes;>

<!-- LONG NAME: dataInstance  -->
<!ENTITY % dataInstance.content "(%dataInstanceValue;, %dataInstanceMeaning;)+">
<!ENTITY % dataInstance.attributes "%univ-atts;" >
<!ELEMENT dataInstance  %dataInstance.content;>
<!ATTLIST dataInstance  %dataInstance.attributes;>

<!-- LONG NAME: dataInstanceValue  -->
<!ENTITY % dataInstanceValue.content "(#PCDATA) ">
<!ENTITY % dataInstanceValue.attributes "%univ-atts;" >
<!ELEMENT dataInstanceValue  %dataInstanceValue.content;>
<!ATTLIST dataInstanceValue  %dataInstanceValue.attributes;>

<!-- LONG NAME: dataInstanceMeaning  -->
<!ENTITY % dataInstanceMeaning.content "(#PCDATA) ">
<!ENTITY % dataInstanceMeaning.attributes "%univ-atts;" >
<!ELEMENT dataInstanceMeaning  %dataInstanceMeaning.content;>
<!ATTLIST dataInstanceMeaning  %dataInstanceMeaning.attributes;>

<!--  specialization attribute declarations  -->
<!ATTLIST dataTable  %global-atts; class CDATA "- topic/simpletable  dataTableDomain/dataTable ">
<!ATTLIST dataRow  %global-atts; class CDATA "- topic/strow dataTableDomain/dataRow ">
<!ATTLIST dataEntry  %global-atts; class CDATA "- topic/stentry dataTableDomain/dataEntry ">
<!ATTLIST dataPhrase  %global-atts; class CDATA "- topic/ph dataTableDomain/dataPhrase ">
<!ATTLIST dataGroup  %global-atts; class CDATA "- topic/dl dataTableDomain/dataGroup ">
<!ATTLIST dataInstance  %global-atts; class CDATA "- topic/dlentry dataTableDomain/dataInstance ">
<!ATTLIST dataInstanceValue  %global-atts; class CDATA "- topic/dt dataTableDomain/dataInstanceValue ">
<!ATTLIST dataInstanceMeaning  %global-atts; class CDATA "- topic/dd dataTableDomain/dataInstanceMeaning ">
<!--  end dataTableDomain.mod  -->