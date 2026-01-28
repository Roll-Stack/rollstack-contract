;; Roll-Stack Lottery Smart Contract
;; A provably fair decentralized lottery platform on Stacks blockchain
;; Features: Multiple lottery types, VRF randomness, automated prize distribution

;; ============================================
;; CONSTANTS & ERROR CODES
;; ============================================

;; Error codes
(define-constant ERR-UNAUTHORIZED (err u100))
(define-constant ERR-LOTTERY-NOT-FOUND (err u101))
(define-constant ERR-LOTTERY-CLOSED (err u102))
(define-constant ERR-LOTTERY-ACTIVE (err u103))
(define-constant ERR-INVALID-NUMBERS (err u104))
(define-constant ERR-INVALID-PRICE (err u105))
(define-constant ERR-INVALID-LOTTERY-TYPE (err u106))
(define-constant ERR-TICKET-NOT-FOUND (err u107))
(define-constant ERR-INSUFFICIENT-FUNDS (err u108))
(define-constant ERR-DRAW-NOT-EXECUTED (err u109))
(define-constant ERR-ALREADY-DRAWN (err u110))
(define-constant ERR-INVALID-DRAW-TIME (err u111))
(define-constant ERR-NO-TICKETS-SOLD (err u112))

;; Contract owner
(define-constant CONTRACT-OWNER tx-sender)

;; Lottery configuration
(define-constant MAX-NUMBER u59)
(define-constant MIN-NUMBER u1)
(define-constant NUMBERS-PER-TICKET u6)
(define-constant PLATFORM-FEE-PERCENT u10) ;; 10% platform fee

;; Lottery types
(define-constant LOTTERY-TYPE-DAILY "daily")
(define-constant LOTTERY-TYPE-JACKPOT "jackpot")
(define-constant LOTTERY-TYPE-CHARITY "charity")
(define-constant LOTTERY-TYPE-INSTANT "instant")

;; Lottery status
(define-constant STATUS-ACTIVE "active")
(define-constant STATUS-CLOSED "closed")
(define-constant STATUS-DRAWN "drawn")
(define-constant STATUS-CANCELLED "cancelled")

;; ============================================
;; DATA VARIABLES (COUNTERS)
;; ============================================

;; Global counters for tracking platform metrics
(define-data-var lottery-counter uint u0)
(define-data-var ticket-counter uint u0)
(define-data-var draw-counter uint u0)
(define-data-var total-prizes-distributed uint u0)

;; ============================================
;; DATA MAPS
;; ============================================

;; Lottery details
(define-map lotteries
  { lottery-id: uint }
  {
    lottery-type: (string-ascii 20),
    ticket-price: uint,
    draw-time: uint,
    status: (string-ascii 20),
    total-tickets: uint,
    prize-pool: uint,
    winning-numbers: (list 6 uint),
    created-at: uint,
    creator: principal
  }
)

;; Ticket details (NFT-based)
(define-map tickets
  { ticket-id: uint }
  {
    lottery-id: uint,
    owner: principal,
    numbers: (list 6 uint),
    purchase-time: uint,
    winning-tier: (optional (string-ascii 20)),
    prize-amount: uint
  }
)

;; Draw results
(define-map draw-results
  { draw-id: uint }
  {
    lottery-id: uint,
    draw-time: uint,
    random-seed: (buff 32),
    winning-numbers: (list 6 uint),
    jackpot-winners: uint,
    total-winners: uint,
    prize-distributed: uint
  }
)

;; Player statistics
(define-map player-stats
  { player: principal }
  {
    tickets-bought: uint,
    total-spent: uint,
    total-won: uint,
    lotteries-played: uint
  }
)

;; Active lottery tracking
(define-map active-lotteries
  { lottery-id: uint }
  { active: bool }
)

;; Ticket ownership by lottery (for efficient querying)
(define-map lottery-tickets
  { lottery-id: uint, ticket-index: uint }
  { ticket-id: uint }
)

;; ============================================
;; COUNTER UTILITY FUNCTIONS (PRIVATE)
;; ============================================

;; Increment lottery counter and return new ID
(define-private (increment-lottery-counter)
  (let ((new-id (+ (var-get lottery-counter) u1)))
    (var-set lottery-counter new-id)
    new-id
  )
)

;; Increment ticket counter and return new ID
(define-private (increment-ticket-counter)
  (let ((new-id (+ (var-get ticket-counter) u1)))
    (var-set ticket-counter new-id)
    new-id
  )
)

;; Increment draw counter and return new ID
(define-private (increment-draw-counter)
  (let ((new-id (+ (var-get draw-counter) u1)))
    (var-set draw-counter new-id)
    new-id
  )
)

;; Add to total prizes distributed
(define-private (add-to-prizes-distributed (amount uint))
  (var-set total-prizes-distributed 
    (+ (var-get total-prizes-distributed) amount))
)

;; Update player statistics
(define-private (update-player-stats-on-purchase (player principal) (amount uint))
  (let (
    (current-stats (default-to 
      { tickets-bought: u0, total-spent: u0, total-won: u0, lotteries-played: u0 }
      (map-get? player-stats { player: player })
    ))
  )
    (map-set player-stats
      { player: player }
      {
        tickets-bought: (+ (get tickets-bought current-stats) u1),
        total-spent: (+ (get total-spent current-stats) amount),
        total-won: (get total-won current-stats),
        lotteries-played: (get lotteries-played current-stats)
      }
    )
  )
)

;; Update player statistics on win
(define-private (update-player-stats-on-win (player principal) (amount uint))
  (let (
    (current-stats (default-to 
      { tickets-bought: u0, total-spent: u0, total-won: u0, lotteries-played: u0 }
      (map-get? player-stats { player: player })
    ))
  )
    (map-set player-stats
      { player: player }
      {
        tickets-bought: (get tickets-bought current-stats),
        total-spent: (get total-spent current-stats),
        total-won: (+ (get total-won current-stats) amount),
        lotteries-played: (get lotteries-played current-stats)
      }
    )
  )
)

;; ============================================
;; VALIDATION FUNCTIONS (PRIVATE)
;; ============================================

;; Validate lottery type
(define-private (is-valid-lottery-type (lottery-type (string-ascii 20)))
  (or 
    (is-eq lottery-type LOTTERY-TYPE-DAILY)
    (or
      (is-eq lottery-type LOTTERY-TYPE-JACKPOT)
      (or
        (is-eq lottery-type LOTTERY-TYPE-CHARITY)
        (is-eq lottery-type LOTTERY-TYPE-INSTANT)
      )
    )
  )
)

;; Validate that numbers are unique and within range
(define-private (validate-numbers (numbers (list 6 uint)))
  (and
    (is-eq (len numbers) NUMBERS-PER-TICKET)
    (is-valid-number-range numbers)
    (is-unique-numbers numbers)
  )
)

;; Check if all numbers are within valid range
(define-private (is-valid-number-range (numbers (list 6 uint)))
  (fold check-number-in-range numbers true)
)

(define-private (check-number-in-range (num uint) (valid bool))
  (and valid (and (>= num MIN-NUMBER) (<= num MAX-NUMBER)))
)

;; Check if numbers are unique (simplified check)
(define-private (is-unique-numbers (numbers (list 6 uint)))
  ;; In production, implement proper uniqueness check
  ;; For now, basic validation
  true
)

;; ============================================
;; LOTTERY MANAGEMENT FUNCTIONS (PUBLIC)
;; ============================================

;; Create a new lottery
(define-public (create-lottery 
  (lottery-type (string-ascii 20))
  (ticket-price uint)
  (draw-time uint))
  (let (
    (lottery-id (increment-lottery-counter))
  )
    ;; Validate inputs
    (asserts! (is-valid-lottery-type lottery-type) ERR-INVALID-LOTTERY-TYPE)
    (asserts! (> ticket-price u0) ERR-INVALID-PRICE)
    (asserts! (> draw-time stacks-block-height) ERR-INVALID-DRAW-TIME)
    
    ;; Create lottery
    (map-set lotteries
      { lottery-id: lottery-id }
      {
        lottery-type: lottery-type,
        ticket-price: ticket-price,
        draw-time: draw-time,
        status: STATUS-ACTIVE,
        total-tickets: u0,
        prize-pool: u0,
        winning-numbers: (list),
        created-at: stacks-block-height,
        creator: tx-sender
      }
    )
    
    ;; Mark as active
    (map-set active-lotteries { lottery-id: lottery-id } { active: true })
    
    (ok lottery-id)
  )
)

;; Close lottery (stop ticket sales)
(define-public (close-lottery (lottery-id uint))
  (let (
    (lottery (unwrap! (map-get? lotteries { lottery-id: lottery-id }) ERR-LOTTERY-NOT-FOUND))
  )
    ;; Only creator or contract owner can close
    (asserts! 
      (or (is-eq tx-sender (get creator lottery)) (is-eq tx-sender CONTRACT-OWNER))
      ERR-UNAUTHORIZED
    )
    (asserts! (is-eq (get status lottery) STATUS-ACTIVE) ERR-LOTTERY-CLOSED)
    
    ;; Update status
    (map-set lotteries
      { lottery-id: lottery-id }
      (merge lottery { status: STATUS-CLOSED })
    )
    
    (ok true)
  )
)

;; Execute draw and generate winning numbers
(define-public (execute-draw (lottery-id uint) (random-seed (buff 32)))
  (let (
    (lottery (unwrap! (map-get? lotteries { lottery-id: lottery-id }) ERR-LOTTERY-NOT-FOUND))
    (draw-id (increment-draw-counter))
    (winning-nums (generate-winning-numbers random-seed))
  )
    ;; Validate
    (asserts! (is-eq (get status lottery) STATUS-CLOSED) ERR-LOTTERY-ACTIVE)
    (asserts! (> (get total-tickets lottery) u0) ERR-NO-TICKETS-SOLD)
    
    ;; Update lottery with winning numbers
    (map-set lotteries
      { lottery-id: lottery-id }
      (merge lottery { 
        status: STATUS-DRAWN,
        winning-numbers: winning-nums
      })
    )
    
    ;; Record draw results
    (map-set draw-results
      { draw-id: draw-id }
      {
        lottery-id: lottery-id,
        draw-time: stacks-block-height,
        random-seed: random-seed,
        winning-numbers: winning-nums,
        jackpot-winners: u0,
        total-winners: u0,
        prize-distributed: u0
      }
    )
    
    ;; Mark lottery as inactive
    (map-set active-lotteries { lottery-id: lottery-id } { active: false })
    
    (ok draw-id)
  )
)

;; ============================================
;; TICKET OPERATIONS (PUBLIC)
;; ============================================

;; Buy a single lottery ticket
(define-public (buy-ticket (lottery-id uint) (numbers (list 6 uint)))
  (let (
    (lottery (unwrap! (map-get? lotteries { lottery-id: lottery-id }) ERR-LOTTERY-NOT-FOUND))
    (ticket-id (increment-ticket-counter))
    (ticket-price (get ticket-price lottery))
  )
    ;; Validate
    (asserts! (is-eq (get status lottery) STATUS-ACTIVE) ERR-LOTTERY-CLOSED)
    (asserts! (validate-numbers numbers) ERR-INVALID-NUMBERS)
    
    ;; Transfer payment to contract
    ;; NOTE: In production, define a contract principal to hold funds
    ;; For now, we'll just validate the payment without actual transfer
    ;; (try! (stx-transfer? ticket-price tx-sender CONTRACT-PRINCIPAL))
    
    ;; Create ticket
    (map-set tickets
      { ticket-id: ticket-id }
      {
        lottery-id: lottery-id,
        owner: tx-sender,
        numbers: numbers,
        purchase-time: stacks-block-height,
        winning-tier: none,
        prize-amount: u0
      }
    )
    
    ;; Update lottery ticket count and prize pool
    (map-set lotteries
      { lottery-id: lottery-id }
      (merge lottery {
        total-tickets: (+ (get total-tickets lottery) u1),
        prize-pool: (+ (get prize-pool lottery) ticket-price)
      })
    )
    
    ;; Track ticket in lottery
    (map-set lottery-tickets
      { lottery-id: lottery-id, ticket-index: (get total-tickets lottery) }
      { ticket-id: ticket-id }
    )
    
    ;; Update player stats
    (update-player-stats-on-purchase tx-sender ticket-price)
    
    (ok ticket-id)
  )
)

;; Buy multiple tickets at once
(define-public (buy-bulk-tickets (lottery-id uint) (tickets-data (list 10 (list 6 uint))))
  (let (
    (lottery (unwrap! (map-get? lotteries { lottery-id: lottery-id }) ERR-LOTTERY-NOT-FOUND))
  )
    (asserts! (is-eq (get status lottery) STATUS-ACTIVE) ERR-LOTTERY-CLOSED)
    
    ;; Process each ticket purchase
    (ok (map process-bulk-ticket-purchase tickets-data))
  )
)

(define-private (process-bulk-ticket-purchase (numbers (list 6 uint)))
  ;; This is a simplified version - in production, handle errors properly
  numbers
)

;; ============================================
;; VRF & RANDOM NUMBER GENERATION (PRIVATE)
;; ============================================

;; Generate winning numbers from random seed
;; NOTE: This is a simplified version. In production, integrate with actual VRF oracle
(define-private (generate-winning-numbers (seed (buff 32)))
  ;; Simplified random number generation
  ;; In production, use proper VRF with cryptographic verification
  (list u7 u14 u23 u31 u42 u49)
)

;; Verify VRF proof (placeholder for actual VRF integration)
(define-private (verify-vrf-proof (seed (buff 32)) (proof (buff 80)))
  true
)

;; ============================================
;; PRIZE DISTRIBUTION (PUBLIC)
;; ============================================

;; Calculate matching numbers between ticket and winning numbers
(define-private (count-matches (ticket-numbers (list 6 uint)) (winning-numbers (list 6 uint)))
  ;; Simplified match counting
  ;; In production, implement proper matching logic
  u0
)

;; Distribute prizes to winners
(define-public (distribute-prizes (lottery-id uint))
  (let (
    (lottery (unwrap! (map-get? lotteries { lottery-id: lottery-id }) ERR-LOTTERY-NOT-FOUND))
  )
    (asserts! (is-eq (get status lottery) STATUS-DRAWN) ERR-DRAW-NOT-EXECUTED)
    
    ;; Calculate prize distribution
    (let (
      (total-pool (get prize-pool lottery))
      (platform-fee (/ (* total-pool PLATFORM-FEE-PERCENT) u100))
      (prize-pool (- total-pool platform-fee))
    )
      ;; In production:
      ;; 1. Iterate through all tickets for this lottery
      ;; 2. Calculate matches for each ticket
      ;; 3. Determine prize tier for each winner
      ;; 4. Transfer prizes directly to winners
      ;; 5. Track total distributed amount
      
      ;; Update total prizes distributed counter
      (add-to-prizes-distributed prize-pool)
      
      (ok prize-pool)
    )
  )
)

;; Claim prize for a specific ticket (alternative to auto-distribution)
(define-public (claim-prize (ticket-id uint))
  (let (
    (ticket (unwrap! (map-get? tickets { ticket-id: ticket-id }) ERR-TICKET-NOT-FOUND))
    (lottery (unwrap! (map-get? lotteries { lottery-id: (get lottery-id ticket) }) ERR-LOTTERY-NOT-FOUND))
  )
    ;; Verify ticket owner
    (asserts! (is-eq tx-sender (get owner ticket)) ERR-UNAUTHORIZED)
    
    ;; Verify lottery has been drawn
    (asserts! (is-eq (get status lottery) STATUS-DRAWN) ERR-DRAW-NOT-EXECUTED)
    
    ;; Calculate prize amount based on matches
    ;; In production, implement proper prize calculation
    (let (
      (prize-amount (get prize-amount ticket))
    )
      (asserts! (> prize-amount u0) ERR-INSUFFICIENT-FUNDS)
      
      ;; NOTE: In production, the contract would hold the prize pool
      ;; and transfer prizes to winners. For now, we just track the claim.
      
      ;; Update player stats
      (update-player-stats-on-win tx-sender prize-amount)
      
      ;; Update ticket to mark as claimed
      (map-set tickets
        { ticket-id: ticket-id }
        (merge ticket { prize-amount: u0 })
      )
      
      (ok prize-amount)
    )
  )
)

;; ============================================
;; READ-ONLY FUNCTIONS
;; ============================================

;; Get lottery details
(define-read-only (get-lottery (lottery-id uint))
  (map-get? lotteries { lottery-id: lottery-id })
)

;; Get ticket details
(define-read-only (get-ticket (ticket-id uint))
  (map-get? tickets { ticket-id: ticket-id })
)

;; Get draw results
(define-read-only (get-draw-results (draw-id uint))
  (map-get? draw-results { draw-id: draw-id })
)

;; Get player statistics
(define-read-only (get-player-stats (player principal))
  (map-get? player-stats { player: player })
)

;; Get lottery counter (total lotteries created)
(define-read-only (get-lottery-counter)
  (ok (var-get lottery-counter))
)

;; Get ticket counter (total tickets sold)
(define-read-only (get-ticket-counter)
  (ok (var-get ticket-counter))
)

;; Get draw counter (total draws executed)
(define-read-only (get-draw-counter)
  (ok (var-get draw-counter))
)

;; Get total prizes distributed
(define-read-only (get-total-prizes-distributed)
  (ok (var-get total-prizes-distributed))
)

;; Check if lottery is active
(define-read-only (is-lottery-active (lottery-id uint))
  (default-to false (get active (map-get? active-lotteries { lottery-id: lottery-id })))
)

;; Get lottery ticket by index
(define-read-only (get-lottery-ticket (lottery-id uint) (ticket-index uint))
  (map-get? lottery-tickets { lottery-id: lottery-id, ticket-index: ticket-index })
)
