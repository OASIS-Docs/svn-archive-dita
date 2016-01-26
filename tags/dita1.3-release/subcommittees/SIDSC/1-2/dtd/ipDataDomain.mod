<!--  
SIDSC IP Data Domain
Copyright OASIS 2010
Author: Seth Park
 v1.2.00 (DITA 1.2, specialization version 00)
 
Delivered as file "ipDataDomain.mod"
-->
<!-- element name entities -->
<!ENTITY % ip-data   "ip-data"  >
<!ENTITY % ip-name "ip-name" >
<!ENTITY % ip-system-name  "ip-system-name"  >
<!ENTITY % ip-system-uid  "ip-system-uid" >
<!ENTITY % technology   "technology" >
<!ENTITY % ip-version "ip-version" >

<!-- element declarations -->

<!-- LONG NAME: ip-data      -->
<!ENTITY % ip-data.content "(
(%ip-name;) |
(%ip-system-name;) |
(%ip-system-uid;) |
(%technology;) |
(%ip-version;))*">
<!ENTITY % ip-data.attributes "%univ-atts; " >
<!ELEMENT ip-data  %ip-data.content;>
<!ATTLIST ip-data  %ip-data.attributes;>

<!-- LONG NAME: ip-name      -->
<!ENTITY % ip-name.content " (#PCDATA)">
<!ENTITY % ip-name.attributes "%univ-atts;" >
<!ELEMENT ip-name  %ip-name.content;>
<!ATTLIST ip-name  %ip-name.attributes;>

<!-- LONG NAME: ip-system-name      -->
<!ENTITY % ip-system-name.content "(#PCDATA)">
<!ENTITY % ip-system-name.attributes "%univ-atts;" >
<!ELEMENT ip-system-name  %ip-system-name.content;>
<!ATTLIST ip-system-name  %ip-system-name.attributes;>

<!-- LONG NAME: ip-system-uid      -->
<!ENTITY % ip-system-uid.content "(#PCDATA)">
<!ENTITY % ip-system-uid.attributes "%univ-atts;" >
<!ELEMENT ip-system-uid  %ip-system-uid.content;>
<!ATTLIST ip-system-uid  %ip-system-uid.attributes;>

<!-- LONG NAME: technology      -->
<!ENTITY % technology.content "(#PCDATA)">
<!ENTITY % technology.attributes "%univ-atts;" >
<!ELEMENT technology  %technology.content;>
<!ATTLIST technology  %technology.attributes;>

<!-- LONG NAME: ip-version      -->
<!ENTITY % ip-version.content "(#PCDATA)">
<!ENTITY % ip-version.attributes "%univ-atts;" >
<!ELEMENT ip-version  %ip-version.content;>
<!ATTLIST ip-version  %ip-version.attributes;>

<!--        specialization attribute declarations   -->
<!ATTLIST ip-data   %global-atts; class CDATA "- topic/data  ipDataDomain/ip-data ">
<!ATTLIST ip-name   %global-atts; class CDATA "- topic/data  ipDataDomain/ip-name ">
<!ATTLIST ip-system-name   %global-atts; class CDATA "- topic/data ipDataDomain/ip-system-name ">
<!ATTLIST ip-system-uid  %global-atts; class CDATA "- topic/data ipDataDomain/ip-system-name ">
<!ATTLIST technology   %global-atts; class CDATA "- topic/data ipDataDomain/technology ">
<!ATTLIST ip-version   %global-atts; class CDATA "- topic/data ipDataDomain/ip-version ">
 <!-- end ipDataDomain.mod -->