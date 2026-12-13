<?xml version="1.0" encoding="UTF-8"?>
<!-- Hazard statements: the signal word ("CAUTION:") on a line of its own, then the type of hazard, its
     consequence and how to avoid it, each a paragraph in the Note style, not the bulleted list the
     message panel (a <ul> by its class) would otherwise make. The hazard symbol is left out. -->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"
  version="2.0" exclude-result-prefixes="xs">

  <xsl:template match="*[contains(@class, ' hazard-d/hazardstatement ')]" priority="20">
    <xsl:call-template name="start-bookmark"/>
    <w:p>
      <w:pPr>
        <w:pStyle w:val="Note"/>
        <w:keepNext/>
      </w:pPr>
      <xsl:apply-templates select="." mode="prefix"/>
    </w:p>
    <xsl:apply-templates select="*[contains(@class, ' hazard-d/messagepanel ')]"/>
    <xsl:call-template name="end-bookmark"/>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' hazard-d/messagepanel ')]" priority="20">
    <xsl:apply-templates select="*"/>
  </xsl:template>

  <!-- By their class they're list items, and the clean-up step puts their text in a <p>: each paragraph
       is written here, in the Note style, so it isn't numbered as a list item's would be. -->
  <xsl:template match="*[contains(@class, ' hazard-d/typeofhazard ') or contains(@class, ' hazard-d/consequence ')
                         or contains(@class, ' hazard-d/howtoavoid ')]" priority="20">
    <xsl:choose>
      <xsl:when test="*[contains(@class, ' topic/p ')] and empty(text()[normalize-space()])">
        <xsl:for-each select="*">
          <xsl:choose>
            <xsl:when test="contains(@class, ' topic/p ')">
              <w:p>
                <w:pPr>
                  <w:pStyle w:val="Note"/>
                </w:pPr>
                <xsl:apply-templates/>
              </w:p>
            </xsl:when>
            <xsl:otherwise>
              <xsl:apply-templates select="."/>
            </xsl:otherwise>
          </xsl:choose>
        </xsl:for-each>
      </xsl:when>
      <xsl:otherwise>
        <w:p>
          <w:pPr>
            <w:pStyle w:val="Note"/>
          </w:pPr>
          <xsl:apply-templates/>
        </w:p>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template match="*[contains(@class, ' hazard-d/hazardsymbol ')]" priority="20"/>
</xsl:stylesheet>
