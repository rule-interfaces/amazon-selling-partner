import Amazon_Selling_Partner_A_Plus_Content
import Amazon_Selling_Partner_Action_Items
import Amazon_Selling_Partner_Action_Plans
import Amazon_Selling_Partner_Application_Integrations
import Amazon_Selling_Partner_Application_Management
import Amazon_Selling_Partner_Catalog_Items
import Amazon_Selling_Partner_Catalog_Items_V2020
import Amazon_Selling_Partner_Customer_Feedback
import Amazon_Selling_Partner_Data_Kiosk
import Amazon_Selling_Partner_Delivery_Shipment_Invoicing
import Amazon_Selling_Partner_Easy_Ship
import Amazon_Selling_Partner_FBA_Inbound_Eligibility
import Amazon_Selling_Partner_FBA_Inventory
import Amazon_Selling_Partner_Feeds
import Amazon_Selling_Partner_Finance_Remittance
import Amazon_Selling_Partner_Finances
import Amazon_Selling_Partner_Finances_Invoices
import Amazon_Selling_Partner_Finances_V0
import Amazon_Selling_Partner_Fulfillment_Inbound
import Amazon_Selling_Partner_Fulfillment_Inbound_V0
import Amazon_Selling_Partner_Fulfillment_Outbound
import Amazon_Selling_Partner_Fulfillment_Outbound_V2020
import Amazon_Selling_Partner_Invoices
import Amazon_Selling_Partner_Listings_Items
import Amazon_Selling_Partner_Listings_Items_V2020
import Amazon_Selling_Partner_Listings_Restrictions
import Amazon_Selling_Partner_Merchant_Fulfillment
import Amazon_Selling_Partner_Messaging
import Amazon_Selling_Partner_Messaging_V1
import Amazon_Selling_Partner_Notifications
import Amazon_Selling_Partner_Orders
import Amazon_Selling_Partner_Orders_V0
import Amazon_Selling_Partner_Product_Fees
import Amazon_Selling_Partner_Product_Pricing
import Amazon_Selling_Partner_Product_Pricing_V0
import Amazon_Selling_Partner_Product_Type_Definitions
import Amazon_Selling_Partner_Promotions
import Amazon_Selling_Partner_Replenishment
import Amazon_Selling_Partner_Reports
import Amazon_Selling_Partner_Sales
import Amazon_Selling_Partner_Seller_Wallet
import Amazon_Selling_Partner_Sellers
import Amazon_Selling_Partner_Services
import Amazon_Selling_Partner_Shipment_Invoicing
import Amazon_Selling_Partner_Shipping
import Amazon_Selling_Partner_Solicitations
import Amazon_Selling_Partner_Supply_Sources
import Amazon_Selling_Partner_Support
import Amazon_Selling_Partner_Test_Support
import Amazon_Selling_Partner_Tokens
import Amazon_Selling_Partner_Tracking
import Amazon_Selling_Partner_Transfers
import Amazon_Selling_Partner_Uploads
import Amazon_Selling_Partner_Vehicles
import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Inventory
import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders
import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders_V1
import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Payments
import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Sandbox_Data
import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping
import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_V1
import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Transactions
import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Transactions_V1
import Amazon_Selling_Partner_Vendor_Invoices
import Amazon_Selling_Partner_Vendor_Orders
import Amazon_Selling_Partner_Vendor_Shipments
import Amazon_Selling_Partner_Vendor_Transaction_Status
import Amazon_Selling_Partner_Warehousing_and_Distribution
import Testing

@Suite struct `Amazon.Selling Partner.API.Laws Tests` {}

extension `Amazon.Selling Partner.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Amazon.`Selling Partner`.Orders.API.Call = .orders(.get(.init(orderId: "902-1845936-5435065", .init())))
        #expect(try Amazon.`Selling Partner`.Orders.API.Laws.reads(call))
    }

    @Test
    func `two APIs that each have an item are two types`() async throws {
        let api = Amazon.`Selling Partner`.ListingsItems.API(sending: { request in
            guard request.target.reference?.hasPrefix("/listings/2021-08-01/items/A2/SKU-1") == true else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: Array(#"{"sku":"SKU-1"}"#.utf8).map { .init(bitPattern: $0) })
        })
        let item = try await Amazon.`Selling Partner`.ListingsItems.Path(api).item("A2", "SKU-1").get(marketplaceIds: ["ATVPDKIKX0DER"])

        #expect(item.sku == "SKU-1")
    }

    @Test
    func `the router reads back a call of the APlusContent API`() throws {
        let call: Amazon.`Selling Partner`.APlusContent.API.Call = .contentDocuments(.list(.init(marketplaceId: "1")))

        #expect(try Amazon.`Selling Partner`.APlusContent.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the ActionItems API`() throws {
        let call: Amazon.`Selling Partner`.ActionItems.API.Call = .items(.list(.init()))

        #expect(try Amazon.`Selling Partner`.ActionItems.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the ActionPlans API`() throws {
        let call: Amazon.`Selling Partner`.ActionPlans.API.Call = .plans(.list(.init()))

        #expect(try Amazon.`Selling Partner`.ActionPlans.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the ApplicationIntegrations API`() throws {
        let call: Amazon.`Selling Partner`.ApplicationIntegrations.API.Call = .notifications(.recordFeedback(notificationId: "1", .init()))

        #expect(try Amazon.`Selling Partner`.ApplicationIntegrations.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the ApplicationManagement API`() throws {
        let call: Amazon.`Selling Partner`.ApplicationManagement.API.Call = .clientSecret(.rotate())

        #expect(try Amazon.`Selling Partner`.ApplicationManagement.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the CatalogItems API`() throws {
        let call: Amazon.`Selling Partner`.CatalogItems.API.Call = .items(.list(.init(marketplaceIds: ["1"])))

        #expect(try Amazon.`Selling Partner`.CatalogItems.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the CatalogItemsV2020 API`() throws {
        let call: Amazon.`Selling Partner`.CatalogItemsV2020.API.Call = .items(.get(asin: "1", .init(marketplaceIds: ["1"])))

        #expect(try Amazon.`Selling Partner`.CatalogItemsV2020.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the CustomerFeedback API`() throws {
        let call: Amazon.`Selling Partner`.CustomerFeedback.API.Call = .items(.browseNode(.get(asin: "1", .init(marketplaceId: "1"))))

        #expect(try Amazon.`Selling Partner`.CustomerFeedback.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the DataKiosk API`() throws {
        let call: Amazon.`Selling Partner`.DataKiosk.API.Call = .queries(.get(queryId: "1"))

        #expect(try Amazon.`Selling Partner`.DataKiosk.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the DeliveryShipmentInvoicing API`() throws {
        let call: Amazon.`Selling Partner`.DeliveryShipmentInvoicing.API.Call = .invoice(.status(.get(.init(marketplaceId: "1", programType: .easyShip))))

        #expect(try Amazon.`Selling Partner`.DeliveryShipmentInvoicing.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the EasyShip API`() throws {
        let call: Amazon.`Selling Partner`.EasyShip.API.Call = .package(.get(.init(amazonOrderId: "1", marketplaceId: "1")))

        #expect(try Amazon.`Selling Partner`.EasyShip.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the FBAInboundEligibility API`() throws {
        let call: Amazon.`Selling Partner`.FBAInboundEligibility.API.Call = .eligibility(.itemPreview(.get(.init(asin: "1", program: .inbound))))

        #expect(try Amazon.`Selling Partner`.FBAInboundEligibility.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the FBAInventory API`() throws {
        let call: Amazon.`Selling Partner`.FBAInventory.API.Call = .items(.delete(sellerSku: "1", .init(marketplaceId: "1")))

        #expect(try Amazon.`Selling Partner`.FBAInventory.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Feeds API`() throws {
        let call: Amazon.`Selling Partner`.Feeds.API.Call = .feeds(.get(feedId: "1"))

        #expect(try Amazon.`Selling Partner`.Feeds.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the FinanceRemittance API`() throws {
        let call: Amazon.`Selling Partner`.FinanceRemittance.API.Call = .remittances(.list(.init(marketplaceId: "1")))

        #expect(try Amazon.`Selling Partner`.FinanceRemittance.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Finances API`() throws {
        let call: Amazon.`Selling Partner`.Finances.API.Call = .transactions(.list(.init()))

        #expect(try Amazon.`Selling Partner`.Finances.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the FinancesInvoices API`() throws {
        let call: Amazon.`Selling Partner`.FinancesInvoices.API.Call = .invoices(.list(.init(marketplaceId: "1")))

        #expect(try Amazon.`Selling Partner`.FinancesInvoices.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the FinancesV0 API`() throws {
        let call: Amazon.`Selling Partner`.FinancesV0.API.Call = .financialEventGroups(.list(.init()))

        #expect(try Amazon.`Selling Partner`.FinancesV0.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the FulfillmentInbound API`() throws {
        let call: Amazon.`Selling Partner`.FulfillmentInbound.API.Call = .inboundPlans(.get(inboundPlanId: "1"))

        #expect(try Amazon.`Selling Partner`.FulfillmentInbound.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the FulfillmentInboundV0 API`() throws {
        let call: Amazon.`Selling Partner`.FulfillmentInboundV0.API.Call = .shipments(.billOfLading(.get(shipmentId: "1")))

        #expect(try Amazon.`Selling Partner`.FulfillmentInboundV0.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the FulfillmentOutbound API`() throws {
        let call: Amazon.`Selling Partner`.FulfillmentOutbound.API.Call = .orders(.list(.init(), .init()))

        #expect(try Amazon.`Selling Partner`.FulfillmentOutbound.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the FulfillmentOutboundV2020 API`() throws {
        let call: Amazon.`Selling Partner`.FulfillmentOutboundV2020.API.Call = .fulfillmentOrders(.get(sellerFulfillmentOrderId: "1"))

        #expect(try Amazon.`Selling Partner`.FulfillmentOutboundV2020.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Invoices API`() throws {
        let call: Amazon.`Selling Partner`.Invoices.API.Call = .attributes(.get(.init(marketplaceId: "1")))

        #expect(try Amazon.`Selling Partner`.Invoices.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the ListingsItems API`() throws {
        let call: Amazon.`Selling Partner`.ListingsItems.API.Call = .items(.list(sellerId: "1", .init(marketplaceIds: ["1"])))

        #expect(try Amazon.`Selling Partner`.ListingsItems.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the ListingsItemsV2020 API`() throws {
        let call: Amazon.`Selling Partner`.ListingsItemsV2020.API.Call = .items(.delete(sellerId: "1", sku: "1", .init(marketplaceIds: ["1"])))

        #expect(try Amazon.`Selling Partner`.ListingsItemsV2020.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the ListingsRestrictions API`() throws {
        let call: Amazon.`Selling Partner`.ListingsRestrictions.API.Call = .restrictions(.list(.init(asin: "1", sellerId: "1", marketplaceIds: ["1"])))

        #expect(try Amazon.`Selling Partner`.ListingsRestrictions.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the MerchantFulfillment API`() throws {
        let call: Amazon.`Selling Partner`.MerchantFulfillment.API.Call = .shipments(.get(shipmentId: "1"))

        #expect(try Amazon.`Selling Partner`.MerchantFulfillment.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Messaging API`() throws {
        let call: Amazon.`Selling Partner`.Messaging.API.Call = .automationConfigurations(.list(.init(marketplaceIds: ["1"])))

        #expect(try Amazon.`Selling Partner`.Messaging.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the MessagingV1 API`() throws {
        let call: Amazon.`Selling Partner`.MessagingV1.API.Call = .orders(.get(amazonOrderId: "1", .init(marketplaceIds: ["1"])))

        #expect(try Amazon.`Selling Partner`.MessagingV1.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Notifications API`() throws {
        let call: Amazon.`Selling Partner`.Notifications.API.Call = .destinations(.list())

        #expect(try Amazon.`Selling Partner`.Notifications.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the OrdersV0 API`() throws {
        let call: Amazon.`Selling Partner`.OrdersV0.API.Call = .orders(.get(orderId: "1"))

        #expect(try Amazon.`Selling Partner`.OrdersV0.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the ProductFees API`() throws {
        let call: Amazon.`Selling Partner`.ProductFees.API.Call = .listings(.feesEstimate(sellerSku: "1", .init()))

        #expect(try Amazon.`Selling Partner`.ProductFees.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the ProductPricing API`() throws {
        let call: Amazon.`Selling Partner`.ProductPricing.API.Call = .offer(.featuredOfferExpectedPrice(.get(.init())))

        #expect(try Amazon.`Selling Partner`.ProductPricing.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the ProductPricingV0 API`() throws {
        let call: Amazon.`Selling Partner`.ProductPricingV0.API.Call = .price(.get(.init(marketplaceId: "1", itemType: .asin)))

        #expect(try Amazon.`Selling Partner`.ProductPricingV0.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the ProductTypeDefinitions API`() throws {
        let call: Amazon.`Selling Partner`.ProductTypeDefinitions.API.Call = .productTypes(.list(.init(marketplaceIds: ["1"])))

        #expect(try Amazon.`Selling Partner`.ProductTypeDefinitions.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Promotions API`() throws {
        let call: Amazon.`Selling Partner`.Promotions.API.Call = .promotions(.get(promotionId: "1", .init()))

        #expect(try Amazon.`Selling Partner`.Promotions.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Replenishment API`() throws {
        let call: Amazon.`Selling Partner`.Replenishment.API.Call = .offers(.search(.run(.init(pagination: .init(limit: 1, offset: 1), filters: .init(marketplaceId: "1", programTypes: ["1"])))))

        #expect(try Amazon.`Selling Partner`.Replenishment.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Reports API`() throws {
        let call: Amazon.`Selling Partner`.Reports.API.Call = .reports(.get(reportId: "1"))

        #expect(try Amazon.`Selling Partner`.Reports.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Sales API`() throws {
        let call: Amazon.`Selling Partner`.Sales.API.Call = .orderMetrics(.list(.init(marketplaceIds: ["1"], interval: "1", granularity: .hour)))

        #expect(try Amazon.`Selling Partner`.Sales.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the SellerWallet API`() throws {
        let call: Amazon.`Selling Partner`.SellerWallet.API.Call = .accounts(.list(.init(marketplaceId: "1")))

        #expect(try Amazon.`Selling Partner`.SellerWallet.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Sellers API`() throws {
        let call: Amazon.`Selling Partner`.Sellers.API.Call = .marketplaceParticipations(.list())

        #expect(try Amazon.`Selling Partner`.Sellers.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Services API`() throws {
        let call: Amazon.`Selling Partner`.Services.API.Call = .serviceJobs(.get(serviceJobId: "1"))

        #expect(try Amazon.`Selling Partner`.Services.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the ShipmentInvoicing API`() throws {
        let call: Amazon.`Selling Partner`.ShipmentInvoicing.API.Call = .shipments(.get(shipmentId: "1"))

        #expect(try Amazon.`Selling Partner`.ShipmentInvoicing.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Shipping API`() throws {
        let call: Amazon.`Selling Partner`.Shipping.API.Call = .account(.get())

        #expect(try Amazon.`Selling Partner`.Shipping.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Solicitations API`() throws {
        let call: Amazon.`Selling Partner`.Solicitations.API.Call = .orders(.get(amazonOrderId: "1", .init(marketplaceIds: ["1"])))

        #expect(try Amazon.`Selling Partner`.Solicitations.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the SupplySources API`() throws {
        let call: Amazon.`Selling Partner`.SupplySources.API.Call = .supplySources(.get(supplySourceId: "1"))

        #expect(try Amazon.`Selling Partner`.SupplySources.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Support API`() throws {
        let call: Amazon.`Selling Partner`.Support.API.Call = .casesValue(.get(caseId: "1"))

        #expect(try Amazon.`Selling Partner`.Support.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Tokens API`() throws {
        let call: Amazon.`Selling Partner`.Tokens.API.Call = .restrictedDataToken(.create(.init(restrictedResources: [.init(method: .get, path: "1")])))

        #expect(try Amazon.`Selling Partner`.Tokens.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Tracking API`() throws {
        let call: Amazon.`Selling Partner`.Tracking.API.Call = .shipments(.track(.get(.init(), .init())))

        #expect(try Amazon.`Selling Partner`.Tracking.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Transfers API`() throws {
        let call: Amazon.`Selling Partner`.Transfers.API.Call = .payouts(.list(.init()))

        #expect(try Amazon.`Selling Partner`.Transfers.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Uploads API`() throws {
        let call: Amazon.`Selling Partner`.Uploads.API.Call = .uploadDestinations(.create(resource: "1", .init(marketplaceIds: ["1"], contentMd5: "1")))

        #expect(try Amazon.`Selling Partner`.Uploads.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the Vehicles API`() throws {
        let call: Amazon.`Selling Partner`.Vehicles.API.Call = .automotive(.vehicles(.list(.init(marketplaceId: "1", vehicleType: .car))))

        #expect(try Amazon.`Selling Partner`.Vehicles.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the VendorDirectFulfillmentInventory API`() throws {
        let call: Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.API.Call = .warehouses(.submitItems(warehouseId: "1", .init()))

        #expect(try Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the VendorDirectFulfillmentOrders API`() throws {
        let call: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.API.Call = .purchaseOrders(.get(purchaseOrderNumber: "1"))

        #expect(try Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the VendorDirectFulfillmentOrdersV1 API`() throws {
        let call: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.API.Call = .purchaseOrders(.get(purchaseOrderNumber: "1"))

        #expect(try Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the VendorDirectFulfillmentPayments API`() throws {
        let call: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.API.Call = .invoices(.submit(.init()))

        #expect(try Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the VendorDirectFulfillmentSandboxData API`() throws {
        let call: Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.API.Call = .transactions(.get(transactionId: "1"))

        #expect(try Amazon.`Selling Partner`.VendorDirectFulfillmentSandboxData.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the VendorDirectFulfillmentShipping API`() throws {
        let call: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.API.Call = .shippingLabels(.get(purchaseOrderNumber: "1"))

        #expect(try Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the VendorDirectFulfillmentShippingV1 API`() throws {
        let call: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.API.Call = .shippingLabels(.get(purchaseOrderNumber: "1"))

        #expect(try Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the VendorDirectFulfillmentTransactions API`() throws {
        let call: Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.API.Call = .transactions(.get(transactionId: "1"))

        #expect(try Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the VendorDirectFulfillmentTransactionsV1 API`() throws {
        let call: Amazon.`Selling Partner`.VendorDirectFulfillmentTransactionsV1.API.Call = .transactions(.get(transactionId: "1"))

        #expect(try Amazon.`Selling Partner`.VendorDirectFulfillmentTransactionsV1.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the VendorInvoices API`() throws {
        let call: Amazon.`Selling Partner`.VendorInvoices.API.Call = .invoices(.submit(.init()))

        #expect(try Amazon.`Selling Partner`.VendorInvoices.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the VendorOrders API`() throws {
        let call: Amazon.`Selling Partner`.VendorOrders.API.Call = .purchaseOrders(.get(purchaseOrderNumber: "1"))

        #expect(try Amazon.`Selling Partner`.VendorOrders.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the VendorShipments API`() throws {
        let call: Amazon.`Selling Partner`.VendorShipments.API.Call = .shipmentConfirmations(.submit(.init()))

        #expect(try Amazon.`Selling Partner`.VendorShipments.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the VendorTransactionStatus API`() throws {
        let call: Amazon.`Selling Partner`.VendorTransactionStatus.API.Call = .transactions(.get(transactionId: "1"))

        #expect(try Amazon.`Selling Partner`.VendorTransactionStatus.API.Laws.reads(call))
    }

    @Test
    func `the router reads back a call of the WarehousingAndDistribution API`() throws {
        let call: Amazon.`Selling Partner`.WarehousingAndDistribution.API.Call = .inboundOrders(.get(orderId: "1"))

        #expect(try Amazon.`Selling Partner`.WarehousingAndDistribution.API.Laws.reads(call))
    }
}
