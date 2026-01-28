# Roll-Stack

A provably fair decentralized lottery platform built on the Stacks blockchain, offering multiple lottery types including daily draws, rollover jackpots, and charity lotteries - all secured by Bitcoin and powered by Verifiable Random Functions (VRF).

## Overview

Roll-Stack revolutionizes online lotteries by eliminating trust requirements through blockchain technology and cryptographic randomness. Every draw is provably fair, verifiable on-chain, and secured by Bitcoin's proof-of-work. Whether you're playing for jackpots, supporting charities, or just testing your luck, Roll-Stack ensures complete transparency and fairness.

## The Problem

Traditional lotteries face serious trust issues:
- **Lack of Transparency**: No way to verify draw fairness
- **Centralized Control**: Operators can manipulate outcomes
- **High Fees**: 40-50% of ticket sales go to operators and middlemen
- **Geographic Restrictions**: Limited access based on location
- **Delayed Payouts**: Winners wait days or weeks for payment
- **No Accountability**: Unclaimed prizes disappear into operator pockets

## The Solution

Roll-Stack provides a completely transparent, decentralized lottery system:
- **Provably Fair**: VRF ensures cryptographically verifiable randomness
- **Instant Payouts**: Smart contracts automatically distribute winnings
- **Lower Fees**: Blockchain efficiency reduces fees to 5-10%
- **Global Access**: Anyone with a Stacks wallet can participate
- **Complete Transparency**: All draws, tickets, and results on-chain
- **Charitable Impact**: Built-in charity lotteries with transparent fund allocation

## Features

### 🎲 Lottery Types

#### Daily Draw
- **Fixed Prize Pool**: Guaranteed daily prizes
- **Fast Results**: Draws every 24 hours at scheduled time
- **Multiple Winners**: Prize distribution across multiple tiers
- **Low Entry**: Affordable ticket prices (0.5-2 STX)
- **Consistent Schedule**: Predictable draw times

#### Rollover Jackpot
- **Growing Jackpots**: Prize pool increases until someone wins
- **Mega Prizes**: Jackpots can reach massive amounts
- **Multiple Tiers**: Match 3, 4, 5, or 6 numbers to win
- **Excitement**: Jackpot announcements drive participation
- **Scheduled Draws**: Weekly or bi-weekly draws

#### Charity Lottery
- **Social Good**: 50%+ of proceeds go to verified charities
- **Transparent Allocation**: See exactly where funds go
- **Cause Selection**: Vote on which charities to support
- **Tax Benefits**: Potential tax deductions for participants
- **Community Impact**: Track real-world impact of contributions

#### Instant Win
- **Immediate Results**: Know if you won instantly
- **Scratch-Off Style**: Digital scratch cards using VRF
- **High Frequency**: Win multiple times per day
- **Various Prize Levels**: From small wins to major prizes
- **Addictive Fun**: Quick gameplay for casual players

### 🎟️ Ticket System

#### Ticket Purchase
- **Flexible Pricing**: Different price points for different games
- **Bulk Discounts**: Save money buying multiple tickets
- **Number Selection**: Pick your own numbers or use quick pick
- **Subscription Model**: Auto-buy tickets for every draw
- **Gift Tickets**: Send tickets to friends

#### Number Selection
- **Manual Pick**: Choose your lucky numbers
- **Quick Pick**: VRF generates random numbers for you
- **Favorite Numbers**: Save and reuse number combinations
- **System Plays**: Cover multiple number combinations
- **Syndicate Play**: Pool tickets with other players

### 🎰 VRF Random Number Generation

#### Provably Fair Draws
- **Verifiable Random Function**: Cryptographically secure randomness
- **On-Chain Verification**: Anyone can verify draw fairness
- **Transparent Process**: Complete draw process visible on blockchain
- **No Manipulation**: Impossible for anyone to predict or influence results
- **Audit Trail**: Permanent record of all random number generation

#### Draw Mechanics
- **Commit-Reveal Scheme**: Two-phase process prevents manipulation
- **Block Hash Seeding**: Uses Bitcoin block hashes as entropy source
- **Multiple Entropy Sources**: Combines multiple randomness sources
- **Time-Locked Draws**: Results revealed only after draw closes
- **Automated Execution**: Smart contracts handle entire draw process

### 💰 Prize Distribution

#### Winning Tiers
- **Jackpot**: Match all numbers (50-70% of pool)
- **Second Prize**: Match n-1 numbers (15-20% of pool)
- **Third Prize**: Match n-2 numbers (10-15% of pool)
- **Consolation**: Match n-3 numbers (5-10% of pool)
- **Platform Fee**: 5-10% for operations and development

#### Payout System
- **Instant Payouts**: Automatic transfer to winner's wallet
- **No Claims Needed**: Winnings automatically credited
- **Gas Fees Covered**: Platform covers transaction fees for winners
- **Split Jackpots**: Multiple winners share jackpot equally
- **Rollover Logic**: Unclaimed tier prizes roll to next draw

### 📊 Analytics & Statistics

#### Player Dashboard
- **Ticket History**: View all purchased tickets
- **Win/Loss Tracking**: Track your lottery performance
- **Spending Analysis**: Monitor ticket purchase spending
- **Winning Odds**: Calculate your probability of winning
- **Lucky Numbers**: See your most-played numbers

#### Global Statistics
- **Total Prize Pool**: Current available prizes
- **Jackpot Tracker**: Real-time jackpot amount
- **Draw History**: Complete history of all draws
- **Winning Numbers**: Archive of all winning combinations
- **Biggest Wins**: Leaderboard of largest payouts
- **Participation Stats**: Active players and ticket sales

### 🏆 Gamification

#### Achievements & Badges
- **First Ticket**: Buy your first lottery ticket
- **Lucky Winner**: Win your first prize
- **Streak Player**: Play consecutive draws
- **Big Spender**: Purchase 100+ tickets
- **Charity Champion**: Participate in charity lotteries
- **Jackpot Hunter**: Play every jackpot draw for a month

#### Loyalty Program
- **Points System**: Earn points for ticket purchases
- **Tier Levels**: Bronze, Silver, Gold, Platinum
- **Exclusive Draws**: Special lotteries for loyal players
- **Bonus Tickets**: Redeem points for free tickets
- **VIP Perks**: Early access to new lottery types

### 🎁 Referral System

- **Invite Friends**: Share referral links
- **Earn Rewards**: Get free tickets when friends play
- **Bonus Multiplier**: More referrals = bigger bonuses
- **Lifetime Earnings**: Earn from referral activity permanently
- **Leaderboard**: Top referrers get special prizes

## Use Cases

### Individual Players
- **Entertainment**: Fun way to test your luck
- **Investment**: Small stake, potential huge returns
- **Social Activity**: Join syndicates with friends
- **Charitable Giving**: Support causes while playing

### Charities & Non-Profits
- **Fundraising**: Alternative to traditional raffles
- **Donor Engagement**: Interactive way to attract donors
- **Transparent Operations**: Show donors exactly where funds go
- **Recurring Revenue**: Ongoing lottery draws generate consistent funding

### Communities
- **Community Building**: Shared excitement around draws
- **Local Fundraising**: Support local causes
- **Event Prizes**: Use lotteries for community events
- **Education**: Teach probability and statistics

### Businesses
- **Customer Acquisition**: Offer lottery tickets as promotions
- **Employee Rewards**: Use lottery tickets as incentives
- **Marketing Campaigns**: Sponsor charity lotteries for brand awareness
- **Partnership Opportunities**: Collaborate with Roll-Stack for co-branded lotteries

## Technical Architecture

### Smart Contracts

Built with Clarity on Stacks:
- **Lottery Core**: Main lottery logic and draw management
- **VRF Oracle**: Verifiable random number generation
- **Ticket Registry**: NFT-based ticket system
- **Prize Pool**: Manages funds and distribution
- **Charity Controller**: Handles charity fund allocation
- **Subscription Manager**: Recurring ticket purchases

### Data Structures

#### Lottery Map
```clarity
{
  lottery-id: uint,
  lottery-type: string-ascii,
  ticket-price: uint,
  draw-time: uint,
  status: string-ascii,
  total-tickets: uint,
  prize-pool: uint,
  winning-numbers: (list 6 uint),
  winners: (list 50 principal)
}
```

#### Ticket Map
```clarity
{
  ticket-id: uint,
  lottery-id: uint,
  owner: principal,
  numbers: (list 6 uint),
  purchase-time: uint,
  winning-tier: (optional string-ascii)
}
```

#### Draw Results Map
```clarity
{
  draw-id: uint,
  lottery-id: uint,
  draw-time: uint,
  random-seed: (buff 32),
  winning-numbers: (list 6 uint),
  jackpot-winners: uint,
  total-winners: uint,
  prize-distributed: uint
}
```

### Key Functions

#### Lottery Management
- `create-lottery(type, ticket-price, draw-time, prize-allocation)` → Create new lottery
- `close-lottery(lottery-id)` → Close ticket sales before draw
- `execute-draw(lottery-id)` → Trigger VRF and execute draw
- `distribute-prizes(lottery-id)` → Pay out all winners
- `rollover-jackpot(from-lottery, to-lottery)` → Roll unclaimed jackpot

#### Ticket Operations
- `buy-ticket(lottery-id, numbers)` → Purchase lottery ticket
- `buy-bulk-tickets(lottery-id, count)` → Purchase multiple tickets
- `buy-subscription(lottery-id, duration)` → Auto-buy for future draws
- `gift-ticket(lottery-id, recipient, numbers)` → Send ticket as gift
- `verify-ticket(ticket-id)` → Check if ticket won

#### VRF Functions
- `request-randomness(lottery-id)` → Request VRF random numbers
- `fulfill-randomness(lottery-id, random-seed)` → VRF callback with random data
- `verify-draw-fairness(draw-id)` → Verify VRF proof
- `get-random-numbers(seed, count, max)` → Generate winning numbers from seed

#### Prize Functions
- `claim-prize(ticket-id)` → Manual prize claim (if auto-payout fails)
- `check-winnings(principal)` → View all winnings for address
- `get-prize-breakdown(lottery-id)` → View prize distribution by tier
- `calculate-odds(lottery-type)` → Calculate winning probability

#### Charity Functions
- `create-charity-lottery(charity-id, allocation-percentage)` → Launch charity draw
- `vote-charity(charity-id)` → Vote for charity to support
- `distribute-charity-funds(lottery-id)` → Send funds to charity
- `verify-charity-allocation(lottery-id)` → Audit charity fund distribution

### Read-Only Functions
- `get-lottery(lottery-id)` → Retrieve lottery details
- `get-active-lotteries()` → List all active lotteries
- `get-ticket(ticket-id)` → Get ticket details
- `get-draw-results(draw-id)` → View draw outcome
- `get-jackpot-amount(lottery-id)` → Current jackpot size
- `get-player-tickets(principal)` → All tickets for player
- `get-winning-history(principal)` → Player's win history
- `calculate-expected-value(lottery-id)` → EV calculation for ticket

### Security Features

- ✅ VRF-based provably fair randomness
- ✅ Commit-reveal scheme prevents manipulation
- ✅ Time-locked draw execution
- ✅ Automatic prize distribution (no manual claims)
- ✅ Overflow/underflow protection
- ✅ Reentrancy guards
- ✅ Ticket ownership verification (NFT-based)
- ✅ Prize pool reserve requirements

## How It Works

### For Players

1. **Browse Lotteries**: View active draws with jackpot amounts and draw times
2. **Select Numbers**: Pick your numbers or use quick pick
3. **Buy Ticket**: Purchase ticket with STX (ticket minted as NFT)
4. **Wait for Draw**: Automatic draw at scheduled time
5. **Check Results**: Winning numbers revealed on-chain
6. **Claim Prize**: Winnings automatically sent to your wallet
7. **Play Again**: Reinvest winnings or try a different lottery

### Draw Process

1. **Ticket Sales Close**: No more tickets sold 1 hour before draw
2. **VRF Request**: Smart contract requests random numbers
3. **Random Generation**: VRF oracle generates verifiable random seed
4. **Number Selection**: Winning numbers derived from random seed
5. **Winner Determination**: Smart contract matches all tickets against winning numbers
6. **Prize Distribution**: Winners automatically receive payouts
7. **Results Published**: Complete results visible on blockchain

### Example Daily Draw

**Lottery**: Daily Draw #247
**Ticket Price**: 1 STX
**Tickets Sold**: 5,000 tickets
**Prize Pool**: 5,000 STX (total sales)

**Prize Distribution**:
- Platform Fee (10%): 500 STX
- Jackpot (50%): 2,500 STX
- Second Prize (20%): 1,000 STX
- Third Prize (15%): 750 STX
- Consolation (5%): 250 STX

**Draw Results**:
- Winning Numbers: 7, 14, 23, 31, 42, 49
- Jackpot Winners: 1 (wins 2,500 STX)
- Second Prize: 12 (each wins ~83 STX)
- Third Prize: 94 (each wins ~8 STX)
- Consolation: 187 (each wins ~1.3 STX)

## Lottery Types Breakdown

### Daily Draw
- **Frequency**: Every 24 hours
- **Ticket Price**: 0.5-2 STX
- **Numbers to Pick**: 5 from 1-45
- **Jackpot Odds**: 1 in 1,221,759
- **Average Jackpot**: 500-2,000 STX

### Mega Jackpot
- **Frequency**: Weekly
- **Ticket Price**: 5-10 STX
- **Numbers to Pick**: 6 from 1-59
- **Jackpot Odds**: 1 in 45,057,474
- **Average Jackpot**: 50,000-500,000 STX (rollover)

### Charity Draw
- **Frequency**: Bi-weekly
- **Ticket Price**: 2-5 STX
- **Charity Allocation**: 50% to charity
- **Numbers to Pick**: 5 from 1-40
- **Jackpot Odds**: 1 in 658,008
- **Average Jackpot**: 1,000-10,000 STX

### Instant Win
- **Frequency**: Continuous
- **Ticket Price**: 0.1-1 STX
- **Win Rate**: 1 in 3-5 tickets
- **Prizes**: 0.2-1,000 STX
- **Format**: Scratch-off style

## Getting Started

### Prerequisites
- Stacks wallet (Hiro Wallet, Leather, or Xverse)
- STX tokens for ticket purchases
- Basic understanding of lottery odds

### For Players
```bash
# 1. Connect wallet
Visit app.roll-stack.io

# 2. Browse lotteries
- View active draws
- Check jackpot amounts
- Review odds and prizes

# 3. Buy tickets
- Select lottery type
- Choose numbers (or quick pick)
- Confirm purchase

# 4. Check results
- Automatic notification if you win
- View winning numbers and draw history
- Claim prizes (or automatic payout)
```

### For Charity Organizations
```bash
# 1. Apply as charity partner
Submit application at roll-stack.io/charity-apply

# 2. Get verified
- Provide non-profit documentation
- Link wallet for fund receipt
- Set up charity profile

# 3. Launch charity lottery
- Work with Roll-Stack team
- Promote to your donors
- Track funds raised

# 4. Receive funds
- Automatic distribution after each draw
- Transparent on-chain records
- Monthly reports
```

### For Developers
```bash
# Clone the repository
git clone https://github.com/yourusername/roll-stack

# Install dependencies
npm install

# Run tests
clarinet test

# Deploy to testnet
clarinet deploy --testnet

# Start development server
npm run dev
```

## Smart Contract Examples

### Buy Lottery Ticket
```clarity
(contract-call? .roll-stack buy-ticket
  u1                               ; lottery-id
  (list u7 u14 u23 u31 u42 u49)   ; chosen numbers
)
```

### Check Ticket Status
```clarity
(contract-call? .roll-stack get-ticket u12345)
;; Returns: {owner, lottery-id, numbers, winning-tier}
```

### Verify Draw Fairness
```clarity
(contract-call? .roll-stack verify-draw-fairness u100)
;; Returns: VRF proof and validation result
```

### Get Active Jackpot
```clarity
(contract-call? .roll-stack get-jackpot-amount u1)
;; Returns: current jackpot size in micro-STX
```

## Odds & Probabilities

### Daily Draw (5 from 45)
- **Jackpot**: 1 in 1,221,759 (0.000082%)
- **Match 4**: 1 in 7,059 (0.014%)
- **Match 3**: 1 in 137 (0.73%)
- **Match 2**: 1 in 7.6 (13.2%)

### Mega Jackpot (6 from 59)
- **Jackpot**: 1 in 45,057,474 (0.0000022%)
- **Match 5**: 1 in 1,032,498 (0.000097%)
- **Match 4**: 1 in 10,324 (0.0097%)
- **Match 3**: 1 in 224 (0.45%)

### Expected Value Calculation
```
EV = (Prize × Probability) - Ticket Cost

Daily Draw Example:
EV = (2,500 STX × 0.000082%) + (83 STX × 0.014%) + ... - 1 STX
EV ≈ -0.20 STX (house edge of ~20%)
```

## Tokenomics

### Revenue Distribution
- **Prize Pool**: 85% of ticket sales
- **Platform Operations**: 8% (development, hosting, support)
- **Charity Fund**: 5% (even from non-charity lotteries)
- **Staking Rewards**: 2% (for ROLL token stakers)

### ROLL Token (Future)
- **Governance**: Vote on new lottery types and features
- **Staking**: Stake to earn share of platform fees
- **Discounts**: Reduced ticket prices for ROLL holders
- **Exclusive Draws**: ROLL-holders-only lotteries
- **NFT Benefits**: ROLL NFTs with bonus multipliers

## Charity Partners

### Verified Charities
Roll-Stack partners with verified non-profits:
- **Education**: Support schools and literacy programs
- **Healthcare**: Fund medical research and patient care
- **Environment**: Climate action and conservation
- **Poverty Relief**: Food banks and housing assistance
- **Disaster Relief**: Emergency response and recovery

### Transparency
- All charity allocations visible on-chain
- Quarterly impact reports
- Direct wallet transfers (no intermediaries)
- Community voting on charity selection

## Responsible Gaming

### Player Protection
- **Deposit Limits**: Set daily/weekly/monthly limits
- **Self-Exclusion**: Temporarily or permanently block yourself
- **Reality Checks**: Reminders of time and money spent
- **Education**: Resources on odds and responsible play
- **Age Verification**: KYC to prevent underage gambling

### House Edge
- **Transparent Odds**: All probabilities clearly displayed
- **Fair Payouts**: 85-90% return to players (vs 50% in traditional lotteries)
- **No Hidden Fees**: All costs clearly stated upfront

## Roadmap

### Phase 1: MVP (Q2 2026)
- [x] Core lottery smart contracts
- [x] VRF integration
- [x] Daily draw implementation
- [ ] Web interface
- [ ] Testnet launch

### Phase 2: Expansion (Q3 2026)
- [ ] Rollover jackpot lottery
- [ ] Instant win games
- [ ] Mobile app (iOS/Android)
- [ ] Charity lottery partnerships
- [ ] Mainnet launch

### Phase 3: Advanced Features (Q4 2026)
- [ ] Syndicate/pool play
- [ ] Subscription tickets
- [ ] Multi-draw purchases
- [ ] Secondary ticket marketplace
- [ ] ROLL token launch

### Phase 4: Ecosystem Growth (Q1 2027)
- [ ] Cross-chain lottery (other blockchains)
- [ ] Branded lotteries (partner with companies)
- [ ] Sports betting integration
- [ ] Prediction markets
- [ ] DAO governance

## Security & Audits

- **Smart Contract Audit**: Completed by [Audit Firm] - [Date]
- **VRF Security Review**: Randomness verification completed
- **Penetration Testing**: Completed by [Security Firm] - [Date]
- **Bug Bounty**: Up to $50,000 for critical vulnerabilities
- **Insurance**: $5M coverage for prize pool protection

## Compliance & Regulation

### Legal Structure
- Registered as skill game/sweepstakes where required
- Charity lottery licenses obtained
- Age verification (18+ or 21+ depending on jurisdiction)
- Responsible gaming measures implemented
- Tax reporting for winners

### Geographic Restrictions
Roll-Stack complies with local gambling laws and may restrict access in certain jurisdictions. Players are responsible for ensuring lottery participation is legal in their location.

## FAQ

**Q: How do I know the lottery is fair?**
A: Every draw uses VRF (Verifiable Random Function) with on-chain proof. Anyone can verify the randomness was generated fairly.

**Q: What happens if I win?**
A: Winnings are automatically sent to your wallet immediately after the draw. No claims process needed.

**Q: Can I remain anonymous if I win?**
A: Yes, your Stacks address is your only identifier. Use a fresh wallet for maximum privacy.

**Q: What are the odds of winning?**
A: Odds vary by lottery type. Daily Draw jackpot is 1 in 1.2M, Mega Jackpot is 1 in 45M. All odds are clearly displayed.

**Q: How do charity lotteries work?**
A: 50% of ticket sales go directly to the charity's wallet. The other 50% goes to prizes. All transfers are visible on-chain.

**Q: What if no one wins the jackpot?**
A: In rollover lotteries, the jackpot rolls over to the next draw, creating bigger prizes.

**Q: Can I buy tickets for future draws?**
A: Yes, use our subscription feature to automatically buy tickets for every draw.

**Q: Is this legal?**
A: Roll-Stack operates as a decentralized protocol. Players are responsible for ensuring participation is legal in their jurisdiction.

**Q: What's the minimum/maximum I can spend?**
A: Minimum is the single ticket price (0.5-10 STX depending on lottery). No maximum, but we encourage responsible gaming.

**Q: How are prizes paid?**
A: All prizes are paid in STX directly to your wallet address automatically.

## Contributing

We welcome contributions from the community!

### How to Contribute
1. Fork the repository
2. Create a feature branch
3. Write tests for new features
4. Submit a pull request
5. Participate in code review

### Development Areas
- Smart contract features
- VRF improvements
- Frontend development
- Game design
- Testing and QA

## Community

- **Website**: [roll-stack.io](https://roll-stack.io)
- **Documentation**: [docs.roll-stack.io](https://docs.roll-stack.io)
- **Discord**: [discord.gg/rollstack](https://discord.gg/rollstack)
- **Twitter**: [@RollStack](https://twitter.com/rollstack)
- **Telegram**: [t.me/rollstack](https://t.me/rollstack)
- **GitHub**: [github.com/roll-stack](https://github.com/roll-stack)

## Support

- **Email**: support@roll-stack.io
- **Help Center**: [help.roll-stack.io](https://help.roll-stack.io)
- **Live Chat**: Available on website
- **Bug Reports**: [github.com/roll-stack/issues](https://github.com/roll-stack/issues)

## License

MIT License - see [LICENSE](LICENSE) file for details

## Resources

- [Stacks Documentation](https://docs.stacks.co)
- [Clarity Language Reference](https://docs.stacks.co/clarity)
- [VRF Specification](https://docs.stacks.co/vrf)
- [Responsible Gaming Resources](https://www.ncpgambling.org)

## Disclaimer

Roll-Stack is a decentralized lottery protocol. Gambling involves risk of loss. Only participate with funds you can afford to lose. Check your local laws before participating. Must be 18+ or legal gambling age in your jurisdiction.

---

**Roll-Stack** - Provably fair. Transparently fun. Secured by Bitcoin. 🎲

*Roll the dice. Stack the wins. All on-chain.*
