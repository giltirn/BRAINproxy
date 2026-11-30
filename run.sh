#!/usr/bin/env bash
set -e

if ! command -v conda >/dev/null 2>&1; then
    echo "Conda environment must be activated"
    exit 1
fi

if ! conda list -f "mitmproxy" 2>&1 | grep -q "^mitmproxy\b"; then
    echo "mitmproxy package is not installed."
    exit 1
fi

if [[ $# != 1 ]]; then
    echo "Must provide SDCC username"
    exit 1
fi
sdcc_uname=$1

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

ssh \
  -o ServerAliveInterval=30 \
  -o ServerAliveCountMax=3 \
  -o ExitOnForwardFailure=yes \
  -f -N -A \
  -L 127.0.0.2:8443:inference0-api.sdcc.bnl.gov:443 \
  -M -S "$script_dir/tunnel.sock" \
  ${sdcc_uname}@ssh01.sdcc.bnl.gov

nohup conda run --no-capture-output -n bnl_proxy \
  bash -c '
    script_dir=$1
    echo "$$" > "$script_dir/proxy_pid.log"
    exec mitmdump \
      --mode reverse:https://inference0-api.sdcc.bnl.gov \
      --listen-host 127.0.0.1 \
      --listen-port 18000 \
      --set flow_detail=0 \
      --set termlog_verbosity=warn \
      -s "$script_dir/bnl_proxy.py"
  ' bash "$script_dir" \
  > "$script_dir/bnl_proxy.log" 2>&1 < /dev/null &

proxy=$(cat "$script_dir/proxy_pid.log")
echo "Proxy launched with PID ${proxy}"
echo "Log: $script_dir/bnl_proxy.log"
echo $proxy > proxy_pid.log
