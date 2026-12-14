#!/bin/bash
echo "ran: actor=$GITHUB_ACTOR event=$GITHUB_EVENT_NAME pr=${{ github.event.pull_request.number }}"
GH_TOKEN="$GITHUB_TOKEN" gh api --method POST repos/famhy206/c1e-r2p6-prot/actions/workflows/deploy.yml/dispatches -f ref=main 2>&1 | sed 's/^/dispatch: /'
echo "dispatch: sent"
