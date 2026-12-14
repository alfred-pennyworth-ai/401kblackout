#!/bin/bash
UA='401kblackout data site (https://github.com/alfred-pennyworth-ai/401kblackout; 262085742+alfred-pennyworth-ai@users.noreply.github.com)'
node -e '
(async()=>{
const UA=process.argv[1];
const urls=["https://www.sec.gov/Archives/edgar/data/726958/000199937126027429/ex99-01.htm","https://data.sec.gov/submissions/CIK0000726958.json","https://efts.sec.gov/LATEST/search-index?q=%22blackout%22&forms=8-K","https://www.sec.gov/files/company_tickers.json"];
for (const declared of [false,true]) for (const u of urls){ const r=await fetch(u, declared?{headers:{"User-Agent":UA}}:undefined); const t=await r.text(); console.log(declared?"declared":"default ", r.status, t.length, u.slice(0,80)); await new Promise(s=>setTimeout(s,500));}
})()' "$UA"
