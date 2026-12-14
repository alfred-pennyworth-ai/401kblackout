#!/bin/bash
node -e '
(async()=>{
const uas={"declared-short":"401kblackout Watch 262085742+alfred-pennyworth-ai@users.noreply.github.com","declared-paren":"401kblackout data site (https://github.com/alfred-pennyworth-ai/401kblackout; 262085742+alfred-pennyworth-ai@users.noreply.github.com)","default":null};
const urls=["https://efts.sec.gov/LATEST/search-index?q=%22blackout%22&forms=8-K&dateRange=custom&startdt=2026-12-01&enddt=2026-12-14","https://data.sec.gov/submissions/CIK0000726958.json","https://www.sec.gov/Archives/edgar/data/726958/000199937126027429/ex99-01.htm","https://www.sec.gov/files/company_tickers.json"];
for (const [n,ua] of Object.entries(uas)) for (const u of urls){ const h={"Accept-Encoding":"gzip, deflate"}; if(ua) h["User-Agent"]=ua; const r=await fetch(u,{headers:h}); const t=await r.text(); console.log(n.padEnd(16), r.status, t.length, u.slice(8,60)); await new Promise(s=>setTimeout(s,700));}
})()'
