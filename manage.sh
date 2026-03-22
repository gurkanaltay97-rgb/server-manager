#!/bin/bash
# Server Management Helper Script
# Usage: bash manage.sh <action> [params...]

API_URL="https://monero.lat/ai-manager/api.php"
API_TOKEN="mgr_6a1cb5c4c376ea2af925e03e32091806"

call_api() {
    local json="$1"
    curl -s -X POST "$API_URL" \
        -H "Authorization: Bearer $API_TOKEN" \
        -H "Content-Type: application/json" \
        -d "$json"
}

case "$1" in
    ping)
        call_api '{"action":"ping"}'
        ;;
    sites)
        call_api '{"action":"list_sites"}'
        ;;
    read)
        call_api "{\"action\":\"read_file\",\"path\":\"$2\"}"
        ;;
    edit)
        call_api "{\"action\":\"edit_file\",\"path\":\"$2\",\"search\":\"$3\",\"replace\":\"$4\"}"
        ;;
    ls)
        call_api "{\"action\":\"list_files\",\"path\":\"$2\"}"
        ;;
    shell)
        call_api "{\"action\":\"shell\",\"command\":\"$2\"}"
        ;;
    db)
        call_api "{\"action\":\"db_query\",\"site\":\"$2\",\"query\":\"$3\"}"
        ;;
    plesk)
        call_api "{\"action\":\"plesk\",\"command\":\"$2\"}"
        ;;
    *)
        echo "Usage: bash manage.sh <ping|sites|read|edit|ls|shell|db|plesk> [params...]"
        ;;
esac

