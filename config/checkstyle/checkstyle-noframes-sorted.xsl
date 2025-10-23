<?xml version="1.0"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

    <xsl:output method="html" indent="yes" encoding="UTF-8"/>

    <xsl:template match="/">
        <html>
            <head>
                <title>Checkstyle Report</title>
                <style type="text/css">
                    body { font-family: Arial, sans-serif; }
                    h2 { margin-top: 20px; }
                    table { border-collapse: collapse; width: 100%; }
                    th, td { border: 1px solid #ccc; padding: 6px; text-align: left; }
                    th { background-color: #f0f0f0; }
                    tr:nth-child(even) { background-color: #f9f9f9; }
                    .error { color: red; font-weight: bold; }
                    .warning { color: orange; font-weight: bold; }
                </style>
            </head>
            <body>
                <h2>Checkstyle Violations</h2>
                <p>Generated on <xsl:value-of select="checkstyle/@timestamp"/></p>

                <table>
                    <thead>
                        <tr>
                            <th>File</th>
                            <th>Line</th>
                            <th>Severity</th>
                            <th>Message</th>
                            <th>Source</th>
                        </tr>
                    </thead>
                    <tbody>
                        <xsl:for-each select="checkstyle/file/error">
                            <xsl:sort select="@severity"/>
                            <xsl:sort select="../@name"/>
                            <xsl:sort select="@line" data-type="number"/>

                            <tr>
                                <td><xsl:value-of select="../@name"/></td>
                                <td><xsl:value-of select="@line"/></td>
                                <td>
                                    <xsl:attribute name="class">
                                        <xsl:value-of select="@severity"/>
                                    </xsl:attribute>
                                    <xsl:value-of select="@severity"/>
                                </td>
                                <td><xsl:value-of select="@message"/></td>
                                <td><xsl:value-of select="@source"/></td>
                            </tr>
                        </xsl:for-each>
                    </tbody>
                </table>

                <xsl:if test="count(checkstyle/file/error)=0">
                    <p style="color:green; font-weight:bold;">No Checkstyle violations found. ✅</p>
                </xsl:if>
            </body>
        </html>
    </xsl:template>

</xsl:stylesheet>
