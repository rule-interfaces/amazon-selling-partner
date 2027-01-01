import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReturnAuthorization: Hashable, Sendable, JSON.Coded {
        @Named("returnAuthorizationId")
        public var returnAuthorizationId: String
        @Named("fulfillmentCenterId")
        public var fulfillmentCenterId: String
        @Named("returnToAddress")
        public var returnToAddress: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Address
        @Named("amazonRmaId")
        public var amazonRmaId: String
        @Named("rmaPageURL")
        public var rmaPageUrl: String

        public init(returnAuthorizationId: String, fulfillmentCenterId: String, returnToAddress: Amazon.`Selling Partner`.FulfillmentOutboundV2020.Address, amazonRmaId: String, rmaPageUrl: String) {
            self.returnAuthorizationId = returnAuthorizationId
            self.fulfillmentCenterId = fulfillmentCenterId
            self.returnToAddress = returnToAddress
            self.amazonRmaId = amazonRmaId
            self.rmaPageUrl = rmaPageUrl
        }
    }
}
