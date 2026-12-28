public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFulfillmentReturnResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.FulfillmentOutboundV2020.CreateFulfillmentReturnResult?
        public var errors: [Amazon.SellingPartner.FulfillmentOutboundV2020.Error]?

        public init(payload: Amazon.SellingPartner.FulfillmentOutboundV2020.CreateFulfillmentReturnResult? = nil, errors: [Amazon.SellingPartner.FulfillmentOutboundV2020.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
