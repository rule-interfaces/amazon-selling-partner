import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPlacementInput: Hashable, Sendable, JSON.Coded {
        public var items: [Amazon.`Selling Partner`.FulfillmentInbound.ItemInput]
        @Named("warehouseId")
        public var warehouseId: String

        public init(items: [Amazon.`Selling Partner`.FulfillmentInbound.ItemInput], warehouseId: String) {
            self.items = items
            self.warehouseId = warehouseId
        }
    }
}
