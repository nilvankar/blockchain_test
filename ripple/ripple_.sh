#!/bin/bash

# Ripple Payment System with Oracle
# Ledger file to store all transactions
LEDGER="ripple_transactions.txt"
THRESHOLD_ORACLE="amount_threshold_oracle.txt"

# If ledger file doesn't exist, create it with header
[ ! -f "$LEDGER" ] && echo "Ripple Payment Method Started" >> "$LEDGER"

# Take user input
read -p "Enter sender name: " sender
read -p "Enter receiver name: " receiver
read -p "Enter amount: " amount

# Oracle threshold limit
limit="1000000"

# Oracle Function - checks if amount exceeds limit
oracle_check() {
    if [ "$amount" -gt "$limit" ]; then
        return 1    # FAIL - amount too large
    else
        return 0    # PASS - amount is acceptable
    fi
}

# Call Oracle
oracle_check

# Check Oracle decision
if [ $? -eq "1" ]; then
    echo "Amount too large! Transaction Rejected by Oracle."
    exit 1
fi

# Simulate network processing time
echo "Processing transaction via RippleNet..."
sleep 2

# Write approved transaction to ledger
echo "Sender: $sender Receiver: $receiver Amount: $amount XRP Timestamp: $(date)" >> "$LEDGER"

echo "Transaction Successful! Record saved to ledger."
echo "---"
echo "Ledger Contents:"
cat "$LEDGER"