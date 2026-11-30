if [[ $# != 1 ]]; then
    echo "Must provide SDCC username"
    exit 1
fi
sdcc_uname=$1

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
kill $(cat "${script_dir}/proxy_pid.log")
ssh -S "$script_dir/tunnel.sock" -O exit ${sdcc_uname}@ssh01.sdcc.bnl.gov

