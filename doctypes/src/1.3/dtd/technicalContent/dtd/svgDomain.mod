<?xml version="1.0" encoding="UTF-8"?>
<!--                                                               -->
<!-- =============================================================  -->
<!-- DITA SVG Domain                                               -->
<!-- =============================================================  -->
<!--                                                               -->

<!-- ============================================================= -->
<!--                   ELEMENT NAME ENTITIES                       -->
<!-- ============================================================= -->

<!ENTITY % svg-container
                       "svg-container"                               >
<!ENTITY % svgref      "svgref"                                      >

<!ENTITY % svg11-ditadriver
   SYSTEM "svg/svg11-ditadriver.dtd"
>%svg11-ditadriver;

<!-- ============================================================= -->
<!--                    ELEMENT DECLARATIONS                       -->
<!-- ============================================================= -->

<!ENTITY % svg-container.attributes
              "%univ-atts;
               outputclass
                          CDATA
                                    #IMPLIED"
>
<!--                    LONG NAME: SVG container                   -->
<!ENTITY % svg-container.content
                       "(svg:svg |
                         %svgref; |
                         %data; |
                         %data-about;)*"
>
<!ENTITY % svg-container.attributes
              "%univ-atts;
               outputclass
                          CDATA
                                    #IMPLIED"
>
<!ELEMENT  svg-container %svg-container.content;>
<!ATTLIST  svg-container %svg-container.attributes;>


<!ENTITY % svgref.attributes
              "href
                          CDATA
                                    #IMPLIED
               keyref
                          CDATA
                                    #IMPLIED
               format
                          CDATA
                                    'svg'
               %univ-atts;
               outputclass
                          CDATA
                                    #IMPLIED"
>
<!--                    LONG NAME: SVG element reference           -->
<!ENTITY % svgref.content
                       "EMPTY"
>
<!ENTITY % svgref.attributes
              "href
                          CDATA
                                    #IMPLIED
               keyref
                          CDATA
                                    #IMPLIED
               format
                          CDATA
                                    'svg'
               %univ-atts;
               outputclass
                          CDATA
                                    #IMPLIED"
>
<!ELEMENT  svgref %svgref.content;>
<!ATTLIST  svgref %svgref.attributes;>



<!-- ============================================================= -->
<!--             SPECIALIZATION ATTRIBUTE DECLARATIONS             -->
<!-- ============================================================= -->
  
<!ATTLIST  svg-container %global-atts;  class CDATA "+ topic/foreign svg-d/svg-container ">
<!ATTLIST  svgref       %global-atts;  class CDATA "+ topic/xref svg-d/svgref ">

<!-- ================== DITA SVG Domain ==================== -->
 