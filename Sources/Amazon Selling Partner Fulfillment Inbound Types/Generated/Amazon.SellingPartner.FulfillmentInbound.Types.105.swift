public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BoxRequirements: Hashable, Sendable, JSON.Coded {
        public var weight: Amazon.SellingPartner.FulfillmentInbound.WeightRange

        public init(weight: Amazon.SellingPartner.FulfillmentInbound.WeightRange) {
            self.weight = weight
        }
    }
}
