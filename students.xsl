<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <!-- Blank 1: match="/" is the document root, the parent of <class>.
       That is why the paths below start with class/... -->
  <xsl:template match="/">
    <html>
      <head><title>Class list</title></head>
      <body>
        <h1>Class <xsl:value-of select="class/@name"/></h1>
        <table border="1">
          <tr><th>Roll</th><th>Name</th><th>Marks</th><th>Result</th></tr>
          <!-- Blank 2: one row per <student> -->
          <xsl:for-each select="class/student">
            <!-- numeric, highest marks first -->
            <xsl:sort select="marks" data-type="number" order="descending"/>
            <tr>
              <td><xsl:value-of select="@roll"/></td>
              <td>
                <xsl:value-of select="name"/>
                <xsl:if test="city = 'Tashkent'"> (T)</xsl:if>
              </td>
              <!-- Blank 3 -->
              <td><xsl:value-of select="marks"/></td>
              <td>
                <xsl:choose>
                  <!-- order matters: test the highest threshold first -->
                  <xsl:when test="marks &gt;= 75">Distinction</xsl:when>
                  <xsl:when test="marks &gt;= 40">Pass</xsl:when>
                  <xsl:otherwise>Fail</xsl:otherwise>
                </xsl:choose>
              </td>
            </tr>
          </xsl:for-each>
        </table>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
