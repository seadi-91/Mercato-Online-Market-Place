"use client";

import type { LanguageCode } from "./translations";
import { useTranslation } from "@/store/language-store";

export interface SellerTranslationDictionary {
  // Navigation & Topbar
  navGroupPerformance: string;
  navGroupSourcing: string;
  navGroupCatalog: string;
  navGroupOrders: string;
  navGroupReputation: string;

  navOverview: string;
  navWholesaleSourcing: string;
  navProducts: string;
  navAddProduct: string;
  navOrders: string;
  navPayouts: string;
  navSubscriptions: string;
  navReviews: string;
  navSettings: string;

  verifiedMerchantBadge: string;
  sourceWholesaleCargoBtn: string;
  sellerRoleBadge: string;
  logoutBtn: string;
  collapseSidebar: string;
  expandSidebar: string;

  topbarSearchPlaceholder: string;
  availableEscrowBadge: string;
  merchantAlertsTitle: string;
  actionableAlertsCount: string;
  ordersAwaitingPickup: string;
  ordersAwaitingPickupDesc: string;
  lowStockAlerts: string;
  lowStockAlertsDesc: string;
  storeProfile: string;
  signOut: string;
  loggedOutToast: string;
  activeMerchantPlan: string;
  refreshDataBtn: string;
  refreshDataSuccess: string;
  signedOutSuccess: string;

  // Mobile Bottom Nav
  bottomNavOverview: string;
  bottomNavProducts: string;
  bottomNavPostItem: string;
  bottomNavOrders: string;
  bottomNavMenu: string;

  // Overview Wholesale Sourcing Banner
  restockBannerTitle: string;
  restockBannerBadge: string;
  restockBannerDesc: string;
  buyWholesaleCargoBtn: string;

  // Top Operational Banner
  dashboardTitle: string;
  liveBackendBadge: string;
  connectingBadge: string;
  telemetrySubtitle: string;
  refreshBtn: string;

  // 5 Quick Metric Cards
  cardProductsTitle: string;
  cardProductsBadge: string;
  cardProductsDesc: string;

  cardGrossSalesTitle: string;
  cardGrossSalesDesc: string;

  cardOrdersTitle: string;
  cardOrdersNewBadge: string;
  cardOrdersDesc: string;

  cardInEscrowTitle: string;
  cardInEscrowDesc: string;

  cardAvailablePayoutTitle: string;
  cardWithdrawBtn: string;
  cardAvailablePayoutDesc: string;

  // Sales Velocity & Chart Controls
  salesVelocityTitle: string;
  salesVelocitySubtitle: string;
  modeProducts: string;
  modeGateways: string;
  modeTimeline: string;

  // Posted vs Sold 4-Metric Ribbon
  ribbonPostedTitle: string;
  ribbonUnitsListed: string;
  ribbonAcrossItems: string;

  ribbonSoldTitle: string;
  ribbonUnitsPurchased: string;
  ribbonViaChannels: string;

  ribbonInWarehouseTitle: string;
  ribbonUnitsInStock: string;
  ribbonAvailableCheckout: string;

  ribbonSellThroughTitle: string;
  ribbonSellThroughDesc: string;

  // Timeline / Bar Chart
  timelineOverviewVelocity: string;
  timelineDatePrefix: string;
  ordersProcessedUnit: string;
  swipeToInspectItems: string;
  productsUnit: string;
  percentSoldBadge: string;

  // Chart Empty States
  noCatalogProductsTitle: string;
  noCatalogProductsDesc: string;
  addFirstProductBtn: string;

  noSalesTrendsTitle: string;
  noSalesTrendsDesc: string;

  bestSellersPieTitle: string;
  byUnitsSoldSubtitle: string;
  noSalesYet: string;
  unitsSoldLabel: string;

  // Payment Gateways Breakdown
  telebirrName: string;
  telebirrTagline: string;
  cbeName: string;
  cbeTagline: string;
  chapaName: string;
  chapaTagline: string;
  feeLabel: string;
  netProcessedLabel: string;
  ordersShareText: string;
  escrowProtectedBadge: string;
  readyStatus: string;
  gatewayEscrowNotice: string;
  payoutAccountsLink: string;

  // Bottom Grid (Top Products & Courier Alert)
  topSellingTitle: string;
  manageCatalogLink: string;
  noProductsSoldYet: string;

  incomingOrdersBadge: string;
  ordersAwaitingDispatchTitle: string;
  courierHandoverDesc: string;
  openOrderManagerBtn: string;

  // --- Products Page ---
  productsCatalogTitle: string;
  productsSubtitle: string;
  addProductBtn: string;
  searchProductsPlaceholder: string;
  allCategoriesFilter: string;
  viewComparison: string;
  viewTable: string;
  postedUnitsLabel: string;
  unitsSoldLabel2: string;
  inStockLabel: string;
  lowStockBadge: string;
  activeBadge: string;
  restockTenBtn: string;
  tableThProductTitle: string;
  tableThCategory: string;
  tableThSku: string;
  tableThPrice: string;
  tableThStock: string;
  tableThStatus: string;
  tableThActions: string;
  emptyNoProductsTitle: string;
  emptyNoProductsDesc: string;
  delistProductToast: string;
  stockUpdatedToast: string;

  // --- Orders Page ---
  ordersTitle: string;
  ordersSubtitle: string;
  tabAllOrders: string;
  tabReadyForPickup: string;
  tabInTransit: string;
  tabDelivered: string;
  tableThOrderDate: string;
  tableThCustomerZone: string;
  tableThItemsSummary: string;
  tableThTotalAmount: string;
  tableThEscrowStatus: string;
  tableThFulfillment: string;
  statusHeldInEscrow: string;
  statusReleased: string;
  statusAwaitingCourier: string;
  statusDeliveredEscrowSettled: string;
  btnHandoverCourier: string;
  btnConfirmDeliveryOtp: string;
  btnCallCustomer: string;
  emptyOrdersTitle: string;
  emptyOrdersDesc: string;

  // --- Payouts / Escrow Page ---
  payoutsTitle: string;
  payoutsSubtitle: string;
  btnRequestPayout: string;
  tabLedgerCustomerPayments: string;
  tabLedgerPayoutHistory: string;
  cardTotalCustomerPayments: string;
  cardLockedDeliveryEscrow: string;
  cardClearedAvailablePayout: string;
  cardPaymentChannels: string;
  tableThPaymentIdTx: string;
  tableThCustomerWhoPaid: string;
  tableThOrderProductsPaid: string;
  tableThPaymentMethod: string;
  tableThAmountPaid: string;
  tableThStatusEscrow: string;
  tableThPayoutId: string;
  tableThLinkedOrder: string;
  tableThDateTime: string;
  tableThDestinationChannel: string;
  tableThGrossFee: string;
  tableThNetDisbursed: string;
  tableThReference: string;

  // --- Wholesale Cargo Page ---
  wholesaleTitle: string;
  wholesaleSubtitle: string;
  btnAddToCart: string;
  cartCheckout: string;
  filterMoq: string;

  // --- Reviews Page ---
  reviewsTitle: string;
  reviewsSubtitle: string;
  verifiedBuyer: string;
  merchantReply: string;
  btnReply: string;
  placeholderReply: string;
  btnSendReply: string;

  // --- Subscriptions Page ---
  subscriptionsTitle: string;
  subscriptionsSubtitle: string;
  btnUpgradePlan: string;
  currentPlanBadge: string;
  billingMonthly: string;
  billingAnnual: string;

  // --- Settings Page ---
  settingsTitle: string;
  settingsSubtitle: string;
  btnSaveSettings: string;
  labelStoreName: string;
  labelSubCity: string;
  labelTinNumber: string;
  labelPayoutMethod: string;
  labelStoreHours: string;

  // --- Add Product Page ---
  addProductTitle: string;
  stepCategory: string;
  stepDetails: string;
  stepSpecs: string;
  stepReview: string;
  btnNext: string;
  btnBack: string;
  btnPublish: string;

  // --- Extended Subscriptions & Modal ---
  quotaTitle: string;
  quotaUnlimited: string;
  quotaRemaining: string;
  quotaUsed: string;
  quotaReachedDesc: string;
  quotaSlotsDesc: string;
  quotaUnlimitedDesc: string;
  escrowCommissionTitle: string;
  reducedByPercent: string;
  standardCommission: string;
  storeTrustBadgeTitle: string;
  verifiedSellerBadge: string;
  standardBadge: string;
  payoutProcessingTitle: string;
  instantPayout: string;
  priorityPayout: string;
  standardPayout: string;
  availablePlansTitle: string;
  availablePlansDesc: string;
  save20Percent: string;
  currentActivePlanBadge: string;
  mostPopularBadge: string;
  includedBenefitsLabel: string;
  btnRenewPlan: string;
  btnUpgradeToPlan: string;
  btnSwitchToPlan: string;
  supportedPaymentMethodsTitle: string;
  supportedPaymentMethodsDesc: string;
  modalSubscribeTitle: string;
  modalBillingPeriod: string;
  modalAmountDue: string;
  modalSelectPaymentMethod: string;
  modalPayViaChapa: string;
  modalPayAndSubscribe: string;
  modalActivateFree: string;
  modalProcessingPayment: string;
  modalSuccessTitle: string;
  modalSuccessDesc: string;
  modalBackToDashboard: string;

  // --- Extended Settings ---
  sectionStoreIdentity: string;
  sectionEscrowPayout: string;
  sectionLogisticsHours: string;
  sectionNotifications: string;
  labelStoreHandle: string;
  labelSupportEmail: string;
  labelPhone: string;
  labelAutoSettle: string;
  labelStoreStatus: string;
  labelOpenTime: string;
  labelCloseTime: string;
  labelWorkingDays: string;
  labelSmsAlerts: string;
  labelLowStockThreshold: string;
  statusStoreOpen: string;
  statusStoreClosed: string;

  // --- Extended Wholesale & Checkout ---
  searchWholesalePlaceholder: string;
  btnBrowseSuppliers: string;
  wholesaleProcurementCartTitle: string;
  btnProceedWholesaleCheckout: string;
  wholesaleCheckoutTitle: string;
  stepDepotSelection: string;
  stepPaymentMethod: string;
  stepOrderReview: string;
  labelConsolidatedTotal: string;
  btnConfirmWholesaleEscrow: string;
  wholesaleEscrowProtectedBadge: string;

  // --- Extended Reviews ---
  cardMerchantRating: string;
  cardBasedOnReviews: string;
  badgeVerifiedFeedback: string;
  trustProductAuthenticity: string;
  trustAuthenticVerified: string;
  trustEscrowPolicy: string;
  trustPhysicalInspection: string;
  trustDispatchHub: string;
  filterAllReviews: string;
  emptyNoMatchingReviews: string;

  // --- Extended Add Product ---
  stepInfo: string;
  stepPricingStock: string;
  stepPhotos: string;
  labelProductTitle: string;
  labelBrand: string;
  labelSku: string;
  btnAutoGenerate: string;
  labelDescription: string;
  labelSellingPrice: string;
  labelListPrice: string;
  labelStockQty: string;
  labelLowStockAlert: string;
  labelPhotosMedia: string;
  btnUploadPhoto: string;
  readyForInstantPublish: string;
}

export const SELLER_TRANSLATIONS: Record<LanguageCode, SellerTranslationDictionary> = {
  en: {
    navGroupPerformance: "Store Performance",
    navGroupSourcing: "Wholesale Sourcing",
    navGroupCatalog: "Catalog & Stock",
    navGroupOrders: "Orders & Fulfillment",
    navGroupReputation: "Reputation & Profile",

    navOverview: "Dashboard & Sales",
    navWholesaleSourcing: "Buy Wholesale Cargo",
    navProducts: "My Products",
    navAddProduct: "Add New Item",
    navOrders: "Orders & Dispatch",
    navPayouts: "Escrow & Payouts",
    navSubscriptions: "Store Subscription",
    navReviews: "Buyer Reviews",
    navSettings: "Store Settings",

    verifiedMerchantBadge: "Verified Merchant",
    sourceWholesaleCargoBtn: "Source Wholesale Cargo",
    sellerRoleBadge: "SELLER",
    logoutBtn: "Log Out",
    collapseSidebar: "Collapse sidebar",
    expandSidebar: "Expand sidebar",

    topbarSearchPlaceholder: "Search products, orders, customers... (Ctrl+K)",
    availableEscrowBadge: "Available:",
    merchantAlertsTitle: "Merchant Alerts",
    actionableAlertsCount: "Actionable",
    ordersAwaitingPickup: "{count} Orders Awaiting Pickup",
    ordersAwaitingPickupDesc: "Pack items and hand over to assigned courier.",
    lowStockAlerts: "{count} Low Stock Alerts",
    lowStockAlertsDesc: "Inventory depleted below threshold in warehouse.",
    storeProfile: "Store Profile",
    signOut: "Sign Out",
    loggedOutToast: "Logged out from merchant console",
    activeMerchantPlan: "Active Merchant Plan: {plan}",
    refreshDataBtn: "Refresh Data",
    refreshDataSuccess: "Merchant metrics & orders synchronized",
    signedOutSuccess: "Signed out from merchant console",

    bottomNavOverview: "Overview",
    bottomNavProducts: "Products",
    bottomNavPostItem: "Post Item",
    bottomNavOrders: "Orders",
    bottomNavMenu: "Menu",

    restockBannerTitle: "Need to Restock Your Merchant Inventory?",
    restockBannerBadge: "B2B WHOLESALE SOURCING",
    restockBannerDesc: "Buy wholesale cartons, sacks, and container cargo directly from verified suppliers & importers with volume discounts and CBE & Telebirr Escrow protection.",
    buyWholesaleCargoBtn: "Buy Wholesale Cargo",

    dashboardTitle: "Merchant Operational Dashboard",
    liveBackendBadge: "Live Backend",
    connectingBadge: "Connecting...",
    telemetrySubtitle: "Real-time telemetry from MercatoX catalog, order routing, and escrow settlement microservices.",
    refreshBtn: "Refresh",

    cardProductsTitle: "Products",
    cardProductsBadge: "Catalog",
    cardProductsDesc: "Store catalog items",

    cardGrossSalesTitle: "Gross Sales",
    cardGrossSalesDesc: "Turnover across channels",

    cardOrdersTitle: "Total Orders",
    cardOrdersNewBadge: "new",
    cardOrdersDesc: "Recorded customer orders",

    cardInEscrowTitle: "In Escrow",
    cardInEscrowDesc: "Pending courier OTP",

    cardAvailablePayoutTitle: "Available Payout",
    cardWithdrawBtn: "Withdraw",
    cardAvailablePayoutDesc: "Cleared for instant Telebirr & CBE transfer",

    salesVelocityTitle: "Sales & Order Velocity",
    salesVelocitySubtitle: "Net revenue generated across Telebirr, CBE Birr & Chapa checkout",
    modeProducts: "Posted vs Sold",
    modeGateways: "Gateways",
    modeTimeline: "Timeline",

    ribbonPostedTitle: "Posted Products",
    ribbonUnitsListed: "units listed",
    ribbonAcrossItems: "Across {count} catalog item(s)",

    ribbonSoldTitle: "Products Sold",
    ribbonUnitsPurchased: "units purchased",
    ribbonViaChannels: "Via Telebirr, CBE & Chapa",

    ribbonInWarehouseTitle: "In Warehouse",
    ribbonUnitsInStock: "units in stock",
    ribbonAvailableCheckout: "Available for checkout",

    ribbonSellThroughTitle: "Sell-Through",
    ribbonSellThroughDesc: "Ratio of posted stock sold",

    timelineOverviewVelocity: "Overview Velocity",
    timelineDatePrefix: "Date:",
    ordersProcessedUnit: "orders processed",
    swipeToInspectItems: "← Swipe to inspect items →",
    productsUnit: "Products",
    percentSoldBadge: "{percent}% Sold",

    noCatalogProductsTitle: "No Products in Store Catalog Yet",
    noCatalogProductsDesc: "Add products to your catalog to visualize their posted vs sold relationship in this graph.",
    addFirstProductBtn: "Add First Product",

    noSalesTrendsTitle: "No Sales Trends Recorded Yet",
    noSalesTrendsDesc: "Completed orders will automatically populate this sales velocity trajectory.",

    bestSellersPieTitle: "Best Sellers (Pie)",
    byUnitsSoldSubtitle: "by units sold",
    noSalesYet: "No sales yet",
    unitsSoldLabel: "units sold",

    telebirrName: "Telebirr SuperApp",
    telebirrTagline: "Ethio Telecom mobile wallet escrow checkout",
    cbeName: "CBE Birr Commercial",
    cbeTagline: "Commercial Bank of Ethiopia banking integration",
    chapaName: "Chapa Gateway",
    chapaTagline: "Visa, Mastercard & QR merchant checkout",
    feeLabel: "fee",
    netProcessedLabel: "Net Processed",
    ordersShareText: "{orders} orders ({share}% of volume)",
    escrowProtectedBadge: "Escrow Protected",
    readyStatus: "Ready",
    gatewayEscrowNotice: "All customer payments across Telebirr, CBE Birr & Chapa are held safely in MercatoX Escrow until delivery OTP verification.",
    payoutAccountsLink: "Payout Accounts",

    topSellingTitle: "Top Selling Inventory Items",
    manageCatalogLink: "Manage Catalog",
    noProductsSoldYet: "No product sales recorded yet. Once orders are fulfilled, top listings will be listed here.",

    incomingOrdersBadge: "Incoming Orders",
    ordersAwaitingDispatchTitle: "{count} Orders Awaiting Dispatch",
    courierHandoverDesc: "Verify customer orders and authorize courier handover via OTP code.",
    openOrderManagerBtn: "Open Order Manager",

    // --- Products Page ---
    productsCatalogTitle: "Merchant Store Catalog",
    productsSubtitle: "Manage listings, live inventory balances, and product pricing across storefront channels.",
    addProductBtn: "Add Product",
    searchProductsPlaceholder: "Search by title, SKU, or category...",
    allCategoriesFilter: "All Categories",
    viewComparison: "Comparison",
    viewTable: "Table",
    postedUnitsLabel: "Posted Units",
    unitsSoldLabel2: "Units Sold",
    inStockLabel: "In Stock",
    lowStockBadge: "Low Stock",
    activeBadge: "Active",
    restockTenBtn: "+10 Restock",
    tableThProductTitle: "Product Title",
    tableThCategory: "Category",
    tableThSku: "SKU",
    tableThPrice: "Price (ETB)",
    tableThStock: "Stock",
    tableThStatus: "Status",
    tableThActions: "Actions",
    emptyNoProductsTitle: "No Catalog Products Found",
    emptyNoProductsDesc: "Publish your first product listing with rich specifications and high-resolution commercial images.",
    delistProductToast: "Product removed from catalog",
    stockUpdatedToast: "Stock updated successfully",

    // --- Orders Page ---
    ordersTitle: "Customer Orders & Dispatch",
    ordersSubtitle: "Fulfill buyer orders, verify delivery OTP codes, and monitor automated courier dispatch.",
    tabAllOrders: "All Orders",
    tabReadyForPickup: "Ready for Courier",
    tabInTransit: "In Transit",
    tabDelivered: "Delivered",
    tableThOrderDate: "Order Number & Date",
    tableThCustomerZone: "Customer & Zone",
    tableThItemsSummary: "Items Summary",
    tableThTotalAmount: "Total Amount",
    tableThEscrowStatus: "Escrow Status",
    tableThFulfillment: "Fulfillment",
    statusHeldInEscrow: "In Escrow",
    statusReleased: "Released",
    statusAwaitingCourier: "Awaiting Courier",
    statusDeliveredEscrowSettled: "Delivered & Settled",
    btnHandoverCourier: "Hand Over to Courier",
    btnConfirmDeliveryOtp: "Confirm Buyer OTP",
    btnCallCustomer: "Call",
    emptyOrdersTitle: "No Customer Orders Yet",
    emptyOrdersDesc: "Incoming customer orders placed from your catalog will appear here in real time for fulfillment, courier handover, and escrow settlement.",

    // --- Payouts / Escrow Page ---
    payoutsTitle: "Escrow & Payout Center",
    payoutsSubtitle: "Real-time ledger of customer payments, held delivery escrows, and bank disbursements.",
    btnRequestPayout: "Request Payout",
    tabLedgerCustomerPayments: "Customer Payments",
    tabLedgerPayoutHistory: "Disbursement History",
    cardTotalCustomerPayments: "Total Customer Payments",
    cardLockedDeliveryEscrow: "Locked in Delivery Escrow",
    cardClearedAvailablePayout: "Cleared / Available Payout",
    cardPaymentChannels: "Payment Channels",
    tableThPaymentIdTx: "Payment ID & Tx Ref",
    tableThCustomerWhoPaid: "Customer (Who Paid)",
    tableThOrderProductsPaid: "Order & Products Paid For",
    tableThPaymentMethod: "Payment Method",
    tableThAmountPaid: "Amount Paid",
    tableThStatusEscrow: "Status & Escrow",
    tableThPayoutId: "Payout ID",
    tableThLinkedOrder: "Linked Payment / Order",
    tableThDateTime: "Date & Time",
    tableThDestinationChannel: "Destination Channel",
    tableThGrossFee: "Gross / Fee",
    tableThNetDisbursed: "Net Disbursed",
    tableThReference: "Reference",

    // --- Wholesale Cargo Page ---
    wholesaleTitle: "B2B Wholesale Cargo Sourcing",
    wholesaleSubtitle: "Source bulk containers, cartons, and sacks directly from certified primary suppliers & importers with volume discounts and escrow protection.",
    btnAddToCart: "Add to Wholesale Cart",
    cartCheckout: "Cart",
    filterMoq: "Minimum Order Quantity (MOQ)",

    // --- Reviews Page ---
    reviewsTitle: "Buyer Reviews & Customer Ratings",
    reviewsSubtitle: "Monitor verified buyer feedback, ratings, and publish merchant replies to boost store reputation.",
    verifiedBuyer: "Verified Buyer",
    merchantReply: "Merchant Reply",
    btnReply: "Reply",
    placeholderReply: "Write a respectful response to customer review...",
    btnSendReply: "Send Reply",

    // --- Subscriptions Page ---
    subscriptionsTitle: "Store Subscription & Growth Tiers",
    subscriptionsSubtitle: "Unlock lower transaction fees, priority courier dispatch, and higher product listing limits.",
    btnUpgradePlan: "Upgrade Tier",
    currentPlanBadge: "Current Active Tier",
    billingMonthly: "Monthly",
    billingAnnual: "Annual (Save 15%)",

    // --- Settings Page ---
    settingsTitle: "Store Profile & Operational Settings",
    settingsSubtitle: "Configure store name, business license & TIN registration, sub-city pickup depot, and payout accounts.",
    btnSaveSettings: "Save Store Settings",
    labelStoreName: "Store Commercial Name",
    labelSubCity: "Sub-City Location",
    labelTinNumber: "TIN Number",
    labelPayoutMethod: "Default Settlement Channel",
    labelStoreHours: "Working Hours & Dispatch",

    // --- Add Product Page ---
    addProductTitle: "Add New Commercial Product Listing",
    stepCategory: "1. Select Category",
    stepDetails: "2. Product Details & Price",
    stepSpecs: "3. Technical Specifications",
    stepReview: "4. Review & Publish",
    btnNext: "Continue",
    btnBack: "Back",
    btnPublish: "Publish Product Listing",

    // Extended Subscriptions
    quotaTitle: "Product Listings Quota",
    quotaUnlimited: "Unlimited Capacity",
    quotaRemaining: "{count} Remaining",
    quotaUsed: "{used}/{max} Used",
    quotaReachedDesc: "Listing limit reached (0 remaining). Re-subscribe or upgrade tier to post more!",
    quotaSlotsDesc: "You have {count} more product listing slots available.",
    quotaUnlimitedDesc: "{count} items currently active in store • Unlimited inventory slots.",
    escrowCommissionTitle: "Escrow Commission",
    reducedByPercent: "Reduced by {rate}%",
    standardCommission: "Standard 3.5%",
    storeTrustBadgeTitle: "Store Trust Badge",
    verifiedSellerBadge: "Verified Seller",
    standardBadge: "Standard",
    payoutProcessingTitle: "Payout Processing",
    instantPayout: "Instant (Same-day)",
    priorityPayout: "Priority (24h)",
    standardPayout: "Standard (48h)",
    availablePlansTitle: "Available Plans for Sellers",
    availablePlansDesc: "Choose the plan that suits your sales volume. Re-subscribe, renew, or upgrade anytime.",
    save20Percent: "Save 20%",
    currentActivePlanBadge: "Current Active Plan",
    mostPopularBadge: "Most Popular",
    includedBenefitsLabel: "Included Benefits:",
    btnRenewPlan: "Re-subscribe / Renew {plan}",
    btnUpgradeToPlan: "Upgrade to {plan}",
    btnSwitchToPlan: "Switch to {plan}",
    supportedPaymentMethodsTitle: "Supported Ethiopian Payment Methods",
    supportedPaymentMethodsDesc: "All subscription payments are securely processed and activated instantly upon confirmation or slip upload.",
    modalSubscribeTitle: "Subscribe to {plan}",
    modalBillingPeriod: "Billing Period",
    modalAmountDue: "Amount Due",
    modalSelectPaymentMethod: "Select Payment Method",
    modalPayViaChapa: "Pay {amount} ETB via Chapa",
    modalPayAndSubscribe: "Pay {amount} ETB & Subscribe",
    modalActivateFree: "Activate Free Plan",
    modalProcessingPayment: "Processing Payment...",
    modalSuccessTitle: "Subscription Activated!",
    modalSuccessDesc: "You are now subscribed to {plan}. Your enhanced privileges are live.",
    modalBackToDashboard: "Back to Dashboard",

    // Extended Settings
    sectionStoreIdentity: "Store Identity & Contact",
    sectionEscrowPayout: "Escrow Settlement & Payout",
    sectionLogisticsHours: "Store Operations & Dispatch Hours",
    sectionNotifications: "Notifications & Alerts",
    labelStoreHandle: "Store URL Handle",
    labelSupportEmail: "Support Email",
    labelPhone: "Phone",
    labelAutoSettle: "Automated Escrow Settlement",
    labelStoreStatus: "Store Operating Status",
    labelOpenTime: "Opening Time",
    labelCloseTime: "Closing Time",
    labelWorkingDays: "Working Days",
    labelSmsAlerts: "SMS Dispatch Alerts",
    labelLowStockThreshold: "Low Stock Alert Threshold",
    statusStoreOpen: "Store Open (Accepting Orders)",
    statusStoreClosed: "Store Closed (Paused)",

    // Extended Wholesale & Checkout
    searchWholesalePlaceholder: "Search wholesale cartons, electronics, coffee, textiles...",
    btnBrowseSuppliers: "Browse Supplier Stores Directory",
    wholesaleProcurementCartTitle: "Wholesale Procurement Cart",
    btnProceedWholesaleCheckout: "Proceed to Wholesale Checkout",
    wholesaleCheckoutTitle: "Commercial B2B Cargo Procurement",
    stepDepotSelection: "1. Select Delivery Freight Depot",
    stepPaymentMethod: "2. Commercial Escrow Payment Channel",
    stepOrderReview: "3. Consolidated Procurement Summary",
    labelConsolidatedTotal: "Total Consolidated Cargo:",
    btnConfirmWholesaleEscrow: "Lock Payment in Escrow & Dispatch Cargo",
    wholesaleEscrowProtectedBadge: "100% Protected in Escrow",

    // Extended Reviews
    cardMerchantRating: "Merchant Rating",
    cardBasedOnReviews: "Based on {count} verified reviews",
    badgeVerifiedFeedback: "Verified Customer Feedback",
    trustProductAuthenticity: "Product Authenticity",
    trustAuthenticVerified: "100% Genuine Verified",
    trustEscrowPolicy: "Escrow Release Policy",
    trustPhysicalInspection: "Physical Inspection on Delivery",
    trustDispatchHub: "Courier Dispatch Hub",
    filterAllReviews: "All Reviews ({count})",
    emptyNoMatchingReviews: "No Reviews Match This Rating",

    // Extended Add Product
    stepInfo: "Info",
    stepPricingStock: "Price",
    stepPhotos: "Photos",
    labelProductTitle: "Product Title / Model Name",
    labelBrand: "Brand / Manufacturer",
    labelSku: "SKU Identifier",
    btnAutoGenerate: "Auto-Generate",
    labelDescription: "Product Description",
    labelSellingPrice: "Selling Price (ETB)",
    labelListPrice: "Regular / List Price",
    labelStockQty: "Available Stock Units",
    labelLowStockAlert: "Low Stock Alert Threshold",
    labelPhotosMedia: "Product Photos & Media",
    btnUploadPhoto: "Upload Product Photo",
    readyForInstantPublish: "Listing ready for instant verification and catalog deployment.",
  },

  am: {
    navGroupPerformance: "የመደብር አፈጻጸም",
    navGroupSourcing: "የጅምላ ግዢ (Sourcing)",
    navGroupCatalog: "ካታሎግ እና ክምችት",
    navGroupOrders: "ትዕዛዞች እና ማድረስ",
    navGroupReputation: "ዝና እና መለያ",

    navOverview: "ዳሽቦርድ እና ሽያጭ",
    navWholesaleSourcing: "የጅምላ ጭነት ግዢ",
    navProducts: "የእኔ ምርቶች",
    navAddProduct: "አዲስ እቃ ጨምር",
    navOrders: "ትዕዛዞች እና ስምሪት",
    navPayouts: "ኤስክሮው እና ክፍያዎች",
    navSubscriptions: "የመደብር ምዝገባ",
    navReviews: "የገዢዎች ግምገማ",
    navSettings: "የመደብር ቅንብሮች",

    verifiedMerchantBadge: "የተረጋገጠ ነጋዴ",
    sourceWholesaleCargoBtn: "የጅምላ ጭነት ይግዙ",
    sellerRoleBadge: "ሻጭ",
    logoutBtn: "ውጣ",
    collapseSidebar: "አሳንስ",
    expandSidebar: "አስፋ",

    topbarSearchPlaceholder: "ምርቶችን፣ ትዕዛዞችን፣ ደንበኞችን ፈልግ... (Ctrl+K)",
    availableEscrowBadge: "ዝግጁ ሂሳብ፦",
    merchantAlertsTitle: "የነጋዴ ማሳወቂያዎች",
    actionableAlertsCount: "እርምጃ የሚሹ",
    ordersAwaitingPickup: "{count} ሊወሰዱ የተዘጋጁ ትዕዛዞች",
    ordersAwaitingPickupDesc: "እቃዎችን አሽገው ለተመደበው አጓጓዥ ያስረክቡ።",
    lowStockAlerts: "{count} የአነስተኛ ክምችት ማስጠንቀቂያዎች",
    lowStockAlertsDesc: "በመጋዘን ውስጥ ያለው ክምችት ከዝቅተኛ መጠን በታች ቀንሷል።",
    storeProfile: "የመደብር መለያ",
    signOut: "ውጣ",
    loggedOutToast: "ከነጋዴ ኮንሶል ወጥተዋል",
    activeMerchantPlan: "ንቁ የነጋዴ እቅድ፦ {plan}",
    refreshDataBtn: "ዳታ አድስ",
    refreshDataSuccess: "የነጋዴ መረጃዎች እና ትዕዛዞች ተመሳስለዋል",
    signedOutSuccess: "ከነጋዴ ኮንሶል ወጥተዋል",

    bottomNavOverview: "አጠቃላይ",
    bottomNavProducts: "ምርቶች",
    bottomNavPostItem: "እቃ ለጥፍ",
    bottomNavOrders: "ትዕዛዞች",
    bottomNavMenu: "ሜኑ",

    restockBannerTitle: "የመደብር ክምችትዎን ማሟላት ይፈልጋሉ?",
    restockBannerBadge: "B2B የጅምላ ግዢ",
    restockBannerDesc: "ካርቶኖችን፣ ከረጢቶችን እና የኮንቴይነር ጭነቶችን በቀጥታ ከተረጋገጡ አቅራቢዎችና አስመጪዎች በቅናሽ ዋጋ እንዲሁም በCBE እና ቴሌብር ኤስክሮው ዋስትና ይግዙ።",
    buyWholesaleCargoBtn: "የጅምላ ጭነት ግዛ",

    dashboardTitle: "የነጋዴ የሥራ ክንውን ዳሽቦርድ",
    liveBackendBadge: "ቀጥታ ከዳታቤዝ",
    connectingBadge: "በመገናኘት ላይ...",
    telemetrySubtitle: "ከመርካቶ ኤክስ ካታሎግ፣ የትዕዛዝ መስመር እና የኤስክሮው የክፍያ ስርአት የሚመጣ የቀጥታ መረጃ።",
    refreshBtn: "አድስ",

    cardProductsTitle: "ምርቶች",
    cardProductsBadge: "ካታሎግ",
    cardProductsDesc: "በመደብሩ የቀረቡ እቃዎች",

    cardGrossSalesTitle: "አጠቃላይ ሽያጭ",
    cardGrossSalesDesc: "በሁሉም መንገዶች የተገኘ ገቢ",

    cardOrdersTitle: "ጠቅላላ ትዕዛዞች",
    cardOrdersNewBadge: "አዲስ",
    cardOrdersDesc: "የተመዘገቡ የደንበኛ ትዕዛዞች",

    cardInEscrowTitle: "በኤስክሮው የተያዘ",
    cardInEscrowDesc: "የማድረሻ OTP በመጠባበቅ ላይ",

    cardAvailablePayoutTitle: "ሊወጣ የሚችል ክፍያ",
    cardWithdrawBtn: "አውጣ",
    cardAvailablePayoutDesc: "ወደ ቴሌብር እና ንግድ ባንክ ወዲያውኑ ለማስተላለፍ ዝግጁ",

    salesVelocityTitle: "የሽያጭ እና የትዕዛዝ ፍጥነት",
    salesVelocitySubtitle: "በቴሌብር፣ በሲቢኢ ብር እና በቻፓ ክፍያዎች የተገኘ የተጣራ ገቢ",
    modeProducts: "የቀረበ እና የተሸጠ",
    modeGateways: "የክፍያ መንገዶች",
    modeTimeline: "የጊዜ ሰሌዳ",

    ribbonPostedTitle: "የቀረቡ ምርቶች",
    ribbonUnitsListed: "ፍሬ እቃዎች ተዘርዝረዋል",
    ribbonAcrossItems: "በ{count} የካታሎግ እቃዎች ውስጥ",

    ribbonSoldTitle: "የተሸጡ ምርቶች",
    ribbonUnitsPurchased: "ፍሬ እቃዎች ተገዝተዋል",
    ribbonViaChannels: "በቴሌብር፣ ሲቢኢ እና ቻፓ በኩል",

    ribbonInWarehouseTitle: "በመጋዘን ውስጥ ያለ",
    ribbonUnitsInStock: "ፍሬ እቃዎች በክምችት",
    ribbonAvailableCheckout: "ለመሸጥ ዝግጁ",

    ribbonSellThroughTitle: "የሽያጭ ምጣኔ (Sell-Through)",
    ribbonSellThroughDesc: "ከተዘረዘረው ክምችት የተሸጠው መቶኛ",

    timelineOverviewVelocity: "አጠቃላይ የሽያጭ ፍጥነት",
    timelineDatePrefix: "ቀን፦",
    ordersProcessedUnit: "ትዕዛዞች ተጠናቀዋል",
    swipeToInspectItems: "← እቃዎችን ለመመልከት ወደ ጎን ያሸብልሉ →",
    productsUnit: "ምርቶች",
    percentSoldBadge: "{percent}% ተሽጧል",

    noCatalogProductsTitle: "እስካሁን በመደብሩ ካታሎግ ውስጥ ምንም ምርት የለም",
    noCatalogProductsDesc: "የቀረቡትን እና የተሸጡትን ምርቶች ግንኙነት በዚህ ግራፍ ለማየት እቃዎችን ወደ ካታሎግዎ ያክሉ።",
    addFirstProductBtn: "የመጀመሪያውን ምርት ጨምር",

    noSalesTrendsTitle: "እስካሁን ምንም የሽያጭ ሂደት አልተመዘገበም",
    noSalesTrendsDesc: "ትዕዛዞች ሲጠናቀቁ ይህ የሽያጭ ፍጥነት ግራፍ በራስ-ሰር ይሞላል።",

    bestSellersPieTitle: "ተወዳጅ ምርቶች (Pie)",
    byUnitsSoldSubtitle: "በተሸጠው ብዛት መሰረት",
    noSalesYet: "እስካሁን ሽያጭ የለም",
    unitsSoldLabel: "ፍሬ ተሽጧል",

    telebirrName: "ቴሌብር ሱፐርአፕ",
    telebirrTagline: "የኢትዮ ቴሌኮም ሞባይል ዋሌት ኤስክሮው ክፍያ",
    cbeName: "የኢትዮጵያ ንግድ ባንክ (CBE Birr)",
    cbeTagline: "የንግድ ባንክ ቀጥተኛ የባንክ ውህደት",
    chapaName: "ቻፓ (Chapa Gateway)",
    chapaTagline: "የቪዛ፣ ማስተርካርድ እና የQR ነጋዴ ክፍያ",
    feeLabel: "ክፍያ",
    netProcessedLabel: "የተጣራ ግብይት",
    ordersShareText: "{orders} ትዕዛዞች (ከጠቅላላው {share}%)",
    escrowProtectedBadge: "በኤስክሮው የተጠበቀ",
    readyStatus: "ዝግጁ",
    gatewayEscrowNotice: "በቴሌብር፣ በሲቢኢ ብር እና በቻፓ የተፈጸሙ የደንበኞች ክፍያዎች በሙሉ እቃው ደርሶ OTP እስኪረጋገጥ ድረስ በመርካቶ ኤክስ ኤስክሮው ውስጥ በደህንነት ይጠበቃሉ።",
    payoutAccountsLink: "የክፍያ መቀበያ አካውንቶች",

    topSellingTitle: "ከፍተኛ ሽያጭ ያላቸው የመደብር እቃዎች",
    manageCatalogLink: "ካታሎግን አስተዳድር",
    noProductsSoldYet: "እስካሁን የተመዘገበ የሽያጭ መረጃ የለም። ትዕዛዞች ሲከናወኑ ከፍተኛ ሽያጭ ያላቸው እዚህ ይዘረዘራሉ።",

    incomingOrdersBadge: "አዳዲስ ትዕዛዞች",
    ordersAwaitingDispatchTitle: "{count} ሊላኩ የተዘጋጁ ትዕዛዞች",
    courierHandoverDesc: "የደንበኞችን ትዕዛዝ ያረጋግጡና በOTP ሚስጥር ቁጥር ለአጓጓዡ ያስረክቡ።",
    openOrderManagerBtn: "የትዕዛዝ ማዕከልን ክፈት",

    // --- Products Page ---
    productsCatalogTitle: "የነጋዴ መደብር ካታሎግ",
    productsSubtitle: "በመደብሩ የቀረቡ እቃዎችን፣ የቀጥታ ክምችት መጠንን እና ዋጋን በሁሉም የመደብር መስመሮች ያስተዳድሩ።",
    addProductBtn: "ምርት ጨምር",
    searchProductsPlaceholder: "በርዕስ፣ በSKU ወይም በምድብ ፈልግ...",
    allCategoriesFilter: "ሁሉም ምድቦች",
    viewComparison: "ንጽጽር",
    viewTable: "ሰንጠረዥ",
    postedUnitsLabel: "የቀረቡ ፍሬዎች",
    unitsSoldLabel2: "የተሸጡ ፍሬዎች",
    inStockLabel: "በክምችት ያለ",
    lowStockBadge: "አነስተኛ ክምችት",
    activeBadge: "ንቁ",
    restockTenBtn: "+10 ጨምር",
    tableThProductTitle: "የምርት ስም",
    tableThCategory: "ምድብ",
    tableThSku: "SKU ኮድ",
    tableThPrice: "ዋጋ (ብር)",
    tableThStock: "ክምችት",
    tableThStatus: "ሁኔታ",
    tableThActions: "እርምጃዎች",
    emptyNoProductsTitle: "ምንም ምርት አልተገኘም",
    emptyNoProductsDesc: "የመጀመሪያዎን ምርት ከሙሉ ዝርዝር መረጃ እና ጥራት ካላቸው ፎቶዎች ጋር ያትሙ።",
    delistProductToast: "ምርቱ ከካታሎግ ተወግዷል",
    stockUpdatedToast: "ክምችቱ በተሳካ ሁኔታ ተሻሽሏል",

    // --- Orders Page ---
    ordersTitle: "የትዕዛዞች እና ስምሪት ማዕከል",
    ordersSubtitle: "የገዢዎችን ትዕዛዝ ያዘጋጁ፣ የማድረሻ OTP ሚስጥር ቁጥር ያረጋግጡ፣ እና የአጓጓዦችን ስምሪት ይከታተሉ።",
    tabAllOrders: "ሁሉም ትዕዛዞች",
    tabReadyForPickup: "ለአጓጓዥ የተዘጋጁ",
    tabInTransit: "በጉዞ ላይ",
    tabDelivered: "የደረሱ",
    tableThOrderDate: "የትዕዛዝ ቁጥር እና ቀን",
    tableThCustomerZone: "ደንበኛ እና አድራሻ",
    tableThItemsSummary: "የእቃዎች ዝርዝር",
    tableThTotalAmount: "ጠቅላላ ክፍያ",
    tableThEscrowStatus: "የኤስክሮው ሁኔታ",
    tableThFulfillment: "የማድረስ ሂደት",
    statusHeldInEscrow: "በኤስክሮው የተያዘ",
    statusReleased: "ተለቋል",
    statusAwaitingCourier: "አጓጓዥ በመጠባበቅ ላይ",
    statusDeliveredEscrowSettled: "ደርሷል እና ተከፍሏል",
    btnHandoverCourier: "ለአጓጓዥ አስረክብ",
    btnConfirmDeliveryOtp: "የገዢውን OTP አረጋግጥ",
    btnCallCustomer: "ደውል",
    emptyOrdersTitle: "እስካሁን ምንም ትዕዛዝ የለም",
    emptyOrdersDesc: "ደንበኞች ከመደብርዎ የሚያዟቸው እቃዎች በሙሉ ለማዘጋጀት፣ ለአጓጓዥ ለማስረከብና ክፍያውን ለመቀበል እዚህ በቅጽበት ይደርሳሉ።",

    // --- Payouts / Escrow Page ---
    payoutsTitle: "የኤስክሮው እና የክፍያ ማዕከል",
    payoutsSubtitle: "የደንበኞች ክፍያዎች፣ በማድረሻ ኤስክሮው የተያዙ ሂሳቦች እና ወደ ባንክ የተላለፉ ገንዘቦች የቀጥታ መዝገብ።",
    btnRequestPayout: "ክፍያ ጠይቅ",
    tabLedgerCustomerPayments: "የደንበኞች ክፍያዎች",
    tabLedgerPayoutHistory: "የተላለፉ ክፍያዎች ታሪክ",
    cardTotalCustomerPayments: "ጠቅላላ የደንበኞች ክፍያ",
    cardLockedDeliveryEscrow: "በማድረሻ ኤስክሮው የተያዘ",
    cardClearedAvailablePayout: "የጸደቀ / ዝግጁ ሂሳብ",
    cardPaymentChannels: "የክፍያ መንገዶች",
    tableThPaymentIdTx: "የክፍያ መለያ እና ማጣቀሻ",
    tableThCustomerWhoPaid: "ደንበኛ (ከፋይ)",
    tableThOrderProductsPaid: "ትዕዛዝ እና የተከፈለባቸው እቃዎች",
    tableThPaymentMethod: "የክፍያ ዘዴ",
    tableThAmountPaid: "የተከፈለው መጠን",
    tableThStatusEscrow: "ሁኔታ እና ኤስክሮው",
    tableThPayoutId: "የማስተላለፊያ መለያ",
    tableThLinkedOrder: "የተገናኘ ክፍያ / ትዕዛዝ",
    tableThDateTime: "ቀን እና ሰዓት",
    tableThDestinationChannel: "ተቀባይ ባንክ / ዋሌት",
    tableThGrossFee: "ጠቅላላ / አገልግሎት ክፍያ",
    tableThNetDisbursed: "የተጣራ የተላለፈ",
    tableThReference: "ማጣቀሻ",

    // --- Wholesale Cargo Page ---
    wholesaleTitle: "B2B የጅምላ ጭነት ግዢ ማዕከል",
    wholesaleSubtitle: "ኮንቴይነሮችን፣ ካርቶኖችን እና ከረጢቶችን በቀጥታ ከተረጋገጡ ዋና አስመጪዎችና አቅራቢዎች በቅናሽ የጅምላ ዋጋ እና በኤስክሮው ዋስትና ይግዙ።",
    btnAddToCart: "ወደ ጅምላ ቅርጫት ጨምር",
    cartCheckout: "ቅርጫት",
    filterMoq: "ዝቅተኛ የትዕዛዝ መጠን (MOQ)",

    // --- Reviews Page ---
    reviewsTitle: "የደንበኞች ግምገማ እና ደረጃ አሰጣጥ",
    reviewsSubtitle: "ከተረጋገጡ ገዢዎች የተሰጡ አስተያየቶችን እና ደረጃዎችን ይከታተሉ፤ የመደብርዎን ዝና ለመገንባት ምላሽ ይስጡ።",
    verifiedBuyer: "የተረጋገጠ ገዢ",
    merchantReply: "የነጋዴው ምላሽ",
    btnReply: "ምላሽ ስጥ",
    placeholderReply: "ለደንበኛው ግምገማ ተገቢውን ምላሽ እዚህ ይጻፉ...",
    btnSendReply: "ምላሽ ላክ",

    // --- Subscriptions Page ---
    subscriptionsTitle: "የመደብር ምዝገባ እና የእድገት ደረጃዎች",
    subscriptionsSubtitle: "ዝቅተኛ የግብይት ክፍያዎችን፣ ፈጣን የአጓጓዥ ስምሪት ቅድሚያን እና ሰፊ የምርት መዘርዘሪያ ገደቦችን ያግኙ።",
    btnUpgradePlan: "ደረጃውን አሻሽል",
    currentPlanBadge: "የአሁኑ ንቁ ደረጃ",
    billingMonthly: "ወርሃዊ",
    billingAnnual: "ዓመታዊ (15% ቅናሽ)",

    // --- Settings Page ---
    settingsTitle: "የመደብር መለያ እና የሥራ ክንውን ቅንብሮች",
    settingsSubtitle: "የመደብር ስም፣ የንግድ ፈቃድ እና የግብር ከፋይ መለያ (TIN)፣ የአካባቢ መጋዘን አድራሻ እና የክፍያ መቀበያ አካውንቶችን ያቀናብሩ።",
    btnSaveSettings: "ቅንብሮችን መዝግብ",
    labelStoreName: "የመደብሩ የንግድ ስም",
    labelSubCity: "ክፍለ ከተማ",
    labelTinNumber: "የግብር ከፋይ መለያ (TIN)",
    labelPayoutMethod: "ዋናው የክፍያ መቀበያ መንገድ",
    labelStoreHours: "የሥራ ሰዓታት እና ስምሪት",

    // --- Add Product Page ---
    addProductTitle: "አዲስ የንግድ ምርት መዘርዘሪያ ያክሉ",
    stepCategory: "1. ምድብ ይምረጡ",
    stepDetails: "2. የምርት ዝርዝር እና ዋጋ",
    stepSpecs: "3. የቴክኒክ ዝርዝሮች",
    stepReview: "4. ገምግም እና አትም",
    btnNext: "ቀጥል",
    btnBack: "ተመለስ",
    btnPublish: "ምርቱን አትም",

    // Extended Subscriptions
    quotaTitle: "የምርት ዝርዝር ኮታ",
    quotaUnlimited: "ያልተገደበ አቅም",
    quotaRemaining: "{count} የቀረ",
    quotaUsed: "{used}/{max} ጥቅም ላይ የዋለ",
    quotaReachedDesc: "የምርት መዘርዘሪያ ገደብ አልቋል (0 ቀርቷል)። ተጨማሪ ለመጨመር ይመዝገቡ ወይም ደረጃዎን ያሳድጉ!",
    quotaSlotsDesc: "{count} ተጨማሪ የምርት መዘርዘሪያ ቦታዎች አሉዎት።",
    quotaUnlimitedDesc: "{count} ምርቶች በመደብሩ ውስጥ ይገኛሉ • ያልተገደበ ክምችት ቦታ።",
    escrowCommissionTitle: "የኤስክሮው ኮሚሽን",
    reducedByPercent: "በ {rate}% ቅናሽ የተደረገ",
    standardCommission: "መደበኛ 3.5%",
    storeTrustBadgeTitle: "የመደብር እምነት ባጅ",
    verifiedSellerBadge: "የተረጋገጠ ሻጭ",
    standardBadge: "መደበኛ",
    payoutProcessingTitle: "የክፍያ ሂደት",
    instantPayout: "ወዲያውኑ (በቀኑ)",
    priorityPayout: "ቅድሚያ (በ24 ሰዓት)",
    standardPayout: "መደበኛ (በ48 ሰዓት)",
    availablePlansTitle: "ለሻጮች የቀረቡ እቅዶች",
    availablePlansDesc: "ከሽያጭዎ መጠን ጋር የሚስማማውን እቅድ ይምረጡ። በማንኛውም ጊዜ ማደስ ወይም ማሳደግ ይችላሉ።",
    save20Percent: "20% ይቆጥቡ",
    currentActivePlanBadge: "ወቅታዊ ንቁ እቅድ",
    mostPopularBadge: "በጣም ተመራጭ",
    includedBenefitsLabel: "የተካተቱ ጥቅሞች፦",
    btnRenewPlan: "እንደገና መዝግብ / አድስ {plan}",
    btnUpgradeToPlan: "ወደ {plan} አሳድግ",
    btnSwitchToPlan: "ወደ {plan} ቀይር",
    supportedPaymentMethodsTitle: "የሚደገፉ የኢትዮጵያ የክፍያ መንገዶች",
    supportedPaymentMethodsDesc: "ሁሉም የደንበኝነት ክፍያዎች ደህንነታቸው የተጠበቀ ሲሆን ክፍያው ሲረጋገጥ ወዲያውኑ ይነቃል።",
    modalSubscribeTitle: "ለ {plan} ይመዝገቡ",
    modalBillingPeriod: "የክፍያ ዑደት",
    modalAmountDue: "የሚከፈለው መጠን",
    modalSelectPaymentMethod: "የክፍያ ዘዴ ይምረጡ",
    modalPayViaChapa: "{amount} ETB በቻፓ ይክፈሉ",
    modalPayAndSubscribe: "{amount} ETB ከፍለው ይመዝገቡ",
    modalActivateFree: "ነፃ እቅድ ያግብሩ",
    modalProcessingPayment: "ክፍያው እየተከናወነ ነው...",
    modalSuccessTitle: "ምዝገባዎ በተሳካ ሁኔታ ነቅቷል!",
    modalSuccessDesc: "አሁን ለ {plan} ተመዝግበዋል። የተሻሻሉ ጥቅማጥቅሞችዎ ዝግጁ ሆነዋል።",
    modalBackToDashboard: "ወደ ዳሽቦርድ ተመለስ",

    // Extended Settings
    sectionStoreIdentity: "የመደብር መለያ እና አድራሻ",
    sectionEscrowPayout: "የኤስክሮው ክፍያ መቀበያ",
    sectionLogisticsHours: "የመደብር ሥራ እና የስምሪት ሰዓታት",
    sectionNotifications: "ማሳወቂያዎች እና ማንቂያዎች",
    labelStoreHandle: "የመደብር አገናኝ (URL)",
    labelSupportEmail: "የደንበኞች አገልግሎት ኢሜይል",
    labelPhone: "ስልክ ቁጥር",
    labelAutoSettle: "አውቶማቲክ የኤስክሮው ክፍያ",
    labelStoreStatus: "የመደብሩ የሥራ ሁኔታ",
    labelOpenTime: "የመክፈቻ ሰዓት",
    labelCloseTime: "የመዝጊያ ሰዓት",
    labelWorkingDays: "የሥራ ቀናት",
    labelSmsAlerts: "የኤስኤምኤስ (SMS) ማሳወቂያዎች",
    labelLowStockThreshold: "የአነስተኛ ክምችት ማስጠንቀቂያ መጠን",
    statusStoreOpen: "መደብሩ ክፍት ነው (ትዕዛዝ ይቀበላል)",
    statusStoreClosed: "መደብሩ ዝግ ነው (ለጊዜው ቆሟል)",

    // Extended Wholesale & Checkout
    searchWholesalePlaceholder: "የጅምላ ካርቶኖች፣ ኤሌክትሮኒክስ፣ ቡና፣ አልባሳት ፈልግ...",
    btnBrowseSuppliers: "የአቅራቢ መደብሮችን ዝርዝር ይመልከቱ",
    wholesaleProcurementCartTitle: "የጅምላ ግዢ ቅርጫት",
    btnProceedWholesaleCheckout: "ወደ ጅምላ ግዢ ማጠናቀቂያ ሂድ",
    wholesaleCheckoutTitle: "የንግድ ጭነት B2B ግዢ ማጠናቀቂያ",
    stepDepotSelection: "1. የጭነት ማራገፊያ መጋዘን ይምረጡ",
    stepPaymentMethod: "2. የንግድ ኤስክሮው ክፍያ ዘዴ",
    stepOrderReview: "3. የተጠቃለለ የግዢ ማጠቃለያ",
    labelConsolidatedTotal: "አጠቃላይ የጭነት ዋጋ፦",
    btnConfirmWholesaleEscrow: "ክፍያውን በኤስክሮው ቆልፈው ጭነቱን ያስመሩ",
    wholesaleEscrowProtectedBadge: "100% በኤስክሮው የተጠበቀ",

    // Extended Reviews
    cardMerchantRating: "የነጋዴ ደረጃ",
    cardBasedOnReviews: "በ {count} የተረጋገጡ ግምገማዎች ላይ የተመሰረተ",
    badgeVerifiedFeedback: "የተረጋገጠ የደንበኞች አስተያየት",
    trustProductAuthenticity: "የምርት ትክክለኛነት",
    trustAuthenticVerified: "100% ኦሪጅናል መሆኑ የተረጋገጠ",
    trustEscrowPolicy: "የኤስክሮው ክፍያ መልቀቂያ",
    trustPhysicalInspection: "በአካል ሲረከቡ ተረጋግጦ የሚለቀቅ",
    trustDispatchHub: "የስምሪት እና ማዕከላዊ መጋዘን",
    filterAllReviews: "ሁሉም ግምገማዎች ({count})",
    emptyNoMatchingReviews: "በዚህ ደረጃ የተሰጠ ግምገማ የለም",

    // Extended Add Product
    stepInfo: "መረጃ",
    stepPricingStock: "ዋጋ",
    stepPhotos: "ፎቶዎች",
    labelProductTitle: "የምርት ስም / ሞዴል",
    labelBrand: "ብራንድ / አምራች",
    labelSku: "የእቃ መለያ ኮድ (SKU)",
    btnAutoGenerate: "በራሱ አመንጭ",
    labelDescription: "የምርት ዝርዝር ማብራሪያ",
    labelSellingPrice: "የመሸጫ ዋጋ (ETB)",
    labelListPrice: "የቀድሞ / መደበኛ ዋጋ",
    labelStockQty: "ያለ የክምችት መጠን",
    labelLowStockAlert: "የአነስተኛ ክምችት ማስጠንቀቂያ መጠን",
    labelPhotosMedia: "የምርት ፎቶዎች እና ሚዲያ",
    btnUploadPhoto: "የምርት ፎቶ ስቀል",
    readyForInstantPublish: "ምርቱ ለህትመት እና ለካታሎግ ስምሪት ዝግጁ ሆኗል።",
  },

  om: {
    navGroupPerformance: "Raawwii Suuqii",
    navGroupSourcing: "Bittaa Jumlaa (Sourcing)",
    navGroupCatalog: "Kataloogii fi Kuusaa",
    navGroupOrders: "Ajajawwan fi Dhiheessa",
    navGroupReputation: "Maqaa fi Piroofaayilii",

    navOverview: "Daashboordii fi Gurgurtaa",
    navWholesaleSourcing: "Fe'iisa Jumlaa Biti",
    navProducts: "Oomishaalee Koo",
    navAddProduct: "Meeshaa Haaraa Dabali",
    navOrders: "Ajajawwan fi Ergaa",
    navPayouts: "Eskiroo fi Kaffaltii",
    navSubscriptions: "Miseensummaa Suuqii",
    navReviews: "Yaada Bitattootaa",
    navSettings: "Qindaa'ina Suuqii",

    verifiedMerchantBadge: "Daldalaa Mirkanaa'e",
    sourceWholesaleCargoBtn: "Fe'iisa Jumlaa Biti",
    sellerRoleBadge: "GURGURAA",
    logoutBtn: "Ba'i",
    collapseSidebar: "Dhiphisi",
    expandSidebar: "Bal'isi",

    topbarSearchPlaceholder: "Oomishaalee, ajajawwan, maamiltoota barbaadi... (Ctrl+K)",
    availableEscrowBadge: "Qophii:",
    merchantAlertsTitle: "Beeksisa Daldalaa",
    actionableAlertsCount: "Hojiirra kan oolan",
    ordersAwaitingPickup: "Ajajawwan {count} Fudhannaa Eegan",
    ordersAwaitingPickupDesc: "Meeshaalee saamsaa ergamaa qophaa'eef kennaa.",
    lowStockAlerts: "Akeekkachiisa Hir'ina Kuusaa {count}",
    lowStockAlertsDesc: "Kuusaan meeshaa sadarkaa gadi aanutti hir'ateera.",
    storeProfile: "Piroofaayilii Suuqii",
    signOut: "Ba'i",
    loggedOutToast: "Sirna gurguraa keessaa baatan",
    activeMerchantPlan: "Karoora Daldalaa Hojirra Jiru: {plan}",
    refreshDataBtn: "Haaromsi",
    refreshDataSuccess: "Deetaan daldalaa fi ajajawwan walsimaniiru",
    signedOutSuccess: "Sirna gurguraa keessaa baatan",

    bottomNavOverview: "Waliigala",
    bottomNavProducts: "Oomishaalee",
    bottomNavPostItem: "Meeshaa Maxxansi",
    bottomNavOrders: "Ajajawwan",
    bottomNavMenu: "Baafata",

    restockBannerTitle: "Kuusaa Meeshaa Keessan Guuttachuu Barbaadduu?",
    restockBannerBadge: "BITTAA JUMLAA B2B",
    restockBannerDesc: "Kaartoonota, saakoowwan fi fe'iisa konteenaraa kallattiin dhiheessitoota mirkanaa'an irraa gatii gadi aanaadhaan eegumsa Eskiroo CBE fi Telebirr wajjin bitaa.",
    buyWholesaleCargoBtn: "Fe'iisa Jumlaa Biti",

    dashboardTitle: "Daashboordii Hojii Daldalaa",
    liveBackendBadge: "Deetaa Kallattii",
    connectingBadge: "Walqabata jira...",
    telemetrySubtitle: "Odeeffannoo kallattii kataloogii MercatoX, ergama ajajaa fi kaffaltii eskiroo.",
    refreshBtn: "Haaromsi",

    cardProductsTitle: "Oomishaalee",
    cardProductsBadge: "Kataloogii",
    cardProductsDesc: "Meeshaalee suuqii keessatti tarreeffaman",

    cardGrossSalesTitle: "Gurgurtaa Waliigalaa",
    cardGrossSalesDesc: "Galii karaalee hundaan dhufe",

    cardOrdersTitle: "Waliigala Ajajawwanii",
    cardOrdersNewBadge: "haaraa",
    cardOrdersDesc: "Ajajawwan maamiltootaa galmaa'an",

    cardInEscrowTitle: "Eskiroo Keessa",
    cardInEscrowDesc: "OTP ergamaa eegaa jira",

    cardAvailablePayoutTitle: "Kaffaltii Qophaa'e",
    cardWithdrawBtn: "Baasi",
    cardAvailablePayoutDesc: "Kallattiin gara Telebirr fi Baankii Daldalaatti dabarsuuf qophii",

    salesVelocityTitle: "Saffisa Gurgurtaa fi Ajajaa",
    salesVelocitySubtitle: "Galii qulqulluu karaa Telebirr, CBE Birr fi Chapa kaffalame",
    modeProducts: "Maxxanfame vs Gurgurame",
    modeGateways: "Karaalee Kaffaltii",
    modeTimeline: "Gabatee Yeroo",

    ribbonPostedTitle: "Oomishaalee Maxxanfaman",
    ribbonUnitsListed: "gosa tarreeffaman",
    ribbonAcrossItems: "Oomishaalee kataloogii {count} keessatti",

    ribbonSoldTitle: "Oomishaalee Gurguraman",
    ribbonUnitsPurchased: "gosa bitaman",
    ribbonViaChannels: "Karaa Telebirr, CBE fi Chapa",

    ribbonInWarehouseTitle: "Kuusaa Keessa Kan Jiru",
    ribbonUnitsInStock: "gosa kuusaa keessa jiran",
    ribbonAvailableCheckout: "Gurgurtaaf qophii",

    ribbonSellThroughTitle: "Hamma Gurgurtaa (Sell-Through)",
    ribbonSellThroughDesc: "Dhibbeentaa kuusaamaxxanfame keessaa gurgurame",

    timelineOverviewVelocity: "Saffisa Gurgurtaa Waliigalaa",
    timelineDatePrefix: "Guyyaa:",
    ordersProcessedUnit: "ajajawwan xumuraman",
    swipeToInspectItems: "← Meeshaalee ilaaluuf gara cinaatti dhiiba →",
    productsUnit: "Oomishaalee",
    percentSoldBadge: "%{percent} Gurgurame",

    noCatalogProductsTitle: "Kataloogii Suuqii Keessatti Oomishni Hin Jiru",
    noCatalogProductsDesc: "Walitti dhufeenya meeshaalee maxxanfamanii fi gurguramanii giraafii kanarratti arguuf oomisha dabaladhaa.",
    addFirstProductBtn: "Oomisha Jalqabaa Dabali",

    noSalesTrendsTitle: "Adeemsi Gurgurtaa Ammatti Hin Galmoofne",
    noSalesTrendsDesc: "Yeroo ajajawwan xumuraman giraafiin saffisa gurgurtaa kun ofumaan guutama.",

    bestSellersPieTitle: "Oomishaalee Baay'ee Gurguraman (Pie)",
    byUnitsSoldSubtitle: "baay'ina gurgurameen",
    noSalesYet: "Gurgurtaan hin jiru",
    unitsSoldLabel: "gurgurame",

    telebirrName: "Telebirr SuperApp",
    telebirrTagline: "Kaffaltii eskiroo mobaayila Itiyoo Telekoom",
    cbeName: "CBE Birr Daldalaa",
    cbeTagline: "Kaffaltii Baankii Daldala Itoophiyaa",
    chapaName: "Chapa Gateway",
    chapaTagline: "Kaffaltii kaardii Visa, Mastercard fi QR",
    feeLabel: "kaffaltii",
    netProcessedLabel: "Daldala Qulqulluu",
    ordersShareText: "Ajaja {orders} (%{share} hamma waliigalaa)",
    escrowProtectedBadge: "Eskiroon Kan Eegame",
    readyStatus: "Qophii",
    gatewayEscrowNotice: "Kaffaltiin maamiltootaa Telebirr, CBE Birr fi Chapa hundi hamma OTPn mirkanaa'utti Eskiroo MercatoX keessatti amanamummaadhaan eegama.",
    payoutAccountsLink: "Herregawwan Kaffaltii",

    topSellingTitle: "Oomishaalee Suuqii Baay'ee Gurguraman",
    manageCatalogLink: "Kataloogii Bulchi",
    noProductsSoldYet: "Gurgurtaan oomishaa hin galmoofne. Yeroo ajajawwan xumuraman asitti tarreeffamu.",

    incomingOrdersBadge: "Ajajawwan Dhiyaatan",
    ordersAwaitingDispatchTitle: "Ajajawwan {count} Ergaaf Eegan",
    courierHandoverDesc: "Ajaja maamilaa mirkaneessaa fi koodii OTPtiin ergamaaf kennaa.",
    openOrderManagerBtn: "Wiirtuu Ajajaa Bani",

    // --- Products Page ---
    productsCatalogTitle: "Kataloogii Suuqii Daldalaa",
    productsSubtitle: "Meeshaalee, hamma kuusaa kallattii fi gatii oomishaa karaalee suuqii hundaan bulchaa.",
    addProductBtn: "Oomisha Dabali",
    searchProductsPlaceholder: "Mata-duree, SKU, ykn gosaan barbaadi...",
    allCategoriesFilter: "Gosa Hunda",
    viewComparison: "Waldorgomsiisa",
    viewTable: "Gabatee",
    postedUnitsLabel: "Gosa Maxxanfame",
    unitsSoldLabel2: "Gosa Gurgurame",
    inStockLabel: "Kuusaa Keessa",
    lowStockBadge: "Kuusaa Gadi Aanaa",
    activeBadge: "Hojiirra Kan Jiru",
    restockTenBtn: "+10 Guuti",
    tableThProductTitle: "Mata-duree Oomishaa",
    tableThCategory: "Gosa",
    tableThSku: "Koodii SKU",
    tableThPrice: "Gatii (ETB)",
    tableThStock: "Kuusaa",
    tableThStatus: "Haala",
    tableThActions: "Tarkaanfiiwwan",
    emptyNoProductsTitle: "Oomishni Hin Argamne",
    emptyNoProductsDesc: "Oomisha keessan isa jalqabaa ibsa guutuu fi suuraalee qulqullina qabaniin maxxansaa.",
    delistProductToast: "Oomishni kataloogii keessaa haqameera",
    stockUpdatedToast: "Kuusaan milkaa'inaan haaromfameera",

    // --- Orders Page ---
    ordersTitle: "Wiirtuu Ajajawwan Maamilaa fi Ergaa",
    ordersSubtitle: "Ajaja bitattootaa guutaa, koodii OTP mirkaneessaa, fi ergama fe'iisaa hordofaa.",
    tabAllOrders: "Ajaja Hunda",
    tabReadyForPickup: "Fudhannaaf Qophii",
    tabInTransit: "Karaarra Kan Jiru",
    tabDelivered: "Kan Dhaqqabe",
    tableThOrderDate: "Lakkoofsa Ajajaa fi Guyyaa",
    tableThCustomerZone: "Maamila fi Bakka",
    tableThItemsSummary: "Gabaasa Meeshaalee",
    tableThTotalAmount: "Waliigala Gatii",
    tableThEscrowStatus: "Haala Eskiroo",
    tableThFulfillment: "Haala Ergaa",
    statusHeldInEscrow: "Eskiroo Keessa",
    statusReleased: "Gadi Dhiifame",
    statusAwaitingCourier: "Ergamaa Eegaa Jira",
    statusDeliveredEscrowSettled: "Dhaqqabeera & Kaffalameera",
    btnHandoverCourier: "Ergamaaf Kenni",
    btnConfirmDeliveryOtp: "OTP Maamilaa Mirkaneessi",
    btnCallCustomer: "Bilbili",
    emptyOrdersTitle: "Ajajni Maamilaa Hin Jiru",
    emptyOrdersDesc: "Ajajawwan maamiltootaa suuqii keessan irraa dhiyaatan hundi asitti kallattiin mul'atu.",

    // --- Payouts / Escrow Page ---
    payoutsTitle: "Wiirtuu Eskiroo fi Kaffaltii",
    payoutsSubtitle: "Galmee kallattii kaffaltii maamiltootaa, qabinsa eskiroo fi dabarsa baankii.",
    btnRequestPayout: "Kaffaltii Gaafadhu",
    tabLedgerCustomerPayments: "Kaffaltii Maamiltootaa",
    tabLedgerPayoutHistory: "Seenaa Dabarsa Kaffaltii",
    cardTotalCustomerPayments: "Waliigala Kaffaltii Maamiltootaa",
    cardLockedDeliveryEscrow: "Eskiroo Dhiheessaa Keessatti Kan Qabame",
    cardClearedAvailablePayout: "Kan Mirkanaa'e / Kaffaltii Qophaa'e",
    cardPaymentChannels: "Karaalee Kaffaltii",
    tableThPaymentIdTx: "Waraqaa Kaffaltii fi Tx Ref",
    tableThCustomerWhoPaid: "Maamila (Kan Kaffale)",
    tableThOrderProductsPaid: "Ajaja fi Oomisha Kaffalameef",
    tableThPaymentMethod: "Mala Kaffaltii",
    tableThAmountPaid: "Hamma Kaffalame",
    tableThStatusEscrow: "Haala fi Eskiroo",
    tableThPayoutId: "Waraqaa Dabarsa Kaffaltii",
    tableThLinkedOrder: "Kaffaltii / Ajaja Walqabate",
    tableThDateTime: "Guyyaa fi Sa'aatii",
    tableThDestinationChannel: "Karaa Itti Dabarfame",
    tableThGrossFee: "Waliigala / Kaffaltii Tajaajilaa",
    tableThNetDisbursed: "Qulqulluu Kan Dabarfame",
    tableThReference: "Wabii",

    // --- Wholesale Cargo Page ---
    wholesaleTitle: "Wiirtuu Bittaa Fe'iisa Jumlaa B2B",
    wholesaleSubtitle: "Kaartoonota, saakoowwan fi konteenaroota kallattiin dhiheessitoota gurguddoo irraa gatii gadi aanaadhaan bitaa.",
    btnAddToCart: "Gara Gaarii Jumlaatti Dabali",
    cartCheckout: "Gaarii",
    filterMoq: "Hamma Ajaja Gadi Aanaa (MOQ)",

    // --- Reviews Page ---
    reviewsTitle: "Yaada Bitattootaa fi Sadarkaa Maamiltootaa",
    reviewsSubtitle: "Yaada bitattoota mirkanaa'an irraa dhufe hordofaa, deebii kennuudhaan maqaa suuqii keessanii cimsaa.",
    verifiedBuyer: "Bitaa Mirkanaa'e",
    merchantReply: "Deebii Daldalaa",
    btnReply: "Deebisi",
    placeholderReply: "Yaada maamilaaf deebii kabajamaa asitti barreessaa...",
    btnSendReply: "Deebii Ergi",

    // --- Subscriptions Page ---
    subscriptionsTitle: "Miseensummaa Suuqii fi Sadarkaalee Guddinaa",
    subscriptionsSubtitle: "Kaffaltii daldalaa gadi aanaa, dursa ergaa fe'iisaa, fi daangaa maxxansa oomishaa bal'aa argadhaa.",
    btnUpgradePlan: "Sadarkaa Fooyyessi",
    currentPlanBadge: "Sadarkaa Ammaa Hojirra Jiru",
    billingMonthly: "Ji'atti",
    billingAnnual: "Waggaatti (Qusannaa 15%)",

    // --- Settings Page ---
    settingsTitle: "Piroofaayilii Suuqii fi Qindaa'ina Hojii",
    settingsSubtitle: "Maqaa suuqii, hayyama daldalaa fi TIN, bakka kuusaa, fi herrega kaffaltii qindeessaa.",
    btnSaveSettings: "Qindaa'ina Olkaayi",
    labelStoreName: "Maqaa Daldala Suuqii",
    labelSubCity: "Kutaa Magaalaa",
    labelTinNumber: "Lakkoofsa TIN",
    labelPayoutMethod: "Karaa Kaffaltii Idilee",
    labelStoreHours: "Sa'aatii Hojii fi Ergaa",

    // --- Add Product Page ---
    addProductTitle: "Maxxansa Oomisha Daldalaa Haaraa Dabali",
    stepCategory: "1. Gosa Filadhaa",
    stepDetails: "2. Ibsa Oomishaa fi Gatii",
    stepSpecs: "3. Ibsa Teeknikaa",
    stepReview: "4. Keessa Deebi'i & Maxxansi",
    btnNext: "Itti Fufi",
    btnBack: "Duggetti Deebi'i",
    btnPublish: "Oomisha Maxxansi",

    // Extended Subscriptions
    quotaTitle: "Qoqqoodama Tarreeffama Oomishaa",
    quotaUnlimited: "Dandeettii Daangaa Hin Qabne",
    quotaRemaining: "{count} Hafe",
    quotaUsed: "{used}/{max} Itti Fayyadame",
    quotaReachedDesc: "Daangaan oomisha tarreessuu dhumateera (0 hafe). Dabalata dabaluuf miseensummaa haaromsaa!",
    quotaSlotsDesc: "Bakka tarreeffama oomishaa dabalataa {count} qabdu.",
    quotaUnlimitedDesc: "Oomishaaleen {count} suuqii keessatti argamu • Bakka kuusaa daangaa hin qabne.",
    escrowCommissionTitle: "Komishinii Eskiroo",
    reducedByPercent: "{rate}% hir'ateera",
    standardCommission: "Idilee 3.5%",
    storeTrustBadgeTitle: "Asxaa Amanamummaa Suuqii",
    verifiedSellerBadge: "Gurguraa Mirkanaa'e",
    standardBadge: "Idilee",
    payoutProcessingTitle: "Adeemsa Kaffaltii",
    instantPayout: "Battalatti (Guyyaa Sanatti)",
    priorityPayout: "Dursa (Sa'aatii 24)",
    standardPayout: "Idilee (Sa'aatii 48)",
    availablePlansTitle: "Karoora Gurgurtotaaf Dhiyaatan",
    availablePlansDesc: "Karoora hamma gurgurtaa keessaniin wal simu filadhaa. Yeroo barbaaddan haaromsaa ykn guddisaa.",
    save20Percent: "20% Qusadhaa",
    currentActivePlanBadge: "Karoora Ammaa Hojirra Jiru",
    mostPopularBadge: "Baay'ee Filatamaa",
    includedBenefitsLabel: "Faayidaalee Dabalaman:",
    btnRenewPlan: "Haaromsaa {plan}",
    btnUpgradeToPlan: "Gara {plan} Guddisaa",
    btnSwitchToPlan: "Gara {plan} Jijjiiraa",
    supportedPaymentMethodsTitle: "Malleen Kaffaltii Itoophiyaa Deeggaraman",
    supportedPaymentMethodsDesc: "Kaffaltiiwwan miseensummaa hundi amansiisummaan raawwatamu, yeroo mirkanaa'u battalatti hojjata.",
    modalSubscribeTitle: "{plan} Galmaa'aa",
    modalBillingPeriod: "Yeroo Kaffaltii",
    modalAmountDue: "Hamma Kaffalamu",
    modalSelectPaymentMethod: "Mala Kaffaltii Filadhaa",
    modalPayViaChapa: "{amount} ETB Chapa tiin kaffalaa",
    modalPayAndSubscribe: "{amount} ETB Kaffalaa Galmaa'aa",
    modalActivateFree: "Karoora Bilisaa Hojirra Oolchaa",
    modalProcessingPayment: "Kaffaltiin adeemsifamaa jira...",
    modalSuccessTitle: "Miseensummaan Milkaa'inaan Hojirra Ooleera!",
    modalSuccessDesc: "Amma {plan} irratti galmooftaniittu. Faayidaaleen keessan qophii dha.",
    modalBackToDashboard: "Gara Daashboordiitti Deebi'i",

    // Extended Settings
    sectionStoreIdentity: "Eenyummaa Suuqii fi Teessoo",
    sectionEscrowPayout: "Kaffaltii Eskiroo Fudhachuu",
    sectionLogisticsHours: "Hojii Suuqii fi Sa'aatii Dhiheessaa",
    sectionNotifications: "Beeksisoota fi Akeekkachiisa",
    labelStoreHandle: "Geessituu Suuqii (URL)",
    labelSupportEmail: "Imeelii Deeggarsa Maamiltootaa",
    labelPhone: "Lakkoofsa Bilbilaa",
    labelAutoSettle: "Kaffaltii Eskiroo Ofumaan Raawwatamu",
    labelStoreStatus: "Haala Hojii Suuqii",
    labelOpenTime: "Sa'aatii Banamiinsaa",
    labelCloseTime: "Sa'aatii Cufamiinsaa",
    labelWorkingDays: "Guyyoota Hojii",
    labelSmsAlerts: "Akeekkachiisa Ergaa Gabaabaa (SMS)",
    labelLowStockThreshold: "Hamma Kuusaa Xiqqaachuu Akeekkachiisu",
    statusStoreOpen: "Bantameera (Ajaja fudhata)",
    statusStoreClosed: "Cufameera (Yeroof dhaabbate)",

    // Extended Wholesale & Checkout
    searchWholesalePlaceholder: "Kaartooniiwwan jumlaa, elektirooniksii, buna, uffata barbaadaa...",
    btnBrowseSuppliers: "Tarree Suuqota Dhiheessitootaa Ilaalaa",
    wholesaleProcurementCartTitle: "Gaarii Bittaa Jumlaa",
    btnProceedWholesaleCheckout: "Gara Xumura Bittaa Jumlaatti Qajeelaa",
    wholesaleCheckoutTitle: "Bittaa Fe'iisa Daldalaa B2B",
    stepDepotSelection: "1. Bakka Buufata Fe'iisaa Filadhaa",
    stepPaymentMethod: "2. Mala Kaffaltii Eskiroo Daldalaa",
    stepOrderReview: "3. Cuunfaa Bittaa Waliigalaa",
    labelConsolidatedTotal: "Gatii Fe'iisaa Waliigalaa:",
    btnConfirmWholesaleEscrow: "Kaffaltii Eskiroo Cufuun Fe'iisa Ergaa",
    wholesaleEscrowProtectedBadge: "100% Eskiroon Eegamaa",

    // Extended Reviews
    cardMerchantRating: "Sadarkaa Gurguraa",
    cardBasedOnReviews: "Yaada mirkanaa'e {count} irratti hundaa'e",
    badgeVerifiedFeedback: "Yaada Maamila Mirkanaa'e",
    trustProductAuthenticity: "Dhugummaa Oomishaa",
    trustAuthenticVerified: "100% Orijinaala Ta'uun Mirkanaa'e",
    trustEscrowPolicy: "Gadi Dhiisiinsa Eskiroo",
    trustPhysicalInspection: "Qaamaan Fuudhatamee Kan Mirkanaa'u",
    trustDispatchHub: "Buufata Ergaa fi Kuusaa",
    filterAllReviews: "Yaada Hunda ({count})",
    emptyNoMatchingReviews: "Sadarkaa kanaan yaanni hin jiru",

    // Extended Add Product
    stepInfo: "Oodeeffannoo",
    stepPricingStock: "Gatii",
    stepPhotos: "Suuraalee",
    labelProductTitle: "Maqaa Oomishaa / Moodela",
    labelBrand: "Akaakuu / Oomishtuu",
    labelSku: "Koodii Meeshaa (SKU)",
    btnAutoGenerate: "Ofumaan Uumi",
    labelDescription: "Ibsa Oomishaa",
    labelSellingPrice: "Gatii Gurgurtaa (ETB)",
    labelListPrice: "Gatii Durii / Idilee",
    labelStockQty: "Hamma Kuusaa Jiru",
    labelLowStockAlert: "Hamma Kuusaa Xiqqaachuu Akeekkachiisu",
    labelPhotosMedia: "Suuraalee fi Miidiyaa Oomishaa",
    btnUploadPhoto: "Suuraa Oomishaa Fe'aa",
    readyForInstantPublish: "Oomishni maxxansaaf qophii ta'eera.",
  },

  ti: {
    navGroupPerformance: "ኣፈጻጽማ ድኳን",
    navGroupSourcing: "ናይ ጅምላ ዕዳጋ (Sourcing)",
    navGroupCatalog: "ካታሎግን ክምችትን",
    navGroupOrders: "ትእዛዛትን ምብፃሕን",
    navGroupReputation: "ዝናን መለልያን",

    navOverview: "ዳሽቦርድን መሸጣን",
    navWholesaleSourcing: "ናይ ጅምላ ጽዕነት ግዛእ",
    navProducts: "ፍርያተይ",
    navAddProduct: "ሓዱሽ ኣቕሓ ወስኽ",
    navOrders: "ትእዛዛትን ስምሪትን",
    navPayouts: "ኤስክሮውን ክፍሊታትን",
    navSubscriptions: "ምዝገባ ድኳን",
    navReviews: "ገምጋም ዓደግቲ",
    navSettings: "ቅጥዕታት ድኳን",

    verifiedMerchantBadge: "ዝተረጋገጸ ነጋዳይ",
    sourceWholesaleCargoBtn: "ናይ ጅምላ ጽዕነት ግዛእ",
    sellerRoleBadge: "ሸያጢ",
    logoutBtn: "ውጻእ",
    collapseSidebar: "ኣሕጽር",
    expandSidebar: "ኣስፍሕ",

    topbarSearchPlaceholder: "ፍርያት፣ ትእዛዛት፣ ዓደግቲ ድለ... (Ctrl+K)",
    availableEscrowBadge: "ዝተዳለወ፦",
    merchantAlertsTitle: "ናይ ነጋዳይ ሓበሬታታት",
    actionableAlertsCount: "ስጉምቲ ዝደልዩ",
    ordersAwaitingPickup: "{count} ንምውሳድ ዝተዳለዉ ትእዛዛት",
    ordersAwaitingPickupDesc: "ኣቑሑት ዓሺግኩም ንዝተመደበ ኣጓዓዚ ኣረክቡ።",
    lowStockAlerts: "{count} ናይ ውሑድ ክምችት መጠንቀቕታታት",
    lowStockAlertsDesc: "ኣብ መኽዘን ዘሎ ክምችት ካብ ትሑት መጠን ንታሕቲ ጎዲሉ ኣሎ።",
    storeProfile: "መለለዪ ድኳን",
    signOut: "ውጻእ",
    loggedOutToast: "ካብ ናይ ነጋዳይ ኮንሶል ወጺእኩም",
    activeMerchantPlan: "ንጡፍ ናይ ነጋዳይ ትልሚ፦ {plan}",
    refreshDataBtn: "ሓድሽ",
    refreshDataSuccess: "ናይ ነጋዳይ ሓበሬታታትን ትእዛዛትን ተሰማሚዖም",
    signedOutSuccess: "ካብ ናይ ነጋዳይ ኮንሶል ወጺእኩም",

    bottomNavOverview: "ሓፈሻዊ",
    bottomNavProducts: "ፍርያት",
    bottomNavPostItem: "ኣቕሓ ለጥፍ",
    bottomNavOrders: "ትእዛዛት",
    bottomNavMenu: "ሜኑ",

    restockBannerTitle: "ናይ ድኳንኩም ክምችት ክተማልኡ ትደልዩ ዶ?",
    restockBannerBadge: "ናይ ጅምላ ዕዳጋ B2B",
    restockBannerDesc: "ካርቶናት፣ ሳንጣታትን ናይ ኮንቴይነር ጽዕነታትን ብቐጥታ ካብ ዝተረጋገጹ ኣቕረብትን ኣእተውትን ብቅናሽ ዋጋ ምስ ናይ CBEን ቴሌብርን ኤስክሮው ውሕስነት ግዝኡ።",
    buyWholesaleCargoBtn: "ናይ ጅምላ ጽዕነት ግዛእ",

    dashboardTitle: "ናይ ነጋዳይ ስራሕቲ ዳሽቦርድ",
    liveBackendBadge: "ቀጥታ ካብ ዳታቤዝ",
    connectingBadge: "ይራኸብ ኣሎ...",
    telemetrySubtitle: "ካብ መርካቶ ኤክስ ካታሎግ፣ መስመር ትእዛዝን ናይ ኤስክሮው ክፍሊትን ዝመጽእ ቀጥታዊ ሓበሬታ።",
    refreshBtn: "ሓድሽ",

    cardProductsTitle: "ፍርያት",
    cardProductsBadge: "ካታሎግ",
    cardProductsDesc: "ኣብ ድኳን ዝተዘርዝሩ ኣቑሑት",

    cardGrossSalesTitle: "ሓፈሻዊ መሸጣ",
    cardGrossSalesDesc: "ብኹሎም መገድታት ዝተረኽበ እቶት",

    cardOrdersTitle: "ጠቕላላ ትእዛዛት",
    cardOrdersNewBadge: "ሓዱሽ",
    cardOrdersDesc: "ዝተመዝገቡ ናይ ዓደግቲ ትእዛዛት",

    cardInEscrowTitle: "ኣብ ኤስክሮው ዘሎ",
    cardInEscrowDesc: "ናይ መብጽሒ OTP ይጽበ ኣሎ",

    cardAvailablePayoutTitle: "ክወጽእ ዝኽእል ክፍሊት",
    cardWithdrawBtn: "ኣውጽእ",
    cardAvailablePayoutDesc: "ቀጥታ ናብ ቴሌብርን ንግዲ ባንክን ንምስግጋር ዝተዳለወ",

    salesVelocityTitle: "ናይ መሸጣን ትእዛዝን ቅልጣፈ",
    salesVelocitySubtitle: "ብቴሌብር፣ ሲቢኢ ብርን ቻፓን ዝተረኽበ ጽሩይ እቶት",
    modeProducts: "ዝቐረበን ዝተሸጠን",
    modeGateways: "ናይ ክፍሊት መገድታት",
    modeTimeline: "ናይ ግዜ ሰሌዳ",

    ribbonPostedTitle: "ዝቐረቡ ፍርያት",
    ribbonUnitsListed: "ዝተዘርዝሩ ፍርያት",
    ribbonAcrossItems: "ኣብ {count} ናይ ካታሎግ ኣቑሑት",

    ribbonSoldTitle: "ዝተሸጡ ፍርያት",
    ribbonUnitsPurchased: "ዝተገዝኡ ፍርያት",
    ribbonViaChannels: "ብቴሌብር፣ ሲቢኢን ቻፓን ኣቢሉ",

    ribbonInWarehouseTitle: "ኣብ መኽዘን ዘሎ",
    ribbonUnitsInStock: "ኣብ ክምችት ዘለዉ",
    ribbonAvailableCheckout: "ንመሸጣ ዝተዳለወ",

    ribbonSellThroughTitle: "ናይ መሸጣ መጠን (Sell-Through)",
    ribbonSellThroughDesc: "ካብ ዝተዘርዘረ ክምችት ዝተሸጠ ሚእታዊት",

    timelineOverviewVelocity: "ሓፈሻዊ ናይ መሸጣ ቅልጣፈ",
    timelineDatePrefix: "ዕለት፦",
    ordersProcessedUnit: "ትእዛዛት ተዛዚሞም",
    swipeToInspectItems: "← ኣቑሑት ንምርኣይ ብጎኒ ስሓቡ →",
    productsUnit: "ፍርያት",
    percentSoldBadge: "{percent}% ተሸይጡ",

    noCatalogProductsTitle: "ክሳብ ሕዚ ኣብ ድኳንኩም ካታሎግ ዝኾነ ፍርያት የለን",
    noCatalogProductsDesc: "ዝቐረቡን ዝተሸጡን ፍርያት ርክብ ኣብዚ ግራፍ ንምርኣይ ናብ ካታሎግኩም ኣቑሑት ወስኹ።",
    addFirstProductBtn: "ቀዳማይ ፍርያት ወስኽ",

    noSalesTrendsTitle: "ክሳብ ሕዚ ዝተመዝገበ ናይ መሸጣ ኣንፈት የለን",
    noSalesTrendsDesc: "ትእዛዛት ምስ ተዛዘሙ እዚ ናይ መሸጣ ቅልጣፈ ግራፍ ብባዕሉ ይምላእ።",

    bestSellersPieTitle: "ተፈተውቲ ፍርያት (Pie)",
    byUnitsSoldSubtitle: "ብዝተሸጠ መጠን መሰረት",
    noSalesYet: "ክሳብ ሕዚ መሸጣ የለን",
    unitsSoldLabel: "ተሸይጡ",

    telebirrName: "ቴሌብር ሱፐርኣፕ",
    telebirrTagline: "ናይ ኢትዮ ቴሌኮም ሞባይል ዋሌት ኤስክሮው ክፍሊት",
    cbeName: "ናይ ኢትዮጵያ ንግዲ ባንክ (CBE Birr)",
    cbeTagline: "ናይ ንግዲ ባንክ ቀጥታዊ ናይ ባንክ ምትእስሳር",
    chapaName: "ቻፓ (Chapa Gateway)",
    chapaTagline: "ናይ ቪዛ፣ ማስተርካርድን QRን ነጋዳይ ክፍሊት",
    feeLabel: "ክፍሊት",
    netProcessedLabel: "ጽሩይ ዝተሰላሰለ",
    ordersShareText: "{orders} ትእዛዛት (ካብ ጠቕላላ {share}%)",
    escrowProtectedBadge: "ብኤስክሮው ዝተሓለወ",
    readyStatus: "ድሉው",
    gatewayEscrowNotice: "ብቴሌብር፣ ብሲቢኢ ብርን ቻፓን ዝተኸፍሉ ናይ ዓደግቲ ክፍሊታት ኩሎም እቲ ኣቕሓ በጺሑ OTP ብድምጺ ክሳብ ዝረጋገጽ ኣብ መርካቶ ኤክስ ኤስክሮው ብውሕስነት ይዕቀቡ።",
    payoutAccountsLink: "ናይ ክፍሊት ሕሳባት",

    topSellingTitle: "ብብዝሒ ዝተሸጡ ናይ ድኳን ኣቑሑት",
    manageCatalogLink: "ካታሎግ ኣመሓድር",
    noProductsSoldYet: "ክሳብ ሕዚ ዝተመዝገበ ናይ ፍርያት መሸጣ የለን። ትእዛዛት ምስ ተፈጸሙ ኣብዚ ይዝረዘሩ።",

    incomingOrdersBadge: "ሓደሽቲ ትእዛዛት",
    ordersAwaitingDispatchTitle: "{count} ክፍነዉ ዝጽበዩ ዘለዉ ትእዛዛት",
    courierHandoverDesc: "ናይ ዓደግቲ ትእዛዛት ኣረጋግጹን ብOTP ኮድ ንኣብጻሒ ኣረክቡን።",
    openOrderManagerBtn: "ናይ ትእዛዝ ማእከል ክፈት",

    // --- Products Page ---
    productsCatalogTitle: "ናይ ነጋዳይ ድኳን ካታሎግ",
    productsSubtitle: "ኣብ ድኳን ዝተዘርዝሩ ኣቑሑት፣ ናይ ክምችት መጠንን ዋጋን ብኹሎም ናይ ድኳን መስመራት ኣመሓድሩ።",
    addProductBtn: "ፍርያት ወስኽ",
    searchProductsPlaceholder: "ብኣርእስቲ፣ SKU ወይ ብዓይነት ድለ...",
    allCategoriesFilter: "ኩሎም ዓይነታት",
    viewComparison: "ምንጽጻር",
    viewTable: "ሰሌዳ",
    postedUnitsLabel: "ዝተዘረዘሩ ፍርያት",
    unitsSoldLabel2: "ዝተሸጡ ፍርያት",
    inStockLabel: "ኣብ መኽዘን ዘሎ",
    lowStockBadge: "ውሑድ ክምችት",
    activeBadge: "ንጡፍ",
    restockTenBtn: "+10 ምላእ",
    tableThProductTitle: "ስም ፍርያት",
    tableThCategory: "ዓይነት",
    tableThSku: "ኮድ SKU",
    tableThPrice: "ዋጋ (ቅርሺ)",
    tableThStock: "ክምችት",
    tableThStatus: "ኩነታት",
    tableThActions: "ተግባራት",
    emptyNoProductsTitle: "ምንም ፍርያት ኣይተረኽበን",
    emptyNoProductsDesc: "ናይ መጀመርታ ፍርያትኩም ምስ ምሉእ መብርህን ጽሬት ዘለዎም ስእልታትን ለጥፉ።",
    delistProductToast: "እቲ ፍርያት ካብ ካታሎግ ተሰሪዙ",
    stockUpdatedToast: "ክምችት ብትኽክል ተመሓይሹ",

    // --- Orders Page ---
    ordersTitle: "ማእከል ትእዛዛትን ስምሪትን",
    ordersSubtitle: "ናይ ዓደግቲ ትእዛዛት ኣዳልዉ፣ ናይ መብጽሒ OTP ኮድ ኣረጋግጹ፣ ከምኡ'ውን ናይ ኣጓዓዝቲ ስምሪት ተኸታተሉ።",
    tabAllOrders: "ኩሎም ትእዛዛት",
    tabReadyForPickup: "ንኣጓዓዚ ዝተዳለዉ",
    tabInTransit: "ኣብ ጉዕዞ ዘሎ",
    tabDelivered: "ዝበጽሑ",
    tableThOrderDate: "ቑጽሪ ትእዛዝን መዓልትን",
    tableThCustomerZone: "ዓዳግን ኣድራሻን",
    tableThItemsSummary: "ዝርዝር ኣቑሑት",
    tableThTotalAmount: "ጠቕላላ ክፍሊት",
    tableThEscrowStatus: "ኩነታት ኤስክሮው",
    tableThFulfillment: "ናይ ምብጻሕ ኩነታት",
    statusHeldInEscrow: "ኣብ ኤስክሮው ዘሎ",
    statusReleased: "ተፈንዩ",
    statusAwaitingCourier: "ኣጓዓዚ ይጽበ ኣሎ",
    statusDeliveredEscrowSettled: "በጺሑን ተኸፊሉን",
    btnHandoverCourier: "ንኣጓዓዚ ኣረክብ",
    btnConfirmDeliveryOtp: "ናይ ዓዳጊ OTP ኣረጋግጽ",
    btnCallCustomer: "ደውል",
    emptyOrdersTitle: "ክሳብ ሕዚ ምንም ትእዛዝ የለን",
    emptyOrdersDesc: "ዓደግቲ ካብ ድኳንኩም ዝእዝዝዎም ኣቑሑት ኩሎም ኣብዚ ብቐጥታ ይበጽሑ።",

    // --- Payouts / Escrow Page ---
    payoutsTitle: "ማእከል ኤስክሮውን ክፍሊትን",
    payoutsSubtitle: "ናይ ዓደግቲ ክፍሊት፣ ኣብ ናይ ምብጻሕ ኤስክሮው ዝተታሕዙን ናብ ባንኪ ዝተመሓላለፉን ቀጥታዊ መዝገብ።",
    btnRequestPayout: "ክፍሊት ሕተት",
    tabLedgerCustomerPayments: "ናይ ዓደግቲ ክፍሊታት",
    tabLedgerPayoutHistory: "ታሪኽ ዝተመሓላለፉ ክፍሊታት",
    cardTotalCustomerPayments: "ጠቕላላ ናይ ዓደግቲ ክፍሊት",
    cardLockedDeliveryEscrow: "ኣብ ናይ ምብጻሕ ኤስክሮው ዝተታሕዘ",
    cardClearedAvailablePayout: "ዝተረጋገጸ / ድሉው ክፍሊት",
    cardPaymentChannels: "ናይ ክፍሊት መገድታት",
    tableThPaymentIdTx: "መለለዪ ክፍሊትን Tx Ref",
    tableThCustomerWhoPaid: "ዓዳጊ (ዝኸፈለ)",
    tableThOrderProductsPaid: "ትእዛዝን ዝተኸፈለሎም ኣቑሑትን",
    tableThPaymentMethod: "ናይ ክፍሊት ሜላ",
    tableThAmountPaid: "ዝተኸፈለ መጠን",
    tableThStatusEscrow: "ኩነታትን ኤስክሮውን",
    tableThPayoutId: "መለለዪ ምምሕልላፍ ክፍሊት",
    tableThLinkedOrder: "ዝተኣሳሰረ ክፍሊት / ትእዛዝ",
    tableThDateTime: "መዓልትን ሰዓትን",
    tableThDestinationChannel: "ዝተቐበለ ባንኪ / ዋሌት",
    tableThGrossFee: "ጠቕላላ / ናይ ኣገልግሎት ክፍሊት",
    tableThNetDisbursed: "ጽሩይ ዝተመሓላለፈ",
    tableThReference: "መወከሲ",

    // --- Wholesale Cargo Page ---
    wholesaleTitle: "ማእከል ናይ ጅምላ ጽዕነት ዕዳጋ B2B",
    wholesaleSubtitle: "ካርቶናት፣ ሳንጣታትን ኮንቴይነራትን ብቐጥታ ካብ ዝተረጋገጹ ኣእተውትን ኣቕረብትን ብቅናሽ ናይ ጅምላ ዋጋን ብኤስክሮው ውሕስነትን ግዝኡ።",
    btnAddToCart: "ናብ ናይ ጅምላ ሳንጣ ወስኽ",
    cartCheckout: "ሳንጣ",
    filterMoq: "ትሑት መጠን ትእዛዝ (MOQ)",

    // --- Reviews Page ---
    reviewsTitle: "ገምጋም ዓደግትን ደረጃታት ዓደግትን",
    reviewsSubtitle: "ካብ ዝተረጋገጹ ዓደግቲ ዝተውሃቡ ርእይቶታትን ደረጃታትን ተኸታተሉ፤ ናይ ድኳንኩም ዝና ንምዕባይ መልሲ ሃቡ።",
    verifiedBuyer: "ዝተረጋገጸ ዓዳጊ",
    merchantReply: "መልሲ ነጋዳይ",
    btnReply: "መልሲ ሃብ",
    placeholderReply: "ንናይ ዓዳጊ ገምጋም ግቡእ መልሲ ኣብዚ ጽሓፉ...",
    btnSendReply: "መልሲ ስደድ",

    // --- Subscriptions Page ---
    subscriptionsTitle: "ምዝገባ ድኳንን ናይ ዕብየት ደረጃታትን",
    subscriptionsSubtitle: "ትሑት ናይ ንግዲ ክፍሊት፣ ቀዳምነት ናይ ኣጓዓዚ ስምሪትን ሰፊሕ ናይ ፍርያት ምዝርዛር ደረትን ርከቡ።",
    btnUpgradePlan: "ደረጃ ኣመሓይሽ",
    currentPlanBadge: "ናይ ሕዚ ንጡፍ ደረጃ",
    billingMonthly: "ወርሓዊ",
    billingAnnual: "ዓመታዊ (15% ቅናሽ)",

    // --- Settings Page ---
    settingsTitle: "መለለዪ ድኳንን ናይ ስራሕቲ ቅጥዕታትን",
    settingsSubtitle: "ስም ድኳን፣ ናይ ንግዲ ፍቓድን TINን፣ ናይ ከባቢ መኽዘን ኣድራሻን ናይ ክፍሊት ሕሳባትን ኣመዓራርዩ።",
    btnSaveSettings: "ቅጥዕታት ዓቅብ",
    labelStoreName: "ናይ ንግዲ ስም ድኳን",
    labelSubCity: "ክፍለ ከተማ",
    labelTinNumber: "ቑጽሪ TIN",
    labelPayoutMethod: "ቀንዲ ናይ ክፍሊት መገዲ",
    labelStoreHours: "ናይ ስራሕ ሰዓታትን ስምሪትን",

    // --- Add Product Page ---
    addProductTitle: "ሓዱሽ ናይ ንግዲ ፍርያት መዘርዘሪ ወስኽ",
    stepCategory: "1. ዓይነት ምረጹ",
    stepDetails: "2. ዝርዝር ፍርያትን ዋጋን",
    stepSpecs: "3. ቴክኒካዊ መብርሂታት",
    stepReview: "4. ገምግምን ለጥፍን",
    btnNext: "ቐጽል",
    btnBack: "ተመለስ",
    btnPublish: "ነቲ ፍርያት ለጥፎ",

    // Extended Subscriptions
    quotaTitle: "ኮታ ዝርዝር ፍርያት",
    quotaUnlimited: "ደረት ዘይብሉ ዓቕሚ",
    quotaRemaining: "{count} ዝተረፈ",
    quotaUsed: "{used}/{max} ኣብ ጥቕሚ ዝወዓለ",
    quotaReachedDesc: "ናይ ፍርያት ምዝርዛር ደረት ተወዲኡ (0 ተሪፉ)። ተወሳኺ ንምውሳኽ ሕደሱ ወይ ኣዕብዩ!",
    quotaSlotsDesc: "{count} ተወሳኺ ናይ ፍርያት ምዝርዛር ቦታታት ኣለኩም።",
    quotaUnlimitedDesc: "{count} ፍርያታት ኣብ ውሽጢ ድኳን ይርከቡ • ደረት ዘይብሉ ናይ ክምችት ቦታ።",
    escrowCommissionTitle: "ኮሚሽን ኤስክሮው",
    reducedByPercent: "ብ {rate}% ዝተቐነሰ",
    standardCommission: "ስሩዕ 3.5%",
    storeTrustBadgeTitle: "ባጅ እምነት ድኳን",
    verifiedSellerBadge: "ዝተረጋገጸ ሸያጢ",
    standardBadge: "ስሩዕ",
    payoutProcessingTitle: "መስርሕ ክፍሊት",
    instantPayout: "ብቕጽበት (በታ መዓልቲ)",
    priorityPayout: "ቀዳምነት (ብ24 ሰዓት)",
    standardPayout: "ስሩዕ (ብ48 ሰዓት)",
    availablePlansTitle: "ንሸየጥቲ ዝቐረቡ መደባት",
    availablePlansDesc: "ምስ ዓቐን መሸጣኹም ዝሰማማዕ መደብ ምረጹ። ኣብ ዝኾነ እዋን ክትሕድሱ ወይ ከተዕብዩ ትኽእሉ ኢኹም።",
    save20Percent: "20% ቁጠቡ",
    currentActivePlanBadge: "ህሉው ንጡፍ መደብ",
    mostPopularBadge: "ብዝበለጸ ተመራጺ",
    includedBenefitsLabel: "ዝተኻተቱ ረብሓታት፦",
    btnRenewPlan: "ሕደሱ {plan}",
    btnUpgradeToPlan: "ናብ {plan} ኣዕብዩ",
    btnSwitchToPlan: "ናብ {plan} ቀይሩ",
    supportedPaymentMethodsTitle: "ዝድገፉ ናይ ኢትዮጵያ ናይ ክፍሊት መንገድታት",
    supportedPaymentMethodsDesc: "ኩሎም ናይ ምዝገባ ክፍሊታት ውሑሳት ኮይኖም፣ ምስ ተረጋገጸ ብቕጽበት ይነጥፉ።",
    modalSubscribeTitle: "ን {plan} ተመዝገቡ",
    modalBillingPeriod: "ናይ ክፍሊት እዋን",
    modalAmountDue: "ዝኽፈል መጠን",
    modalSelectPaymentMethod: "ናይ ክፍሊት መገዲ ምረጹ",
    modalPayViaChapa: "{amount} ETB ብቻፓ ክፈሉ",
    modalPayAndSubscribe: "{amount} ETB ከፊልኩም ተመዝገቡ",
    modalActivateFree: "ነጻ መደብ ኣንቅሑ",
    modalProcessingPayment: "ክፍሊት ኣብ ምፍጻም ይርከብ...",
    modalSuccessTitle: "ምዝገባኹም ብዓወት ነጢፉ!",
    modalSuccessDesc: "ሕዚ ን {plan} ተመዝጊብኩም ኣለኹም። ረብሓታትኩም ድሉዋት እዮም።",
    modalBackToDashboard: "ናብ ዳሽቦርድ ተመለሱ",

    // Extended Settings
    sectionStoreIdentity: "መለልያን ኣድራሻን ድኳን",
    sectionEscrowPayout: "ናይ ኤስክሮው ክፍሊት መቐበሊ",
    sectionLogisticsHours: "ናይ ድኳን ስራሕን ናይ ስምሪት ሰዓታትን",
    sectionNotifications: "መተሓሳሰቢታትን ምልክታታትን",
    labelStoreHandle: "ናይ ድኳን መላገጺ (URL)",
    labelSupportEmail: "ናይ ዓደግቲ ሓገዝ ኢመይል",
    labelPhone: "ቑጽሪ ተሌፎን",
    labelAutoSettle: "ኣውቶማቲክ ናይ ኤስክሮው ክፍሊት",
    labelStoreStatus: "ናይ ድኳን ናይ ስራሕ ኩነታት",
    labelOpenTime: "ናይ ምኽፋት ሰዓት",
    labelCloseTime: "ናይ ምዕጻው ሰዓት",
    labelWorkingDays: "ናይ ስራሕ መዓልታት",
    labelSmsAlerts: "ናይ ኤስኤምኤስ (SMS) መተሓሳሰቢታት",
    labelLowStockThreshold: "ናይ ውሑድ ክምችት ምልክታ መጠን",
    statusStoreOpen: "ክፉት እዩ (ትእዛዝ ይቕበል)",
    statusStoreClosed: "ዕጹው እዩ (ንግዚኡ ደው ኢሉ)",

    // Extended Wholesale & Checkout
    searchWholesalePlaceholder: "ናይ ጅምላ ካርቶናት፣ ኤሌክትሮኒክስ፣ ቡን፣ ክዳውንቲ ድለዩ...",
    btnBrowseSuppliers: "ዝርዝር ድኳናት ኣቕረብቲ ርኣዩ",
    wholesaleProcurementCartTitle: "ናይ ጅምላ ዕዳጋ ቅርጫት",
    btnProceedWholesaleCheckout: "ናብ ናይ ጅምላ ዕዳጋ መፈጸምታ ሕለፉ",
    wholesaleCheckoutTitle: "ናይ ንግዲ ጽዕነት B2B ዕዳጋ",
    stepDepotSelection: "1. ናይ ጽዕነት መራገፊ መኽዘን ምረጹ",
    stepPaymentMethod: "2. ናይ ንግዲ ኤስክሮው ናይ ክፍሊት መገዲ",
    stepOrderReview: "3. ሓፈሻዊ ናይ ዕዳጋ ጽሟቕ",
    labelConsolidatedTotal: "ሓፈሻዊ ዋጋ ጽዕነት፦",
    btnConfirmWholesaleEscrow: "ክፍሊት ብኤስክሮው ቆሊፍኩም ጽዕነት ኣስምሩ",
    wholesaleEscrowProtectedBadge: "100% ብኤስክሮው ዝተሓለወ",

    // Extended Reviews
    cardMerchantRating: "ደረጃ ሸያጢ",
    cardBasedOnReviews: "ኣብ {count} ዝተረጋገጹ ገምጋማት ዝተመስረተ",
    badgeVerifiedFeedback: "ዝተረጋገጸ ርእይቶ ዓደግቲ",
    trustProductAuthenticity: "ትኽክለኛነት ፍርያት",
    trustAuthenticVerified: "100% ኦሪጅናል ምዃኑ ዝተረጋገጸ",
    trustEscrowPolicy: "ምልቃቕ ክፍሊት ኤስክሮው",
    trustPhysicalInspection: "ብኣካል ተረኪብካ ዝረጋገጽ",
    trustDispatchHub: "ናይ ስምሪትን ማእከላይ መኽዘንን",
    filterAllReviews: "ኩሎም ገምጋማት ({count})",
    emptyNoMatchingReviews: "በዚ ደረጃ ዝተዋህበ ገምጋም የለን",

    // Extended Add Product
    stepInfo: "ሓበሬታ",
    stepPricingStock: "ዋጋ",
    stepPhotos: "ፎቶታት",
    labelProductTitle: "ስም ፍርያት / ሞዴል",
    labelBrand: "ብራንድ / ኣፍራዪ",
    labelSku: "መለለዪ ኮድ (SKU)",
    btnAutoGenerate: "ብባዕሉ ኣመንጩ",
    labelDescription: "መብርሂ ፍርያት",
    labelSellingPrice: "ናይ መሸጣ ዋጋ (ETB)",
    labelListPrice: "ናይ ቀደም / ስሩዕ ዋጋ",
    labelStockQty: "ዘሎ ናይ ክምችት መጠን",
    labelLowStockAlert: "ናይ ውሑድ ክምችት ምልክታ መጠን",
    labelPhotosMedia: "ናይ ፍርያት ፎቶታትን ሚድያን",
    btnUploadPhoto: "ናይ ፍርያት ፎቶ ስቐሉ",
    readyForInstantPublish: "እቲ ፍርያት ንምዝርጋሕ ድሉው ኮይኑ ኣሎ።",
  },
};

export function useSellerTranslation() {
  const { language } = useTranslation();
  const dict = SELLER_TRANSLATIONS[language] || SELLER_TRANSLATIONS.en;

  const tr = (key: keyof SellerTranslationDictionary, params?: Record<string, string | number>): string => {
    let text = dict[key] || SELLER_TRANSLATIONS.en[key] || (key as string);
    if (params) {
      Object.entries(params).forEach(([k, v]) => {
        text = text.replace(new RegExp(`\\{${k}\\}`, "g"), String(v));
      });
    }
    return text;
  };

  return { language, tr, dict };
}
