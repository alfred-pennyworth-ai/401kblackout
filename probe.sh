#!/bin/bash
UA='401kblackout data site (https://github.com/alfred-pennyworth-ai/401kblackout; 262085742+alfred-pennyworth-ai@users.noreply.github.com)'
mkdir -p probe-out
i=0
for u in 'https://efts.sec.gov/LATEST/search-index?q=%22blackout%22&forms=8-K&dateRange=custom&startdt=2026-12-01&enddt=2026-12-14'          'https://efts.sec.gov/LATEST/search-index?q=%22Principal%22%20%22blackout%22&forms=8-K&dateRange=custom&startdt=2026-12-01&enddt=2026-12-14'          'https://www.sec.gov/files/company_tickers.json'          'https://www.sec.gov/cgi-bin/browse-edgar?action=getcurrent&type=8-K&output=atom'          'https://www.principal.com/service-update'          'https://www.courtlistener.com/feed/search/?q=Principal&type=r'; do
  i=$((i+1))
  curl -s -o probe-out/$i.txt -w "%{http_code} %{size_download} $u
" -A "$UA" "$u"
  head -c 300 probe-out/$i.txt | tr '
' ' '; echo; sleep 1
done
