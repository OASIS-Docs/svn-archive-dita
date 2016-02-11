<!--  
SIDSC Domain elements
Copyright OASIS 2009-2010
Author: Seth Park
 
 v1.2.00 (DITA 1.2, version 00)
 
 PUBLIC "-//OASIS//ENTITIES DITA SIDSC Domain//EN"
Delivered as file "sidscDomain.mod"
-->
<!-- element name entities -->
<!ENTITY % active-low   "active-low"  >
<!ENTITY % unitQualifier  "unitQualifier" >
<!ENTITY % namePattern  "namePattern" >
<!ENTITY % instancesNumber "instancesNumber" >
<!ENTITY % instanceOffsets "instanceOffsets" >

<!-- domains attribute override -->
<!ENTITY included-domains ""   >

<!-- element declarations -->
<!-- LONG NAME: active-low      -->
<!ENTITY % active-low.content "(#PCDATA)">
<!ENTITY % active-low.attributes 
"   keyref  CDATA     #IMPLIED
   %univ-atts;      
   outputclass  CDATA #IMPLIED" >
<!ELEMENT active-low  %active-low.content;>
<!ATTLIST active-low  %active-low.attributes;>

<!-- LONG NAME: instancesNumber      -->
<!ENTITY % instancesNumber.content "(%term.cnt;)*">
<!ENTITY % instancesNumber.attributes 
"   keyref   CDATA     #IMPLIED
   %univ-atts;
   outputclass  CDATA #IMPLIED " >
<!ELEMENT instancesNumber  %instancesNumber.content;>
<!ATTLIST instancesNumber  %instancesNumber.attributes;>

<!-- LONG NAME: unitQualifier      -->
<!ENTITY % unitQualifier.content "(%defn.cnt;)*">
<!ENTITY % unitQualifier.attributes 
"   %univ-atts;
   outputclass  CDATA #IMPLIED" >
<!ELEMENT unitQualifier  %unitQualifier.content;>
<!ATTLIST unitQualifier  %unitQualifier.attributes;>
 
 <!-- LONG NAME: namePattern      -->
<!ENTITY % namePattern.content "(%defn.cnt;)* ">
<!ENTITY % namePattern.attributes 
"   %univ-atts;
   outputclass  CDATA #IMPLIED " >
<!ELEMENT namePattern  %namePattern.content;>
<!ATTLIST namePattern  %namePattern.attributes;>

<!-- LONG NAME: instanceOffsets      -->
<!ENTITY % instanceOffsets.content "(%defn.cnt;)* ">
<!ENTITY % instanceOffsets.attributes 
"   %univ-atts;
   outputclass  CDATA #IMPLIED" >
<!ELEMENT instanceOffsets  %instanceOffsets.content;>
<!ATTLIST instanceOffsets  %instanceOffsets.attributes;>


<!--  specialization attribute declarations   -->
 <!ATTLIST active-low   %global-atts;  class CDATA "+ topic/ph sidscDomain-d/active-low ">
<!ATTLIST unitQualifier   %global-atts; class CDATA "+  topic/ph sidscDomain-d/unitQualifier ">
<!ATTLIST namePattern   %global-atts; class CDATA "+  topic/ph sidscDomain-d/namePattern ">
<!ATTLIST instancesNumber   %global-atts; class CDATA "+  topic/ph sidscDomain-d/instancesNumber ">
<!ATTLIST instanceOffsets   %global-atts; class CDATA "+  topic/ph sidscDomain-d/instanceOffsets ">
<!-- end sidscDomain.mod -->