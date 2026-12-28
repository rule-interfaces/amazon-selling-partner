public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitFulfillmentOrderStatusUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Amazon.SellingPartner.FulfillmentOutboundV2020.Error]?

        public init(errors: [Amazon.SellingPartner.FulfillmentOutboundV2020.Error]? = nil) {
            self.errors = errors
        }
    }
}
