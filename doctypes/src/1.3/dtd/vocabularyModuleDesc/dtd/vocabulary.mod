<?xml version="1.0" encoding="UTF-8"?>
<!-- =============================================================  -->
<!--                     HEADER                                      -->
<!--  =============================================================  -->
<!--   MODULE:    DITA Module Description                              -->
<!--   VERSION:   1.3                                                -->
<!--   DATE:      September 2013                                      -->
<!--                                                                 -->
<!--  =============================================================  -->
<!--  =============================================================  -->
<!--  SYSTEM:     Darwin Information Typing Architecture (DITA)      -->
<!--                                                                 -->
<!--  PURPOSE:    Defines markup that must occur at the start of a -->
<!--              DITA RelaxNG XML-syntax vocabulary module,       -->
<!--              constraint module, or document type shell. Provides -->
<!--              both documentation and essentially metadata required -->
<!--              by processes that generate versions of the module -->
<!--              or shell in other schema syntaxes (DTD, XSD, etc.) -->
<!--                                                               -->
<!--              Note that this schema does define a DITA topic type, -->
<!--              however, it is in a namespace, which is not      -->
<!--              strictly conforming per the DITA 1.x spec (DITA  -->
<!--              has no way to handle specialized elements that are -->
<!--              in a namespace because of limitations in the @class -->
<!--              value syntax). RelaxNG requires that foreign     -->
<!--              elements be in a namespace.                      -->
<!--                                                               -->
<!--              However, as long as the tags used for the header -->
<!--              markup do not have a prefix, the header can      -->
<!--              be processed as a non-namespaced document by simply -->
<!--              omitting the default namespace declaration on    -->
<!--              the root <moduleDesc> element.                   -->
<!--                                                               -->
<!--              RNG documents can refer to this schema using this -->
<!--              processing instruction:                          -->
<!--                                                               -->
<!--                                                                 -->
<!--  ORIGINAL CREATION DATE:                                        -->
<!--              September, 2013                                         -->
<!--                                                                 -->
<!--              (C) Copyright OASIS Open 2013                    -->
<!--              All Rights Reserved.                               -->
<!--                                                                 -->
<!--  =============================================================       -->
<!--                                                               -->

<!-- ============================================================= -->
<!--                   ELEMENT NAME ENTITIES                       -->
<!-- ============================================================= -->

<!ENTITY % dita:moduleDesc
                       "dita:moduleDesc"                             >
<!ENTITY % dita:moduleTitle
                       "dita:moduleTitle"                            >
<!ENTITY % dita:headerComment
                       "dita:headerComment"                          >
<!ENTITY % dita:moduleMetadata
                       "dita:moduleMetadata"                         >
<!ENTITY % dita:moduleType
                       "dita:moduleType"                             >
<!ENTITY % dita:moduleShortName
                       "dita:moduleShortName"                        >
<!ENTITY % dita:modulePublicIds
                       "dita:modulePublicIds"                        >
<!ENTITY % dita:shellPublicIds
                       "dita:shellPublicIds"                         >
<!ENTITY % dita:domainsContribution
                       "dita:domainsContribution"                    >
<!ENTITY % dita:dtdMod "dita:dtdMod"                                 >
<!ENTITY % dita:dtdEnt "dita:dtdEnt"                                 >
<!ENTITY % dita:dtdShell
                       "dita:dtdShell"                               >
<!ENTITY % dita:rncMod "dita:rncMod"                                 >
<!ENTITY % dita:rncShell
                       "dita:rncShell"                               >
<!ENTITY % dita:rngMod "dita:rngMod"                                 >
<!ENTITY % dita:rngShell
                       "dita:rngShell"                               >
<!ENTITY % dita:xsdMod "dita:xsdMod"                                 >
<!ENTITY % dita:xsdGrp "dita:xsdGrp"                                 >
<!ENTITY % dita:xsdShell
                       "dita:xsdShell"                               >

<!-- ============================================================= -->
<!--                    ELEMENT DECLARATIONS                       -->
<!-- ============================================================= -->

<!ENTITY % moduleDesc-info-types
              "no-topic-nesting"
>
<!ENTITY % moduleDesc.attributes
              ""
>
<!--                    LONG NAME: Module Description              -->
<!ENTITY % moduleDesc.content
                       "(%moduleTitle;,
                         %headerComment;,
                         %moduleMetadata;)"
>
<!ELEMENT  dita:moduleDesc %moduleDesc.content;>


<!ENTITY % moduleDesc.attlist
              "%moduleDesc.attributes;
               %arch-atts;
               domains
                          CDATA
                                    '(topic moduleDesc)'"
>
<!ENTITY % moduleTitle.attributes
              ""
>
<!--                    LONG NAME: Module Title                    -->
<!ENTITY % moduleTitle.content
                       "#PCDATA"
>
<!ELEMENT  dita:moduleTitle %moduleTitle.content;>


<!ENTITY % headerComment.attributes
              "xml:space
                          CDATA
                                    'preserve'"
>
<!--                    LONG NAME: Header Comment                  -->
<!ENTITY % headerComment.content
                       "#PCDATA"
>
<!ELEMENT  dita:headerComment %headerComment.content;>


<!ENTITY % moduleMetadata.attributes
              ""
>
<!--                    LONG NAME: Module Metadata                 -->
<!ENTITY % moduleMetadata.content
                       "(%moduleType;,
                         %moduleShortName;,
                         ((%modulePublicIds;,
                           %domainsContribution;) |
                          %shellPublicIds;))"
>
<!ELEMENT  dita:moduleMetadata %moduleMetadata.content;>


<!ENTITY % moduleType.attributes
              "name
                          CDATA
                                    'moduleType'"
>
<!--                    LONG NAME: Module type indicator           -->
<!ENTITY % moduleType.content
                       "(attributedomain |
                         base |
                         constraint |
                         elementdomain |
                         map |
                         mapshell |
                         topic |
                         topicshell)"
>
<!ELEMENT  dita:moduleType %moduleType.content;>


<!ENTITY % moduleShortName.attributes
              "name
                          CDATA
                                    'moduleShortName'"
>
<!--                    LONG NAME: Module Short Name               -->
<!ENTITY % moduleShortName.content
                       "#PCDATA"
>
<!ELEMENT  dita:moduleShortName %moduleShortName.content;>


<!ENTITY % modulePublicIds.attributes
              ""
>
<!--                    LONG NAME: Module and Shell Public IDs     -->
<!ENTITY % modulePublicIds.content
                       "((%dtdMod;)+ |
                         (%dtdEnt;)* |
                         (%rncMod;)+ |
                         (%rngMod;)+ |
                         (%xsdMod;)+ |
                         (%xsdGrp;)*)*"
>
<!ELEMENT  dita:modulePublicIds %modulePublicIds.content;>


<!ENTITY % shellPublicIds.attributes
              ""
>
<!--                    LONG NAME: Shell Public IDs                -->
<!ENTITY % shellPublicIds.content
                       "(%dtdShell; |
                         %rncShell; |
                         %rngShell; |
                         %xsdShell;)*"
>
<!ELEMENT  dita:shellPublicIds %shellPublicIds.content;>


<!ENTITY % domainsContribution.attributes
              ""
>
<!--                    LONG NAME: Domains attribute contribution  -->
<!ENTITY % domainsContribution.content
                       "#PCDATA"
>
<!ELEMENT  dita:domainsContribution %domainsContribution.content;>


<!ENTITY % dtdMod.attributes
              ""
>
<!--                    LONG NAME: DTD module file public ID       -->
<!ENTITY % dtdMod.content
                       "#PCDATA"
>
<!ELEMENT  dita:dtdMod %dtdMod.content;>


<!ENTITY % dtdEnt.attributes
              ""
>
<!--                    LONG NAME: DTD entity file public ID       -->
<!ENTITY % dtdEnt.content
                       "#PCDATA"
>
<!ELEMENT  dita:dtdEnt %dtdEnt.content;>


<!ENTITY % dtdShell.attributes
              ""
>
<!--                    LONG NAME: DTD shell public ID             -->
<!ENTITY % dtdShell.content
                       "#PCDATA"
>
<!ELEMENT  dita:dtdShell %dtdShell.content;>


<!ENTITY % rncMod.attributes
              ""
>
<!--                    LONG NAME: RNC module public ID            -->
<!ENTITY % rncMod.content
                       "#PCDATA"
>
<!ELEMENT  dita:rncMod %rncMod.content;>


<!ENTITY % rncShell.attributes
              ""
>
<!--                    LONG NAME: RNC shell public ID             -->
<!ENTITY % rncShell.content
                       "#PCDATA"
>
<!ELEMENT  dita:rncShell %rncShell.content;>


<!ENTITY % rngMod.attributes
              ""
>
<!--                    LONG NAME: RNG module public ID            -->
<!ENTITY % rngMod.content
                       "#PCDATA"
>
<!ELEMENT  dita:rngMod %rngMod.content;>


<!ENTITY % rngShell.attributes
              ""
>
<!--                    LONG NAME: RNG shell public ID             -->
<!ENTITY % rngShell.content
                       "#PCDATA"
>
<!ELEMENT  dita:rngShell %rngShell.content;>


<!ENTITY % xsdMod.attributes
              ""
>
<!--                    LONG NAME: XSD module public ID            -->
<!ENTITY % xsdMod.content
                       "#PCDATA"
>
<!ELEMENT  dita:xsdMod %xsdMod.content;>


<!ENTITY % xsdGrp.attributes
              ""
>
<!--                    LONG NAME: XSD group public ID             -->
<!ENTITY % xsdGrp.content
                       "#PCDATA"
>
<!ELEMENT  dita:xsdGrp %xsdGrp.content;>


<!ENTITY % xsdShell.attributes
              ""
>
<!--                    LONG NAME: XSD shell public ID             -->
<!ENTITY % xsdShell.content
                       "#PCDATA"
>
<!ELEMENT  dita:xsdShell %xsdShell.content;>



<!-- ============================================================= -->
<!--             SPECIALIZATION ATTRIBUTE DECLARATIONS             -->
<!-- ============================================================= -->
  
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/topic moduleDesc/moduleDesc ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/title moduleDesc/moduleTitle ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/shortdesc moduleDesc/headerComment ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/prolog moduleDesc/moduleMetadata ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/data moduleDesc/moduleType ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/data moduleDesc/moduleShortName ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/data moduleDesc/modulePublicIds ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/data moduleDesc/shellPublicIds ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/data moduleDesc/domainsContribution ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/data moduleDesc/dtdMod ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/data moduleDesc/dtdEnt ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/data moduleDesc/dtdShell ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/data moduleDesc/rncMod ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/data moduleDesc/rncShell ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/data moduleDesc/rngMod ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/data moduleDesc/rngShell ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/data moduleDesc/xsdMod ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/data moduleDesc/xsdGrp ">
<!ATTLIST  {unknown}    %global-atts;  class CDATA "- topic/data moduleDesc/xsdShell ">

<!-- ================== DITA Module Description Module ==================== -->
 