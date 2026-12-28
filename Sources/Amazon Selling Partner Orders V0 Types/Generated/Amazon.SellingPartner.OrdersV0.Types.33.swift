import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentInstruction: Hashable, Sendable, JSON.Coded {
        @Named("FulfillmentSupplySourceId")
        public var fulfillmentSupplySourceId: String?

        public init(fulfillmentSupplySourceId: String? = nil) {
            self.fulfillmentSupplySourceId = fulfillmentSupplySourceId
        }
    }
}
