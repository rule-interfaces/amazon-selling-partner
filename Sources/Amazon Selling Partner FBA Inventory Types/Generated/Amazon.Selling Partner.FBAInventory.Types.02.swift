import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FBAInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InventoryItem: Hashable, Sendable, JSON.Coded {
        @Named("sellerSku")
        public var sellerSku: String
        @Named("marketplaceId")
        public var marketplaceId: String
        public var quantity: Int64

        public init(sellerSku: String, marketplaceId: String, quantity: Int64) {
            self.sellerSku = sellerSku
            self.marketplaceId = marketplaceId
            self.quantity = quantity
        }
    }
}
