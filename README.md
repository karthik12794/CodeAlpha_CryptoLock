# CodeAlpha_CryptoLock
𝗜𝗻𝘁𝗲𝗿𝗻 𝗗𝗲𝘁𝗮𝗶𝗹𝘀:
- 𝗡𝗮𝗺𝗲: Kandimalla Karthik
- 𝗦𝘁𝘂𝗱𝗲𝗻𝘁 𝗜𝗗: CA/DF1/32239
- 𝗗𝗼𝗺𝗮𝗶𝗻: Blockchain Technology
- 𝗗𝘂𝗿𝗮𝘁𝗶𝗼𝗻: 10th March 2026 to 10th April 2026
## 📌 Project Description
This smart contract allows users to deposit Ether and lock it for a specific time period.  
Users can withdraw their Ether only after the lock duration expires.

## ⚙️ Features
- Accepts Ether deposits
- Time-based locking using `block.timestamp`
- Prevents early withdrawal
- Secure withdrawal using `call()` method
- Stores user balance and unlock time

## 🛠️ How It Works
1. User deposits ETH and sets lock time (in seconds).
2. Contract stores deposit amount and unlock time.
3. Withdrawal is allowed only after lock time expires.
4. Contract resets balance before transferring ETH (security best practice).

## 🔒 Security Measures
- Uses `require()` for validation
- Prevents early withdrawals
- Follows Checks-Effects-Interactions pattern

## 🧪 Testing
- Deployed on Remix VM
- Verified:
  - Deposit success
  - Lock timer works
  - Early withdrawal fails
  - Withdrawal succeeds after time expires

---

# 🛠️ Tools Used
- Solidity ^0.8.x
- Remix IDE
- Git & GitHub

---

# 📌 Conclusion
These projects demonstrate understanding of:
- Smart contract basics
- State variables and mappings
- Time-based conditions
- Secure Ether transfers




<img width="778" height="409" alt="Image" src="https://github.com/user-attachments/assets/85680f5b-5b99-4bec-bf90-e859d8acc21c" />
