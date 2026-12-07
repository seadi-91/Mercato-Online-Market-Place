import type { LanguageCode } from "./translations";

export interface PayoutsTranslationDictionary {
  pageTitle: string;
  pageSubtitle: string;
  refresh: string;
  totalRegisteredVendors: string;
  sellersCount: string;
  suppliersCount: string;
  liveMerchantsInDb: string;
  grossSalesDb: string;
  exactSubtotalProducts: string;
  commissionPaid: string;
  takeRateDeducted: string;
  netAvailableVault: string;
  readyToDisburse: string;
  searchPlaceholder: string;
  allVendors: string;
  sellers: string;
  suppliers: string;
  payoutReady: string;
  swipeTableHint: string;
  colMerchantShop: string;
  colRoleVerification: string;
  colListedProducts: string;
  colOrders: string;
  colSoldSales: string;
  colCommission: string;
  colNetBalance: string;
  colBankDestination: string;
  colActions: string;
  transferPayout: string;
  viewProfile: string;
  copyPhone: string;
  copyBank: string;
  copyTin: string;
  modalTransferTitle: string;
  modalTransferSubtitle: string;
  availableBalanceInDb: string;
  enterPayoutAmount: string;
  shortcut25: string;
  shortcut50: string;
  shortcut100: string;
  remainingBalanceAfter: string;
  willRemainInDb: string;
  disbursementMemo: string;
  memoPlaceholder: string;
  securityNoticeTitle: string;
  securityNoticeDesc: string;
  cancel: string;
  authorizeOnChapa: string;
  connectingToChapa: string;
  paymentSuccessfulTitle: string;
  paymentSuccessfulSubtitle: string;
  transferredPayoutAmount: string;
  beneficiaryMerchant: string;
  destinationAccount: string;
  previousAvailableBalance: string;
  deductedFromAccount: string;
  newRemainingBalance: string;
  officialPaymentId: string;
  copyId: string;
  idCopied: string;
  emailStatementsDispatched: string;
  emailToMerchant: string;
  emailToAdmin: string;
  backToPayouts: string;
  viewUpdatedBalances: string;
  verifyingWithChapa: string;
  checkingStatus: string;
  payoutCancelledTitle: string;
  payoutCancelledDesc: string;
  dismiss: string;
  profileDetailsTitle: string;
  contactPerson: string;
  phoneNumber: string;
  emailAddress: string;
  tinNumber: string;
  location: string;
  kycStatus: string;
  payoutDestination: string;
  listedProducts: string;
  soldSalesDb: string;
  availablePayout: string;
  close: string;
  initiatePayout: string;
  noMerchantsFound: string;
  tryDifferentSearch: string;
  loadingRecords: string;
  grantWithdrawal: string;
  modalGrantTitle: string;
  modalGrantSubtitle: string;
  deliveryStatus: string;
  deliveredOrdersCount: string;
  totalOrdersCount: string;
  deliveredNetSales: string;
  escrowLocked: string;
  adminGrantedBalance: string;
  totalWithdrawn: string;
  grantAmount: string;
  grantAllDelivered: string;
  confirmDeliveryCheckbox: string;
  grantSuccess: string;
  pendingWithdrawalRequest: string;
  noPendingRequest: string;
  colDeliveryEscrow: string;
  colGrantedBalance: string;
  pendingRequestBadge: string;
  deliveryVerifiedNotice: string;
  onlyDeliveredEligible: string;
  viewHistory: string;
  modalHistoryTitle: string;
  tabWithdrawals: string;
  tabGrants: string;
  tabRequests: string;
  colRemainingBalance: string;
  colWithdrawnAmount: string;
  colGrantedAmount: string;
  colTxRef: string;
  colDateTime: string;
  noHistoryFound: string;
  withdrawableBalance: string;
}

export const PAYOUT_TRANSLATIONS: Record<LanguageCode, PayoutsTranslationDictionary> = {
  en: {
    pageTitle: "Sellers & Suppliers Payout Hub",
    pageSubtitle: "Merchant settlement, withdrawal governance, and payout disbursement portal.",
    refresh: "Refresh",
    totalRegisteredVendors: "Total Registered Vendors",
    sellersCount: "Sellers",
    suppliersCount: "Suppliers",
    liveMerchantsInDb: "Active verified merchants",
    grossSalesDb: "Gross Product Sales",
    exactSubtotalProducts: "Total volume of products sold",
    commissionPaid: "Commission Paid (3.5%)",
    takeRateDeducted: "Platform service fee",
    netAvailableVault: "Net Available Balance",
    readyToDisburse: "Ready for disbursement",
    searchPlaceholder: "Search by shop name, merchant, phone, email, TIN, or city...",
    allVendors: "All Vendors",
    sellers: "Sellers",
    suppliers: "Suppliers",
    payoutReady: "Payout Ready",
    swipeTableHint: "👉 Swipe horizontally to view all columns",
    colMerchantShop: "Merchant / Shop Info",
    colRoleVerification: "Role & Verification",
    colListedProducts: "Listed Products",
    colOrders: "Orders",
    colSoldSales: "Sold Products Sales (ETB)",
    colCommission: "Commission Paid (3.5%)",
    colNetBalance: "Net Available Balance",
    colBankDestination: "Bank Destination",
    colActions: "Actions",
    transferPayout: "Transfer Payout via Chapa",
    viewProfile: "View Full Profile",
    copyPhone: "Copy Phone Number",
    copyBank: "Copy Bank Account",
    copyTin: "Copy TIN Number",
    modalTransferTitle: "Disburse Vendor Payout via Chapa",
    modalTransferSubtitle: "Direct electronic payout settlement. Funds will be verified before deducting from balance.",
    availableBalanceInDb: "Available Balance",
    enterPayoutAmount: "Enter Payout Amount to Disburse (ETB)",
    shortcut25: "25% Quarter",
    shortcut50: "50% Half",
    shortcut100: "100% Full Balance",
    remainingBalanceAfter: "Remaining Balance after this Payout:",
    willRemainInDb: "will remain in balance",
    disbursementMemo: "Disbursement Memo / Notes",
    memoPlaceholder: "e.g. Sales payout disbursement via Chapa...",
    securityNoticeTitle: "🛡️ Secure Payment Protection Notice",
    securityNoticeDesc:
      "Funds will only be deducted and statements sent once payment is verified successfully on Chapa. If cancelled, no money is deducted.",
    cancel: "Cancel",
    authorizeOnChapa: "Authorize on Chapa Gateway",
    connectingToChapa: "Connecting to Chapa Gateway...",
    paymentSuccessfulTitle: "Payment Successful!",
    paymentSuccessfulSubtitle: "The payout disbursement was confirmed and verified via Chapa Payment Gateway.",
    transferredPayoutAmount: "Transferred Payout Amount",
    beneficiaryMerchant: "Beneficiary Merchant:",
    destinationAccount: "Destination Account:",
    previousAvailableBalance: "Previous Available Balance:",
    deductedFromAccount: "Deducted from Account:",
    newRemainingBalance: "New Net Available Balance in DB:",
    officialPaymentId: "Official Payment ID / Transaction Ref",
    copyId: "Copy ID",
    idCopied: "Payment ID copied to clipboard!",
    emailStatementsDispatched: "English Financial Statements Dispatched:",
    emailToMerchant: "To Merchant (Official Statement in English)",
    emailToAdmin: "To Platform Admin (Financial Audit Record)",
    backToPayouts: "Back to Sellers & Suppliers Payouts",
    viewUpdatedBalances: "Done & View Updated Balances",
    verifyingWithChapa: "Verifying Payment with Chapa Gateway...",
    checkingStatus: "Checking authorization status. Balance will only be deducted upon confirmed success.",
    payoutCancelledTitle: "Payout Transfer Cancelled / Incomplete",
    payoutCancelledDesc: "No funds were deducted. Merchant balance remains completely intact.",
    dismiss: "Dismiss",
    profileDetailsTitle: "Vendor Profile & Legal Credentials",
    contactPerson: "Contact Person",
    phoneNumber: "Phone Number",
    emailAddress: "Email Address",
    tinNumber: "TIN Number",
    location: "Location",
    kycStatus: "KYC Status",
    payoutDestination: "Payout Destination",
    listedProducts: "Listed Products",
    soldSalesDb: "Gross Sold Sales",
    availablePayout: "Available Payout",
    close: "Close",
    initiatePayout: "Initiate Payout",
    noMerchantsFound: "No merchants found matching your query",
    tryDifferentSearch: "Try modifying your search or filter options",
    loadingRecords: "Loading sellers and suppliers records...",
    grantWithdrawal: "Grant Withdrawal Clearance",
    modalGrantTitle: "Grant Merchant Withdrawal Permission",
    modalGrantSubtitle: "Verify customer delivery before granting withdrawal clearance. Merchants can only withdraw funds authorized by Admin.",
    deliveryStatus: "Customer Delivery Verification",
    deliveredOrdersCount: "Delivered Orders",
    totalOrdersCount: "Total Paid Orders",
    deliveredNetSales: "Delivered Net Eligible",
    escrowLocked: "Locked in Delivery Escrow",
    adminGrantedBalance: "Admin Granted (Withdrawable)",
    totalWithdrawn: "Total Withdrawn",
    grantAmount: "Amount to Grant (ETB)",
    grantAllDelivered: "Grant Full Delivered (100%)",
    confirmDeliveryCheckbox: "I confirm that I verified delivery of ordered goods to the customer.",
    grantSuccess: "Withdrawal clearance granted successfully!",
    pendingWithdrawalRequest: "Pending Withdrawal Request",
    noPendingRequest: "No pending withdrawal request",
    colDeliveryEscrow: "Delivery & Escrow Status",
    colGrantedBalance: "Admin Granted Balance",
    pendingRequestBadge: "Requested",
    deliveryVerifiedNotice: "Delivery Confirmed",
    onlyDeliveredEligible: "Funds are held in escrow until goods are physically delivered to customer.",
    viewHistory: "View History",
    modalHistoryTitle: "Settlement & Withdrawal History",
    tabWithdrawals: "Withdrawals History",
    tabGrants: "Admin Grants History",
    tabRequests: "Withdrawal Requests",
    colRemainingBalance: "Remaining Balance",
    colWithdrawnAmount: "Withdrawn Amount",
    colGrantedAmount: "Granted Amount",
    colTxRef: "Reference / TxRef",
    colDateTime: "Date & Time",
    noHistoryFound: "No transaction records found.",
    withdrawableBalance: "Available to Withdraw",
  },

  am: {
    pageTitle: "የሻጮች እና አቅራቢዎች የክፍያ ማዕከል",
    pageSubtitle: "የነጋዴዎች ክፍያ አፈጻጸም፣ የገንዘብ ማውጣት ፍቃድ እና የሂሳብ ማጣሪያ መድረክ።",
    refresh: "አድስ",
    totalRegisteredVendors: "ጠቅላላ የተመዘገቡ ነጋዴዎች",
    sellersCount: "ሻጮች",
    suppliersCount: "አቅራቢዎች",
    liveMerchantsInDb: "ንቁ የተረጋገጡ ነጋዴዎች",
    grossSalesDb: "ጠቅላላ የምርት ሽያጭ",
    exactSubtotalProducts: "የተሸጡ ምርቶች ድምር",
    commissionPaid: "የተከፈለ ኮሚሽን (3.5%)",
    takeRateDeducted: "የፕላትፎርም የአገልግሎት ክፍያ",
    netAvailableVault: "የተጣራ ቀሪ ሂሳብ",
    readyToDisburse: "ለክፍያ የተዘጋጀ ቀሪ ሂሳብ",
    searchPlaceholder: "በሱቅ ስም፣ ስልክ ቁጥር፣ ኢሜይል፣ ታክስ መለያ (TIN) ወይም ከተማ ይፈልጉ...",
    allVendors: "ሁሉም ነጋዴዎች",
    sellers: "የችርቻሮ ሻጮች",
    suppliers: "የጅምላ አቅራቢዎች",
    payoutReady: "ክፍያ ዝግጁ",
    swipeTableHint: "👉 ወደ ጎን በማንሸራተት ሙሉውን መረጃ ይመልከቱ",
    colMerchantShop: "የነጋዴ እና የሱቅ መረጃ",
    colRoleVerification: "ሚና እና ማረጋገጫ",
    colListedProducts: "የተመዘገቡ ምርቶች",
    colOrders: "ትዕዛዞች",
    colSoldSales: "የተሸጡ ምርቶች ዋጋ (ETB)",
    colCommission: "የተከፈለ ኮሚሽን (3.5%)",
    colNetBalance: "የተጣራ ቀሪ ሂሳብ",
    colBankDestination: "የባንክ መረጃ",
    colActions: "እርምጃዎች",
    transferPayout: "በቻፓ ገንዘብ አስተላልፍ (Payout)",
    viewProfile: "የነጋዴውን ሙሉ መረጃ ተመልከት",
    copyPhone: "ስልክ ቁጥር ቅዳ",
    copyBank: "የባንክ ሂሳብ ቁጥር ቅዳ",
    copyTin: "የታክስ መለያ (TIN) ቅዳ",
    modalTransferTitle: "ለነጋዴው በቻፓ ክፍያ ማስተላለፊያ",
    modalTransferSubtitle: "ቀጥታ የኤሌክትሮኒክ ክፍያ። ገንዘቡ የሚቀነሰው በቻፓ ሲረጋገጥ ብቻ ነው።",
    availableBalanceInDb: "ያለ ቀሪ ሂሳብ",
    enterPayoutAmount: "የሚተላለፈውን የብር መጠን ያስገቡ (ETB)",
    shortcut25: "25% አንድ አራተኛ",
    shortcut50: "50% ግማሽ",
    shortcut100: "100% ሙሉ ቀሪ ሂሳብ",
    remainingBalanceAfter: "ከዚህ ክፍያ በኋላ የሚቀረው ቀሪ ሂሳብ፦",
    willRemainInDb: "በቀሪ ሂሳብ ውስጥ ይቀራል",
    disbursementMemo: "የክፍያ ማስታወሻ / ዝርዝር",
    memoPlaceholder: "ለምሳሌ፦ የወሩ የሽያጭ ክፍያ በቻፓ በኩል...",
    securityNoticeTitle: "🛡️ የክፍያ ጥበቃ እና ደህንነት ማስታወቂያ",
    securityNoticeDesc:
      "ገንዘቡ የሚቀነሰው እና የክፍያ ማረጋገጫ የሚላከው በቻፓ ላይ ክፍያው በተሳካ ሁኔታ ሲጠናቀቅ ብቻ ነው! ክፍያውን ከሰረዙት ምንም ገንዘብ አይቀነስም።",
    cancel: "ሰርዝ",
    authorizeOnChapa: "በቻፓ ጌትዌይ ፍቀድ (Authorize)",
    connectingToChapa: "ወደ ቻፓ ጌትዌይ በማገናኘት ላይ...",
    paymentSuccessfulTitle: "ክፍያው በተሳካ ሁኔታ ተጠናቋል!",
    paymentSuccessfulSubtitle: "የክፍያ ዝውውሩ በቻፓ የክፍያ መተላለፊያ በኩል ተረጋግጦ በተሳካ ሁኔታ ተፈጽሟል።",
    transferredPayoutAmount: "የተላለፈው የክፍያ መጠን",
    beneficiaryMerchant: "ተጠቃሚ ነጋዴ/ሱቅ፦",
    destinationAccount: "የተላለፈበት የባንክ ሂሳብ፦",
    previousAvailableBalance: "የቀድሞ ቀሪ ሂሳብ፦",
    deductedFromAccount: "ከሂሳቡ የተቀነሰ፦",
    newRemainingBalance: "አዲስ የቀረ የተጣራ ቀሪ ሂሳብ፦",
    officialPaymentId: "የትራንዛክሽን መለያ ቁጥር (Payment ID / TxRef)",
    copyId: "ኮፒ አድርግ",
    idCopied: "የትራንዛክሽን መለያ ቁጥሩ ተቀድቷል!",
    emailStatementsDispatched: "የእንግሊዝኛ የክፍያ ደረሰኞች ተልከዋል፦",
    emailToMerchant: "ለነጋዴው (ኦፊሴላዊ የክፍያ ደረሰኝ በእንግሊዝኛ)",
    emailToAdmin: "ለፕላትፎርም አድሚን (የፋይናንስ ኦዲት መዝገብ)",
    backToPayouts: "ወደ ሻጮችና አቅራቢዎች ክፍያ ገጽ ተመለስ (ተመለስ)",
    viewUpdatedBalances: "ተጠናቋል & አዲሱን ሂሳብ ተመልከት",
    verifyingWithChapa: "ክፍያውን ከቻፓ ጌትዌይ ጋር በማረጋገጥ ላይ...",
    checkingStatus: "የፍቃድ ሁኔታን በመፈተሽ ላይ። ገንዘቡ የሚቀነሰው ክፍያው ሲረጋገጥ ብቻ ነው።",
    payoutCancelledTitle: "የክፍያ ዝውውሩ ተሰርዟል ወይም አልተጠናቀቀም",
    payoutCancelledDesc: "በቻፓ ላይ ክፍያ ስላልተፈጸመ ከነጋዴው ሂሳብ ምንም ገንዘብ አልተቀነሰም (ቀሪ ሂሳቡ አልተነካም)።",
    dismiss: "አስወግድ",
    profileDetailsTitle: "የነጋዴው ሙሉ መረጃ እና ህጋዊ ሰነዶች",
    contactPerson: "የእውቂያ ሰው",
    phoneNumber: "ስልክ ቁጥር",
    emailAddress: "ኢሜይል አድራሻ",
    tinNumber: "የታክስ መለያ (TIN)",
    location: "አድራሻ / ከተማ",
    kycStatus: "የKYC ማረጋገጫ ሁኔታ",
    payoutDestination: "የክፍያ መዳረሻ ባንክ",
    listedProducts: "የተመዘገቡ ምርቶች",
    soldSalesDb: "የተሸጡ ሽያጮች",
    availablePayout: "ዝግጁ ክፍያ",
    close: "ዝጋ",
    initiatePayout: "ክፍያ ጀምር",
    noMerchantsFound: "የተፈለገው ነጋዴ አልተገኘም",
    tryDifferentSearch: "እባክዎ የተለየ የፍለጋ ቃል ወይም ማጣሪያ ይሞክሩ",
    loadingRecords: "የሻጮች እና አቅራቢዎች መረጃ በመጫን ላይ...",
    grantWithdrawal: "የውዝድሮው ፈቃድ ስጥ (Grant)",
    modalGrantTitle: "የነጋዴውን የውዝድሮው ፈቃድ መስጫ",
    modalGrantSubtitle: "የታዘዙት ዕቃዎች ለደንበኛው በአግባቡ መድረሳቸውን አረጋግጠው ውዝድሮው እንዲያደርጉ ይፍቀዱ። እርስዎ እስካልፈቀዱ ድረስ ነጋዴው ገንዘብ ማውጣት አይችልም።",
    deliveryStatus: "የደንበኛ ዕቃ መድረስ ማረጋገጫ",
    deliveredOrdersCount: "ለደንበኛ የደረሱ ትዕዛዞች",
    totalOrdersCount: "ጠቅላላ የተከፈሉ ትዕዛዞች",
    deliveredNetSales: "የደረሱ ዕቃዎች የተጣራ ዋጋ",
    escrowLocked: "በኤስክሮው የተቆለፈ (የዕቃ መድረስ በመጠባበቅ ላይ)",
    adminGrantedBalance: "በአድሚን የተፈቀደ (ለውዝድሮው ዝግጁ)",
    totalWithdrawn: "ጠቅላላ የወጣ (ውዝድሮው የተደረገ)",
    grantAmount: "የሚፈቀደው የብር መጠን (ETB)",
    grantAllDelivered: "ሙሉ የደረሰውን ፍቀድ (100%)",
    confirmDeliveryCheckbox: "ዕቃዎቹ ለደንበኛ በአግባቡ መድረሳቸውን እንዳረጋገጥኩ አረጋግጣለሁ።",
    grantSuccess: "የውዝድሮው ፈቃድ በተሳካ ሁኔታ ተሰጥቷል!",
    pendingWithdrawalRequest: "የቀረበ የውዝድሮው ጥያቄ",
    noPendingRequest: "ምንም የቀረበ የውዝድሮው ጥያቄ የለም",
    colDeliveryEscrow: "የዕቃ መድረስ & ኤስክሮው",
    colGrantedBalance: "በአድሚን የተፈቀደ ቀሪ ሂሳብ",
    pendingRequestBadge: "ጥያቄ ቀርቧል",
    deliveryVerifiedNotice: "ዕቃው ደርሷል (የተረጋገጠ)",
    onlyDeliveredEligible: "ዕቃው ለደንበኛ መድረሱ እስካልተረጋገጠ ድረስ ገንዘቡ በኤስክሮው ውስጥ ይቆለፋል።",
    viewHistory: "የገንዘብ ታሪክ ተመልከት",
    modalHistoryTitle: "የነጋዴው የክፍያ እና የገንዘብ ማውጣት ታሪክ",
    tabWithdrawals: "የወጡ ገንዘቦች ታሪክ",
    tabGrants: "የአድሚን ፍቃዶች ታሪክ",
    tabRequests: "የቀረቡ የገንዘብ ጥያቄዎች",
    colRemainingBalance: "ቀሪ ሂሳብ (Remaining)",
    colWithdrawnAmount: "የወጣው መጠን",
    colGrantedAmount: "የተፈቀደው መጠን",
    colTxRef: "የማጣቀሻ ቁጥር (TxRef)",
    colDateTime: "ቀን እና ሰዓት",
    noHistoryFound: "ምንም የተመዘገበ የገንዘብ ዝውውር መረጃ የለም።",
    withdrawableBalance: "አሁን ማውጣት የሚችሉት",
  },

  om: {
    pageTitle: "Wiirtuu Kaffaltii Daldaltootaa & Dhiyeessitootaa",
    pageSubtitle: "Sirna bulchiinsa kaffaltii, mirkaneessa baasii fi herrega daldaltootaa.",
    refresh: "Haaromsi",
    totalRegisteredVendors: "Waliigala Daldaltoota Galmaa'an",
    sellersCount: "Daldaltoota",
    suppliersCount: "Dhiyeessitoota",
    liveMerchantsInDb: "Daldaltoota socho'oo mirkanaa'an",
    grossSalesDb: "Waliigala Gurgurtaa Oomishaa",
    exactSubtotalProducts: "Gurgurtaa oomishaalee sirrii",
    commissionPaid: "Komishinii Kaffalame (%3.5)",
    takeRateDeducted: "Kaffaltii tajaajila waltajjii",
    netAvailableVault: "Hafna Herrega Qulqulluu",
    readyToDisburse: "Kaffaltiif kan qophaa'e",
    searchPlaceholder: "Maqaa suuqii, bilbila, e-meelii, TIN ykn magaalaan barbaadi...",
    allVendors: "Daldaltoota Hunda",
    sellers: "Daldaltoota Qinxaaboo",
    suppliers: "Dhiyeessitoota Jumlaa",
    payoutReady: "Kaffaltiif Qophii",
    swipeTableHint: "👉 Odeeffannoo guutuu arguuf gara cinaatti daddabarsaa",
    colMerchantShop: "Oodeeffannoo Daldalaa & Suuqii",
    colRoleVerification: "Gahee & Mirkaneessa",
    colListedProducts: "Oomishaalee Galmaa'an",
    colOrders: "Ajajoota",
    colSoldSales: "Gurgurtaa Oomishaa (ETB)",
    colCommission: "Komishinii Kaffalame (%3.5)",
    colNetBalance: "Hafna Herrega Qulqulluu",
    colBankDestination: "Herrega Baankii",
    colActions: "Tarkaanfii",
    transferPayout: "Kaffaltii Chapaan Dabarsi",
    viewProfile: "Piroofaayilii Guutuu Ilaali",
    copyPhone: "Lakk. Bilbilaa Waraabi",
    copyBank: "Herrega Baankii Waraabi",
    copyTin: "Lakk. TIN Waraabi",
    modalTransferTitle: "Kaffaltii Daldalaa Chapaan Dabarsuu",
    modalTransferSubtitle: "Kaffaltii elektirooniksii kallattii. Hafna herregaa irraa kan hir'atu Chapaan yoo mirkanaaye qofa.",
    availableBalanceInDb: "Hafna Herregaa",
    enterPayoutAmount: "Hamma kaffaltii dabarfamu galchaa (ETB)",
    shortcut25: "%25 Kurmaana",
    shortcut50: "%50 Walakkaa",
    shortcut100: "%100 Hafna Guutuu",
    remainingBalanceAfter: "Kaffaltii kana booda kan hafu:",
    willRemainInDb: "Hafna keessatti hafa",
    disbursementMemo: "Yaadannoo Kaffaltii / Ibsa",
    memoPlaceholder: "Fkn: Kaffaltii gurgurtaa Chapaan...",
    securityNoticeTitle: "🛡️ Eegumsaafi Nageenya Kaffaltii",
    securityNoticeDesc:
      "Herregni kan hir'atu kaffaltiin Chapa irratti yoo milkaa'e qofaadha! Kaffaltichi yoo haqame herregni hin tuqamu.",
    cancel: "Dhiisi",
    authorizeOnChapa: "Chapa Gateway irratti Eeyyami",
    connectingToChapa: "Gara Chapa Gatewaytti walqunnamaa jira...",
    paymentSuccessfulTitle: "Kaffaltiin Milkaa'inaan Xumurameera!",
    paymentSuccessfulSubtitle: "Kaffaltiin karaa Chapa Payment Gateway mirkanaa'ee milkaa'inaan xumurameera.",
    transferredPayoutAmount: "Hamma Kaffaltii Dabarfame",
    beneficiaryMerchant: "Daldalaa Fayyadamaa:",
    destinationAccount: "Herrega Baankii Itti Dabarfame:",
    previousAvailableBalance: "Hafna Herregaa Duraanii:",
    deductedFromAccount: "Herrega irraa kan hir'ifame:",
    newRemainingBalance: "Hafna Qulqulluu Haaraa:",
    officialPaymentId: "Koodii Kaffaltii / TxRef",
    copyId: "Koodii Waraabi",
    idCopied: "Koodiin kaffaltii waraabameera!",
    emailStatementsDispatched: "Waraqaan Kaffaltii Afaan Ingiliffaan Ergameera:",
    emailToMerchant: "Gara Daldalaatti (Nagahee seeraa)",
    emailToAdmin: "Gara Bulchaa Waltajjiitti (Galmee oodiitii)",
    backToPayouts: "Gara Kaffaltii Daldaltootaatti Deebi'i (Deebi'i)",
    viewUpdatedBalances: "Xumurame & Hafna Haaraa Ilaali",
    verifyingWithChapa: "Kaffaltii Chapa Gateway waliin mirkaneessaa jira...",
    checkingStatus: "Haala eeyyamaa qorachaa jira. Mirkanaa'uun dura herregni hin hir'atu.",
    payoutCancelledTitle: "Kaffaltiin Haqameera ykn Hin Xumuramne",
    payoutCancelledDesc: "Chapa irratti kaffaltiin waan hin raawwatamneef herregni daldalaa hin tuqamne.",
    dismiss: "Dhiisi",
    profileDetailsTitle: "Piroofaayilii Daldalaafi Ragaa Seeraa",
    contactPerson: "Nama Qunnamtii",
    phoneNumber: "Lakk. Bilbilaa",
    emailAddress: "Teessoo E-meelii",
    tinNumber: "Lakk. TIN",
    location: "Bakka / Magaalaa",
    kycStatus: "Haala KYC",
    payoutDestination: "Baankii Kaffaltiin Itti Dhangala'u",
    listedProducts: "Oomishaalee Galmaa'an",
    soldSalesDb: "Gurgurtaa Gurgurame",
    availablePayout: "Kaffaltii Qophii",
    close: "Cufi",
    initiatePayout: "Kaffaltii Jalqabi",
    noMerchantsFound: "Daldalaan barbaaddan hin argamne",
    tryDifferentSearch: "Mee jecha biraatiin barbaadaa",
    loadingRecords: "Galmeen daldaltootaa fe'amaa jira...",
    grantWithdrawal: "Hayyama Baasii Kenni (Grant)",
    modalGrantTitle: "Hayyama Baasii Daldalaa Mirkaneessuu",
    modalGrantSubtitle: "Ajajoonni maamiltoota qaqqabuu isaanii mirkaneessuun baasii hayyamaa. Hanga admin hin hayyamnetti daldalaan baasii gochuu hin danda'u.",
    deliveryStatus: "Mirkaneessa Dhaqqabbi Maamilaa",
    deliveredOrdersCount: "Ajajoota Dhaqqaban",
    totalOrdersCount: "Waliigala Ajajoota Kaffalaman",
    deliveredNetSales: "Gatii Qulqulluu Ajajoota Dhaqqabanii",
    escrowLocked: "Iskuuroo Keessatti Cufame (Dhaqqabbi Eeggata)",
    adminGrantedBalance: "Admin Kan Hayyame (Baasiif Qophii)",
    totalWithdrawn: "Waliigala Baafame",
    grantAmount: "Hanga Hayyamamu (ETB)",
    grantAllDelivered: "Hunda Dhaqqabe Hayyami (100%)",
    confirmDeliveryCheckbox: "Oomishoonni maamila qaqqabuu isaanii mirkaneessuu koo nan mirkaneessa.",
    grantSuccess: "Hayyamni baasii milkaa'inaan kennameera!",
    pendingWithdrawalRequest: "Gaaffii Baasii Eeggatu",
    noPendingRequest: "Gaaffiin baasii hin jiru",
    colDeliveryEscrow: "Dhaqqabbi & Iskuuroo",
    colGrantedBalance: "Hafna Admin Hayyame",
    pendingRequestBadge: "Gaafatameera",
    deliveryVerifiedNotice: "Dhaqqabbiin Mirkanaa'eera",
    onlyDeliveredEligible: "Oomishni maamila dhaqqabuun isaa mirkanaa'uun dura maallaqni iskuuroo keessatti cufama.",
    viewHistory: "Seenaa Ilaalaa",
    modalHistoryTitle: "Seenaa Baasii fi Kaffaltii Daldalaa",
    tabWithdrawals: "Seenaa Qarshii Baafamee",
    tabGrants: "Seenaa Hayyama Adimii",
    tabRequests: "Gaaffilee Baasii",
    colRemainingBalance: "Haftee Herregaa",
    colWithdrawnAmount: "Hanga Baafame",
    colGrantedAmount: "Hanga Hayyamame",
    colTxRef: "Lakkoofsa TxRef",
    colDateTime: "Guyyaa fi Sa'aatii",
    noHistoryFound: "Galmeen seenaa hin jiru.",
    withdrawableBalance: "Amma Baasuuf Kan Qophaa'e",
  },

  ti: {
    pageTitle: "ናይ ሸየጥትን ኣቕረብትን ናይ ክፍሊት ማእከል",
    pageSubtitle: "ናይ ነጋዶ ክፍሊት ምሕደራ፣ ናይ ምውጻእ ፍቓድን ምጽራይ ሚዛንን መድረኽ።",
    refresh: "ሓድስ",
    totalRegisteredVendors: "ጠቕላላ ዝተመዝገቡ ነጋዶ",
    sellersCount: "ሸየጥቲ",
    suppliersCount: "ኣቕረብቲ",
    liveMerchantsInDb: "ንጡፋት ዝተረጋገጹ ነጋዶ",
    grossSalesDb: "ጠቕላላ ናይ ፍርያት ሽያጥ",
    exactSubtotalProducts: "ድምር ናይ ዝተሸጡ ፍርያት",
    commissionPaid: "ዝተኸፍለ ኮሚሽን (3.5%)",
    takeRateDeducted: "ናይ ፕላትፎርም ክፍሊት ኣገልግሎት",
    netAvailableVault: "ጽሩይ ዝተረፈ ሚዛን",
    readyToDisburse: "ንክፍሊት ዝተዳለወ ሚዛን",
    searchPlaceholder: "ብሽም ዱኳን፣ ስልኪ፣ ኢመይል፣ ቲን (TIN) ወይ ከተማ ድለዩ...",
    allVendors: "ኩሎም ነጋዶ",
    sellers: "ሸየጥቲ ታክን",
    suppliers: "ኣቕረብቲ ጅምላ",
    payoutReady: "ንክፍሊት ድሉው",
    swipeTableHint: "👉 ሙሉእ ሓበሬታ ንምርኣይ ብጎኒ ኣንሸራትቱ",
    colMerchantShop: "ሓበሬታ ነጋዳይን ዱኳንን",
    colRoleVerification: "ተራን ምርግጋጽን",
    colListedProducts: "ዝተመዝገቡ ፍርያት",
    colOrders: "ትእዛዛት",
    colSoldSales: "ዋጋ ዝተሸጡ ፍርያት (ETB)",
    colCommission: "ዝተኸፍለ ኮሚሽን (3.5%)",
    colNetBalance: "ጽሩይ ዝተረፈ ሚዛን",
    colBankDestination: "ሓበሬታ ባንኪ",
    colActions: "ተግባራት",
    transferPayout: "ብቻፓ ክፍሊት ኣመሓላልፍ",
    viewProfile: "ናይ ነጋዳይ መገለጺ ርአ",
    copyPhone: "ቁጽሪ ስልኪ ቅዳሕ",
    copyBank: "ቁጽሪ ባንኪ ቅዳሕ",
    copyTin: "ቲን (TIN) ቅዳሕ",
    modalTransferTitle: "ንነጋዳይ ብቻፓ ክፍሊት ምምሕልላፍ",
    modalTransferSubtitle: "ቀጥታዊ ኤለክትሮኒካዊ ክፍሊት። ካብ ሚዛን ዝቕነስ ብቻፓ ምስ ዝረጋገጽ ጥራይ እዩ።",
    availableBalanceInDb: "ዘሎ ዝተረፈ ሚዛን",
    enterPayoutAmount: "ዝመሓላለፍ መጠን ገንዘብ ኣእትዉ (ETB)",
    shortcut25: "25% ርብዒ",
    shortcut50: "50% ፍርቂ",
    shortcut100: "100% ሙሉእ ሚዛን",
    remainingBalanceAfter: "ድሕሪ እዚ ክፍሊት ዝተርፍ ሚዛን፦",
    willRemainInDb: "ኣብ ዝተረፈ ሚዛን ይተርፍ",
    disbursementMemo: "ናይ ክፍሊት መዘኻኸሪ / መግለጺ",
    memoPlaceholder: "ንኣብነት፦ ናይ ወርሒ ሽያጥ ብቻፓ...",
    securityNoticeTitle: "🛡️ ናይ ክፍሊት ድሕንነት መተሓሳሰቢ",
    securityNoticeDesc:
      "ገንዘብ ዝቕነስን መረጋገጺ ዝለኣኽን ክፍሊት ብቻፓ ብዓወት ምስ ዝዛዘም ጥራይ እዩ! እንተተሰሪዙ ገንዘብ ኣይቕነስን።",
    cancel: "ሰርዝ",
    authorizeOnChapa: "ብቻፓ ፍቐድ (Authorize)",
    connectingToChapa: "ናብ ቻፓ ይተኣሳሰር ኣሎ...",
    paymentSuccessfulTitle: "ክፍሊት ብዓወት ተዛዚሙ!",
    paymentSuccessfulSubtitle: "እቲ ዝውውር ብቻፓ ኣቢሉ ተረጋጊጹ ብዓወት ተፈጺሙ ኣሎ።",
    transferredPayoutAmount: "ዝተመሓላለፈ መጠን ክፍሊት",
    beneficiaryMerchant: "ተጠቃሚ ነጋዳይ፦",
    destinationAccount: "ዝተመሓላለፈሉ ሕሳብ ባንኪ፦",
    previousAvailableBalance: "ናይ ቀደም ዝነበረ ሚዛን፦",
    deductedFromAccount: "ካብ ሕሳብ ዝተቐነሰ፦",
    newRemainingBalance: "ሓድሽ ዝተረፈ ጽሩይ ሚዛን፦",
    officialPaymentId: "ናይ ትራንዛክሽን ቁጽሪ (Payment ID / TxRef)",
    copyId: "ቅዳሕ",
    idCopied: "ናይ ትራንዛክሽን ቁጽሪ ተቐዲሑ!",
    emailStatementsDispatched: "ናይ ክፍሊት ቅብሊት ብእንግሊዝኛ ተላኢኹ ኣሎ፦",
    emailToMerchant: "ንነጋዳይ (ሕጋዊ ቅብሊት ብእንግሊዝኛ)",
    emailToAdmin: "ንኣድሚን (ናይ ኦዲት መዝገብ)",
    backToPayouts: "ናብ ናይ ሸየጥትን ኣቕረብትን ክፍሊት ተመለስ (ተመለስ)",
    viewUpdatedBalances: "ተዛዚሙ & ዝተመዓራረየ ሚዛን ርአ",
    verifyingWithChapa: "ምስ ቻፓ ይረጋገጽ ኣሎ...",
    checkingStatus: "ኩነታት ፍቓድ ይምርምር ኣሎ።",
    payoutCancelledTitle: "ዝውውር ክፍሊት ተሰሪዙ ወይ ኣይተዛዘመን",
    payoutCancelledDesc: "ብቻፓ ክፍሊት ስለዘይተፈጸመ ካብ ሚዛን ነጋዳይ ዝተቐነሰ ገንዘብ የለን።",
    dismiss: "ኣወግድ",
    profileDetailsTitle: "ናይ ነጋዳይ መገለጺን ሕጋዊ ሰነዳትን",
    contactPerson: "ዝርከብ ሰብ",
    phoneNumber: "ቁጽሪ ስልኪ",
    emailAddress: "ኢመይል ኣድራሻ",
    tinNumber: "ቲን (TIN)",
    location: "ቦታ / ከተማ",
    kycStatus: "ኩነታት KYC",
    payoutDestination: "መቐበሊ ባንኪ",
    listedProducts: "ዝተመዝገቡ ፍርያት",
    soldSalesDb: "ዝተሸጡ",
    availablePayout: "ድሉው ክፍሊት",
    close: "ዕጾ",
    initiatePayout: "ክፍሊት ጀምር",
    noMerchantsFound: "ዝተደለየ ነጋዳይ ኣይተረኽበን",
    tryDifferentSearch: "ዝተፈልየ ቃል ፈትኑ",
    loadingRecords: "ናይ ሸየጥትን ኣቕረብትን መዝገብ ይጽዕን ኣሎ...",
    grantWithdrawal: "ናይ ውዝድሮው ፍቓድ ሃብ (Grant)",
    modalGrantTitle: "ናይ ነጋዳይ ውዝድሮው ፍቓድ ምሃብ",
    modalGrantSubtitle: "ዝተኣዘዙ ኣቑሑት ንዓማዊል ምብጻሖም ብምርግጋጽ ናይ ውዝድሮው ፍቓድ ሃቡ። ኣድሚን ክሳብ ዘይፈቐደ ነጋዳይ ገንዘብ ከውጽእ ኣይኽእልን።",
    deliveryStatus: "ናይ ዓሚል ኣቕሓ ምብጻሕ ምርግጋጽ",
    deliveredOrdersCount: "ንዓሚል ዝበጽሑ ትእዛዛት",
    totalOrdersCount: "ጠቕላላ ዝተኸፍሉ ትእዛዛት",
    deliveredNetSales: "ናይ ዝበጽሑ ኣቑሑት ዝተጻረየ ዋጋ",
    escrowLocked: "ኣብ እስክሮው ዝተዓሸገ (ምብጻሕ ዝጽበ)",
    adminGrantedBalance: "ብኣድሚን ዝተፈቕደ (ንውዝድሮው ድሉው)",
    totalWithdrawn: "ጠቕላላ ዝወጸ",
    grantAmount: "ዝፍቀድ መጠን ገንዘብ (ETB)",
    grantAllDelivered: "ምሉእ ዝበጽሐ ፍቐድ (100%)",
    confirmDeliveryCheckbox: "ኣቑሑት ንዓሚል ብትኽክል ምብጻሖም ከምዘረጋገጽኩ የረጋግጽ።",
    grantSuccess: "ናይ ውዝድሮው ፍቓድ ብዓወት ተዋሂቡ!",
    pendingWithdrawalRequest: "ዝቐረበ ናይ ውዝድሮው ሕቶ",
    noPendingRequest: "ዝኾነ ናይ ውዝድሮው ሕቶ የለን",
    colDeliveryEscrow: "ምብጻሕ & እስክሮው",
    colGrantedBalance: "ብኣድሚን ዝተፈቕደ ሚዛን",
    pendingRequestBadge: "ሕቶ ቀሪቡ",
    deliveryVerifiedNotice: "ምብጻሑ ዝተረጋገጸ",
    onlyDeliveredEligible: "ኣቕሓ ንዓሚል ምብጻሑ ክሳብ ዘይተረጋገጸ ገንዘብ ኣብ እስክሮው ተዓሺጉ ይጸንሕ።",
    viewHistory: "ታሪኽ ርአ",
    modalHistoryTitle: "ናይ ነጋዳይ ውዝድሮውን ክፍሊትን ታሪኽ",
    tabWithdrawals: "ናይ ዝወጹ ገንዘባት ታሪኽ",
    tabGrants: "ናይ ኣድሚን ፍቓዳት ታሪኽ",
    tabRequests: "ዝቐረቡ ናይ ውዝድሮው ሕቶታት",
    colRemainingBalance: "ተረፍ ሕሳብ",
    colWithdrawnAmount: "ዝወጸ መጠን",
    colGrantedAmount: "ዝተፈቕደ መጠን",
    colTxRef: "መወከሲ TxRef",
    colDateTime: "ዕለትን ሰዓትን",
    noHistoryFound: "ዝተመዝገበ ታሪኽ ትራንዛክሽን የለን።",
    withdrawableBalance: "ሕጂ ንምውጻእ ድሉው",
  },
};
