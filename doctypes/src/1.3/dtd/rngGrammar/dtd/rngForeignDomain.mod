<?xml version="1.0" encoding="UTF-8"?>
<!-- =============================================================  -->
<!-- Define the Relax NG XML syntax as a DITA foreign vocabulary   -->
<!-- =============================================================       -->

<!-- ============================================================= -->
<!--                   ELEMENT NAME ENTITIES                       -->
<!-- ============================================================= -->

<!ENTITY % rng_grammar "rng_grammar"                                 >

<!ENTITY % rngGrammar
   SYSTEM "rngGrammar.dtd"
>%rngGrammar;

<!-- ============================================================= -->
<!--                    ELEMENT DECLARATIONS                       -->
<!-- ============================================================= -->

<!ENTITY % rng_grammar.attributes
              "%univ-atts;
               outputclass
                          CDATA
                                    #IMPLIED"
>
<!--                    LONG NAME: RELAX NG grammar                -->
<!ENTITY % rng_grammar.content
                       "(rng:element rng:attribute  |
                          rng:group  |
                          rng:interleave  |
                          rng:choice  |
                          rng:optional  |
                          rng:zeroOrMore  |
                          rng:oneOrMore  |
                          rng:list  |
                          rng:mixed  |
                          rng:ref  |
                          rng:parentRef  |
                          rng:empty  |
                          rng:text  |
                          rng:value  |
                          rng:data  |
                          rng:param  |
                          rng:except  |
                          rng:notAllowed  |
                          rng:externalRef  |
                          rng:grammar  |
                          |
                         %data; |
                         %data-about;)*"
>
<!ENTITY % rng_grammar.attributes
              "%univ-atts;
               outputclass
                          CDATA
                                    #IMPLIED"
>
<!ELEMENT  rng_grammar %rng_grammar.content;>
<!ATTLIST  rng_grammar %rng_grammar.attributes;>



<!-- ============================================================= -->
<!--             SPECIALIZATION ATTRIBUTE DECLARATIONS             -->
<!-- ============================================================= -->
  
<!ATTLIST  rng_grammar  %global-atts;  class CDATA "+ topic/foreign rnggrammar-d/rng_grammar ">

<!-- ================== RelaxNG Foreign Domain ==================== -->
 