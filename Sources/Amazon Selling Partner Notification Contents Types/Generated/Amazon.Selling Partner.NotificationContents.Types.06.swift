public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FBAInventoryAvailabilityChange: Hashable, Sendable, JSON.Coded {
        @Named("NotificationVersion")
        public var notificationVersion: String?
        @Named("NotificationType")
        public var notificationType: String?
        @Named("PayloadVersion")
        public var payloadVersion: String?
        @Named("EventTime")
        public var eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("Payload")
        public var payload: Amazon.`Selling Partner`.NotificationContents.FBAInventoryAvailabilityChange.Payload?
        @Rest
        public var additional: [String: JSON]

        public init(
            notificationVersion: String? = nil,
            notificationType: String? = nil,
            payloadVersion: String? = nil,
            eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            payload: Amazon.`Selling Partner`.NotificationContents.FBAInventoryAvailabilityChange.Payload? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.notificationVersion = notificationVersion
            self.notificationType = notificationType
            self.payloadVersion = payloadVersion
            self.eventTime = eventTime
            self.payload = payload
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FBAInventoryAvailabilityChange.Payload.FulfillmentInventoryByMarketplace.FulfillmentInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboundQuantityBreakdown: Hashable, Sendable, JSON.Coded {
        @Named("Working")
        public var working: Int64
        @Named("Shipped")
        public var shipped: Int64
        @Named("Receiving")
        public var receiving: Int64
        @Rest
        public var additional: [String: JSON]

        public init(working: Int64, shipped: Int64, receiving: Int64, additional: [String: JSON] = [:]) {
            self.working = working
            self.shipped = shipped
            self.receiving = receiving
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FBAInventoryAvailabilityChange.Payload.FulfillmentInventoryByMarketplace.FulfillmentInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReservedQuantityBreakdown: Hashable, Sendable, JSON.Coded {
        @Named("WarehouseProcessing")
        public var warehouseProcessing: Int64
        @Named("WarehouseTransfer")
        public var warehouseTransfer: Int64
        @Named("PendingCustomerOrder")
        public var pendingCustomerOrder: Int64
        @Rest
        public var additional: [String: JSON]

        public init(warehouseProcessing: Int64, warehouseTransfer: Int64, pendingCustomerOrder: Int64, additional: [String: JSON] = [:]) {
            self.warehouseProcessing = warehouseProcessing
            self.warehouseTransfer = warehouseTransfer
            self.pendingCustomerOrder = pendingCustomerOrder
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FBAInventoryAvailabilityChange.Payload.FulfillmentInventoryByMarketplace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentInventory: Hashable, Sendable, JSON.Coded {
        @Named("InboundQuantityBreakdown")
        public var inboundQuantityBreakdown:
            Amazon.`Selling Partner`.NotificationContents.FBAInventoryAvailabilityChange.Payload.FulfillmentInventoryByMarketplace.FulfillmentInventory.InboundQuantityBreakdown
        @Named("Fulfillable")
        public var fulfillable: Int64
        @Named("Unfulfillable")
        public var unfulfillable: Int64
        @Named("Researching")
        public var researching: Int64
        @Named("ReservedQuantityBreakdown")
        public var reservedQuantityBreakdown:
            Amazon.`Selling Partner`.NotificationContents.FBAInventoryAvailabilityChange.Payload.FulfillmentInventoryByMarketplace.FulfillmentInventory.ReservedQuantityBreakdown
        @Named("FutureSupplyBuyable")
        public var futureSupplyBuyable: Int64
        @Named("PendingCustomerOrderInTransit")
        public var pendingCustomerOrderInTransit: Int64

        public init(
            inboundQuantityBreakdown:
                Amazon.`Selling Partner`.NotificationContents.FBAInventoryAvailabilityChange.Payload.FulfillmentInventoryByMarketplace.FulfillmentInventory.InboundQuantityBreakdown,
            fulfillable: Int64,
            unfulfillable: Int64,
            researching: Int64,
            reservedQuantityBreakdown:
                Amazon.`Selling Partner`.NotificationContents.FBAInventoryAvailabilityChange.Payload.FulfillmentInventoryByMarketplace.FulfillmentInventory.ReservedQuantityBreakdown,
            futureSupplyBuyable: Int64,
            pendingCustomerOrderInTransit: Int64
        ) {
            self.inboundQuantityBreakdown = inboundQuantityBreakdown
            self.fulfillable = fulfillable
            self.unfulfillable = unfulfillable
            self.researching = researching
            self.reservedQuantityBreakdown = reservedQuantityBreakdown
            self.futureSupplyBuyable = futureSupplyBuyable
            self.pendingCustomerOrderInTransit = pendingCustomerOrderInTransit
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FBAInventoryAvailabilityChange.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentInventoryByMarketplace: Hashable, Sendable, JSON.Coded {
        @Named("MarketplaceId")
        public var marketplaceId: String
        @Named("ItemName")
        public var itemName: String
        @Named("FulfillmentInventory")
        public var fulfillmentInventory: Amazon.`Selling Partner`.NotificationContents.FBAInventoryAvailabilityChange.Payload.FulfillmentInventoryByMarketplace.FulfillmentInventory
        @Named("Stores")
        public var stores: [JSON]?
        @Rest
        public var additional: [String: JSON]

        public init(
            marketplaceId: String,
            itemName: String,
            fulfillmentInventory: Amazon.`Selling Partner`.NotificationContents.FBAInventoryAvailabilityChange.Payload.FulfillmentInventoryByMarketplace.FulfillmentInventory,
            stores: [JSON]? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.marketplaceId = marketplaceId
            self.itemName = itemName
            self.fulfillmentInventory = fulfillmentInventory
            self.stores = stores
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FBAInventoryAvailabilityChange {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        @Named("SellerId")
        public var sellerId: String
        @Named("FNSKU")
        public var fnsku: String
        @Named("ASIN")
        public var asin: String
        @Named("SKU")
        public var sku: String
        @Named("FulfillmentInventoryByMarketplace")
        public var fulfillmentInventoryByMarketplace: [Amazon.`Selling Partner`.NotificationContents.FBAInventoryAvailabilityChange.Payload.FulfillmentInventoryByMarketplace]
        @Rest
        public var additional: [String: JSON]

        public init(
            sellerId: String,
            fnsku: String,
            asin: String,
            sku: String,
            fulfillmentInventoryByMarketplace: [Amazon.`Selling Partner`.NotificationContents.FBAInventoryAvailabilityChange.Payload.FulfillmentInventoryByMarketplace],
            additional: [String: JSON] = [:]
        ) {
            self.sellerId = sellerId
            self.fnsku = fnsku
            self.asin = asin
            self.sku = sku
            self.fulfillmentInventoryByMarketplace = fulfillmentInventoryByMarketplace
            self.additional = additional
        }
    }
}
