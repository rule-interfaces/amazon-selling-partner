import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentOrder: Hashable, Sendable, JSON.Coded {
        @Named("fulfillmentOrderId")
        public var fulfillmentOrderId: String

        public init(fulfillmentOrderId: String) {
            self.fulfillmentOrderId = fulfillmentOrderId
        }
    }
}
