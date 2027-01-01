public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FBAInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventorySummary: Hashable, Sendable, JSON.Coded {
        public var asin: String?
        @Named("fnSku")
        public var fnSku: String?
        @Named("sellerSku")
        public var sellerSku: String?
        public var condition: String?
        @Named("inventoryDetails")
        public var inventoryDetails: Amazon.`Selling Partner`.FBAInventory.InventoryDetails?
        @Named("lastUpdatedTime")
        public var lastUpdatedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("productName")
        public var productName: String?
        @Named("totalQuantity")
        public var totalQuantity: Int64?
        public var stores: [String]?

        public init(
            asin: String? = nil,
            fnSku: String? = nil,
            sellerSku: String? = nil,
            condition: String? = nil,
            inventoryDetails: Amazon.`Selling Partner`.FBAInventory.InventoryDetails? = nil,
            lastUpdatedTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            productName: String? = nil,
            totalQuantity: Int64? = nil,
            stores: [String]? = nil
        ) {
            self.asin = asin
            self.fnSku = fnSku
            self.sellerSku = sellerSku
            self.condition = condition
            self.inventoryDetails = inventoryDetails
            self.lastUpdatedTime = lastUpdatedTime
            self.productName = productName
            self.totalQuantity = totalQuantity
            self.stores = stores
        }
    }
}
