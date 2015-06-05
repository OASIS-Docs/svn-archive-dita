<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:xs="http://www.w3.org/2001/XMLSchema"
  exclude-result-prefixes="xs" version="2.0">

  <xsl:output method="xml" indent="yes"/>

  <xsl:template match="/">
    <!-- args.oasis.coverpage.filenam -->
    <args>
      <oasis>
        <!-- Will be available as ant property args.oasis.bookmeta.version -->
        <bookmeta>
          <version>
            <xsl:value-of
              select="
                /*[contains(@class, ' bookmap/bookmap ')]
                /*[contains(@class, ' bookmap/bookmeta')]
                /*[contains(@class, ' topic/prodinfo ')]
                /*[contains(@class, ' topic/vrmlist ')]
                /*[contains(@class, ' topic/vrm ')]/@version"
            />
          </version>
        <!-- Will be available as ant property args.oasis.bookmeta.scope -->
          <scope>
            <xsl:value-of
              select="
                /*[contains(@class, ' bookmap/bookmap ')]
                /*[contains(@class, ' bookmap/booktitle')]
                /*[contains(@class, ' bookmap/booktitlealt ')][matches(@outputclass, 'specificationScope')]"
            /></scope>
        </bookmeta>
      </oasis>
    </args>
  </xsl:template>
</xsl:stylesheet>
