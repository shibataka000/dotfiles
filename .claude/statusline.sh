#!/bin/bash

statusline="$(cat | ccusage claude statusline)"
monthlycost=$(ccusage claude monthly --json --last 1 --offline | jq -r '.monthly[0].totalCost * 100 | round / 100')
echo "${statusline} | 💰 \$${monthlycost} monthly"
