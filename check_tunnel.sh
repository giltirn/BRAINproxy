if [[ $# != 1 ]]; then
    echo "Must provide SDCC username"
    exit 1
fi
sdcc_uname=$1

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
ssh -S "$script_dir/tunnel.sock" -O check ${sdcc_uname}@ssh01.sdcc.bnl.gov
