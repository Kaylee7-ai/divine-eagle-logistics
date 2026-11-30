<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:sm="http://www.sitemaps.org/schemas/sitemap/0.9">
  <xsl:output method="html" encoding="UTF-8" indent="yes"/>
  <xsl:template match="/">
    <html lang="en">
      <head>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1"/>
        <title>Divine Eagle Logistics | XML Sitemap</title>
        <style>
          :root { color-scheme: light; --navy:#10243a; --gold:#d5a84b; --ink:#243447; --muted:#6b7785; --paper:#f4f6f8; }
          * { box-sizing:border-box; }
          body { margin:0; padding:48px 20px; background:var(--paper); color:var(--ink); font:15px/1.6 Arial, sans-serif; }
          main { max-width:850px; margin:0 auto; }
          header { padding:30px 34px; border-radius:16px 16px 0 0; background:var(--navy); color:#fff; border-bottom:4px solid var(--gold); }
          .eyebrow { margin:0 0 8px; color:#e7c77f; font-size:11px; font-weight:bold; letter-spacing:2px; text-transform:uppercase; }
          h1 { margin:0; font-size:clamp(24px,4vw,34px); line-height:1.2; }
          .intro { margin:10px 0 0; color:#d5dee8; }
          section { padding:28px 34px 34px; background:#fff; border-radius:0 0 16px 16px; box-shadow:0 12px 35px rgba(16,36,58,.08); }
          .meta { display:flex; flex-wrap:wrap; gap:10px; align-items:center; margin-bottom:22px; }
          .pill { display:inline-block; padding:5px 11px; border-radius:99px; background:#edf4ef; color:#27613d; font-size:12px; font-weight:bold; }
          h2 { margin:0 0 6px; color:var(--navy); font-size:19px; }
          .hint { margin:0 0 18px; color:var(--muted); }
          .url { padding:17px 18px; border:1px solid #e3e8ed; border-radius:10px; overflow-wrap:anywhere; }
          a { color:#145b91; text-decoration:none; }
          a:hover { text-decoration:underline; }
          footer { margin-top:22px; color:var(--muted); font-size:12px; text-align:center; }
          @media(max-width:520px) { body { padding:22px 12px; } header, section { padding:23px 20px; } }
        </style>
      </head>
      <body>
        <main>
          <header>
            <p class="eyebrow">Divine Eagle Logistics</p>
            <h1>XML Sitemap</h1>
            <p class="intro">A directory of website URLs provided for search engines.</p>
          </header>
          <section>
            <div class="meta"><span class="pill">Sitemap available</span><span><xsl:value-of select="count(sm:urlset/sm:url)"/> URL(s) listed</span></div>
            <h2>Website pages</h2>
            <p class="hint">Select a URL to open the corresponding page.</p>
            <xsl:for-each select="sm:urlset/sm:url">
              <div class="url"><a><xsl:attribute name="href"><xsl:value-of select="sm:loc"/></xsl:attribute><xsl:value-of select="sm:loc"/></a></div>
            </xsl:for-each>
          </section>
          <footer>XML sitemap for search engine discovery · Divine Eagle Logistics</footer>
        </main>
      </body>
    </html>
  </xsl:template>
</xsl:stylesheet>
