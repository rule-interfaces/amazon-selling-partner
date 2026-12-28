import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPlacementInput: Hashable, Sendable, JSON.Coded {
        public var items: [Amazon.SellingPartner.FulfillmentInbound.ItemInput]
        @Named("warehouseId")
        public var warehouseId: String

        public init(items: [Amazon.SellingPartner.FulfillmentInbound.ItemInput], warehouseId: String) {
            self.items = items
            self.warehouseId = warehouseId
        }
    }
}
