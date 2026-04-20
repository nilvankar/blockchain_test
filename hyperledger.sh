LEDGER="hyperledger.txt"
MEMBERS="members.txt"

[ ! -f "$LEDGER" ] && echo "Gensis block" >> "$LEDGER"
[ ! -f "$MEMBERS" ] && echo "MERCEDES\nFERRARI\RED BULL RACING\nMCLAREN\nASTON MATRIN" >> "$MEMBERS"

echo -n "Enter memebr:"
read member

if ! grep -q "^$member" "$MEMBERS"; then
    echo "Access denied"
    exit 1
fi

echo -n "Enter data"
read data

prev_hash=$(tail -n 1 "$LEDGER" | sha256sum | cut -d ' ' -f 1 )
hash=$(echo "$data$prev_hash" | sha256sum | cut -d ' ' -f 1 )

echo "Member: $member, Data: $data, previous hash: $prev_hash, hash: $hash"
echo "New node $member added"
