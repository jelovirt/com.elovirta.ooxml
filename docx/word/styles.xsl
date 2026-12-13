<?xml version="1.0" encoding="UTF-8"?>
<!-- The template's styles, with the document's language as the default for proofing:
     the map's xml:lang, or the template's own when the map has none. -->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"
  version="2.0" exclude-result-prefixes="xs">

  <xsl:param name="template.dir"/>
  <xsl:variable name="language" select="string((//@xml:lang)[1])" as="xs:string"/>
  <xsl:variable name="east-asian" select="matches($language, '^(ja|zh|ko)(-|$)', 'i')" as="xs:boolean"/>

  <xsl:template match="/">
    <xsl:apply-templates select="document(concat($template.dir, 'word/styles.xml'))/node()"/>
  </xsl:template>

  <xsl:template match="w:docDefaults/w:rPrDefault/w:rPr/w:lang[$language != '']">
    <w:lang w:val="{$language}">
      <xsl:copy-of select="@* except @w:val"/>
      <xsl:if test="$east-asian">
        <xsl:attribute name="w:eastAsia" select="$language"/>
      </xsl:if>
    </w:lang>
  </xsl:template>

  <xsl:template match="@* | node()">
    <xsl:copy>
      <xsl:apply-templates select="@* | node()"/>
    </xsl:copy>
  </xsl:template>
</xsl:stylesheet>
