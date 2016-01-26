<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="2.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
    <xsl:output method="xml" version="1.0" encoding="utf-8" indent="no"/>
    <xsl:template match="/">
        <xsl:variable name="component-dir-name">
            <xsl:text>components</xsl:text>
        </xsl:variable>
        <xsl:variable name="design-name">
            <xsl:choose>
                <xsl:when test="/sidscregdata/sidsc-design/@ip-name">
                    <xsl:value-of select="concat(/sidscregdata/sidsc-design/@ip-name,'.ditamap')"/>
                </xsl:when>
                <xsl:otherwise>
                    <xsl:value-of select="concat(/sidscregdata/sidsc-design/@id,'.ditamap')"/>
                </xsl:otherwise>
            </xsl:choose>
        </xsl:variable>
<xsl:result-document href="{$design-name}" doctype-public="-//OASIS//DTD SIDSC Design//EN"
    doctype-system="/ssds/sw/dita-ot-dtd/OASIS&#x2010;&#x2010;DTD-SIDSC-Design&#x2010;&#x2010;EN.dtd" method="xml"
            indent="yes">
            <xsl:element name="sidsc-design">
                <xsl:attribute name="id">
                    <xsl:value-of select="/sidscregdata/sidsc-design/@id"/>
                </xsl:attribute>
                <xsl:attribute name="ip-name">
                    <xsl:value-of select="/sidscregdata/sidsc-design/@ip-name"/>
                </xsl:attribute>
                <xsl:for-each select="/sidscregdata/sidsc-component">
                    <xsl:variable name="is-original">
                        <xsl:choose>
                            <xsl:when test="./@id=//sidsc-component/@generated-from-id">
                                <xsl:text>true</xsl:text>
                            </xsl:when>
                            <xsl:otherwise>
                                <xsl:text>false</xsl:text>
                            </xsl:otherwise>
                        </xsl:choose>
                    </xsl:variable>
                    <xsl:if test="$is-original='false'">
                        <xsl:element name="component-ref">
                            <xsl:attribute name="href">
                                <xsl:value-of
                                    select="translate(concat($component-dir-name,'/',normalize-space(./componentName),'.xml'),' ','_')"
                                />
                            </xsl:attribute>
                            <xsl:attribute name="base-address">
                                <xsl:value-of select=".//unitAddress"/>
                            </xsl:attribute>
                            <xsl:attribute name="ip-name">
                                <xsl:value-of select=".//ip-name"/>
                            </xsl:attribute>
                            <xsl:attribute name="ip-version">
                                <xsl:value-of select=".//ip-version"/>
                            </xsl:attribute>
                            <xsl:attribute name="instanceOffset">
                                <xsl:value-of select=".//ip-version"/>
                            </xsl:attribute>
                            <xsl:attribute name="unitQualifier">
                                <xsl:value-of select=".//ip-version"/>
                            </xsl:attribute>
                            <xsl:attribute name="namePattern">
                                <xsl:value-of select=".//ip-version"/>
                            </xsl:attribute>
                        </xsl:element>
                    </xsl:if>
                </xsl:for-each>
            </xsl:element>
            <!--<xsl:copy-of select="/sidscregdata/sidsc-design"/>-->
        </xsl:result-document>
        <xsl:for-each select="/sidscregdata/sidsc-component">
            <xsl:variable name="component-file-name">
                <xsl:value-of
                    select="translate(concat($component-dir-name,'/',./componentName,'.xml'),' ','_')"
                />
            </xsl:variable>
            <xsl:variable name="is-original">
                <xsl:choose>
                    <xsl:when test="./@id=//sidsc-component/@generated-from-id">
                        <xsl:text>true</xsl:text>
                    </xsl:when>
                    <xsl:otherwise>
                        <xsl:text>false</xsl:text>
                    </xsl:otherwise>
                </xsl:choose>
            </xsl:variable>
            <xsl:if test="$is-original='false'">
                <xsl:result-document href="{$component-file-name}"
                    doctype-public="-//OASIS//DTD SIDSC Component//EN"
                    doctype-system="/ssds/sw/dita-ot-dtd/OASIS&#x2010;&#x2010;DTD-SIDSC-Component&#x2010;&#x2010;EN.dtd"
                    method="xml" indent="yes">
                    <xsl:comment>this register generated from <xsl:value-of
                            select="./@generated-from-id"/></xsl:comment>
                    <xsl:element name="sidsc-component">
                        <xsl:copy-of
                            select="./@*[name()!='class'][name()!='xmlns:ditaarch'][name()!='ditaarch'][name()!='domains'][name()!='xtrf'][name()!='xtrc'][name()!='generated-from-id']"/>
                        <xsl:comment>get componentName</xsl:comment>
                        <xsl:element name="componentName">
                            <xsl:copy-of
                                select="./componentName/node()|@*[name()!='class'][name()!='xtrf'][name()!='xtrc'][name()!='componentInstanceCompNameLength'][name()!='componentInstanceGenericCompName'][name()!='domains'][name()!='ditaarch:DITAArchVersion']"
                            />
                        </xsl:element>
                        <xsl:comment>get ip-name</xsl:comment>
         
                        <xsl:element name="ip-data">
                            <xsl:copy-of
                                select="./ip-data/node()|@*[name()!='class'][name()!='xtrf'][name()!='xtrc'][name()!='componentInstanceCompNameLength'][name()!='componentInstanceGenericCompName'][name()!='domains'][name()!='ditaarch:DITAArchVersion']"
                            />
                        </xsl:element>
                        
                        <xsl:comment>get componentBriefDescription</xsl:comment>
                        <xsl:element name="componentBriefDescription">
                            <xsl:copy-of
                                select="./componentBriefDescription/node()|@*[name()!='class'][name()!='xtrf'][name()!='xtrc'][name()!='componentInstanceCompNameLength'][name()!='componentInstanceGenericCompName'][name()!='domains'][name()!='ditaarch:DITAArchVersion']"
                            />
                        </xsl:element>
                        <xsl:comment>get componentBody</xsl:comment>
                        
                        <xsl:element name="componentBody">
                            <xsl:copy-of
                                select="./componentBody/node()|@*[name()!='class'][name()!='xtrf'][name()!='xtrc'][name()!='componentInstanceCompNameLength'][name()!='componentInstanceGenericCompName'][name()!='domains'][name()!='ditaarch:DITAArchVersion']"
                            />
                        </xsl:element>
                        <xsl:for-each select="./memoryMap">
                            <xsl:element name="memoryMap">
                                <xsl:copy-of
                                    select="./@*[name()!='class'][name()!='xmlns:ditaarch'][name()!='ditaarch'][name()!='domains'][name()!='xtrf'][name()!='xtrc'][name()!='generated-from-id']"/>
                                <xsl:copy-of select="child::*/.[name()!='addressBlock']"/>
                                <xsl:for-each select="./addressBlock">
                                    <xsl:element name="addressBlock">
                                        <xsl:copy-of
                                            select="./@*[name()!='class'][name()!='xmlns:ditaarch'][name()!='ditaarch'][name()!='domains'][name()!='xtrf'][name()!='xtrc'][name()!='generated-from-id']"/>
                                        <xsl:copy-of select="child::*/.[name()!='register']"/>
                                        <xsl:for-each select="./register">
                                            <xsl:variable name="is-original">
                                                <xsl:choose>
                                                  <xsl:when
                                                  test="./@id=//register/@generated-from-id">
                                                  <xsl:text>true</xsl:text>
                                                  </xsl:when>
                                                  <xsl:otherwise>
                                                  <xsl:text>false</xsl:text>
                                                  </xsl:otherwise>
                                                </xsl:choose>
                                            </xsl:variable>
                                            <xsl:if test="$is-original='false'">
                                                <xsl:element name="register">
                                                  <xsl:copy-of
                                                  select="./@*[name()!='class'][name()!='xmlns:ditaarch'][name()!='ditaarch'][name()!='domains'][name()!='xtrf'][name()!='xtrc'][name()!='generated-from-id']"/>
                                                  <xsl:copy-of
                                                  select="child::*/.[name()!='bitField']"/>
                                                  <xsl:for-each select="./bitField">
                                                  <xsl:element name="bitField">
                                                  <xsl:copy-of
                                                  select="./@*[name()!='class'][name()!='xmlns:ditaarch'][name()!='ditaarch'][name()!='domains'][name()!='xtrf'][name()!='xtrc'][name()!='generated-from-id']"/>
                                                  <xsl:copy-of select="child::*/."/>
                                                  </xsl:element>
                                                  </xsl:for-each>
                                                </xsl:element>
                                            </xsl:if>
                                        </xsl:for-each>
                                    </xsl:element>
                                </xsl:for-each>
                            </xsl:element>
                        </xsl:for-each>
                    </xsl:element>
                </xsl:result-document>
            </xsl:if>
        </xsl:for-each>
    </xsl:template>
</xsl:stylesheet>
