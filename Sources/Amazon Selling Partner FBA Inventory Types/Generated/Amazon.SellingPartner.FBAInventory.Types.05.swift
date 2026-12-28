public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FBAInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteInventoryItemResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.SellingPartner.FBAInventory.Error]?

        public init(errors: [Amazon.SellingPartner.FBAInventory.Error]? = nil) {
            self.errors = errors
        }
    }
}
