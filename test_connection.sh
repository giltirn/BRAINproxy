if [[ ! -v BRAIN_KEY ]]; then
    echo "Key must be in the environment variable BRAIN_KEY"
    exit
fi

curl \
  -H "Authorization: Bearer $BRAIN_KEY" \
  http://127.0.0.1:18000/v1/models
