BLOCKCHAIN="private_blockchain.txt"
AUTHORIZED="authorized.txt"

[ ! -f "$BLOCKCHAIN" ] && echo "Gensis block" >> "$BLOCKCHAIN"
[ ! -f "$AUTHORIZED" ] && echo -e "MERCEDES\nFERRARI\nRED BULL RACING\nMCLAREN\nASTON MATRIN" >> "$AUTHORIZED"

echo "==============PRIVATE BLOCKCHAIN FOR F1============="
echo "Enter member name:"
read node

if [[ -z "$node" ]] || ! grep -q "^${node}$" "$AUTHORIZED"; then        
    echo "Access denied"
    exit 1
fi

echo "Enter data:\n"
read data

prev_hash=$(tail -n 1 "$BLOCKCHAIN" | sha256sum | cut -d ' ' -f 1 )
hash=$(echo "$data$prev_hash" | sha256sum | cut -d ' ' -f 1 )

echo "Member: $node, Data: $data, previous hash: $prev_hash, hash: $hash"
echo "New node $node added"

