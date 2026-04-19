FROM ghcr.io/product-science/mlnode:3.0.13-alpha5

# Patch 1: increase unhealthy count threshold to avoid premature restarts during warmup
RUN grep -q 'MAX_UNHEALTHY_COUNT = 9999' /app/packages/api/src/api/watcher.py || \
    sed -i 's/MAX_UNHEALTHY_COUNT = 3/MAX_UNHEALTHY_COUNT = 9999/' \
        /app/packages/api/src/api/watcher.py

# Patch 2: setup vllm proxy on port 5001 (needed for benchmark tool)
RUN grep -q 'setup_vllm_proxy' /app/packages/api/src/api/app.py || \
    sed -i '/await start_vllm_proxy()/a\    setup_vllm_proxy([5001])' \
        /app/packages/api/src/api/app.py
