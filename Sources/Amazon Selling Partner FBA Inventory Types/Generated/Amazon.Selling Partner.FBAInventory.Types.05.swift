public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FBAInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteInventoryItemResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.`Selling Partner`.FBAInventory.Error]?

        public init(errors: [Amazon.`Selling Partner`.FBAInventory.Error]? = nil) {
            self.errors = errors
        }
    }
}
