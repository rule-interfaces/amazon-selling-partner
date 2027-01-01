import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFulfillmentReturnResult: Hashable, Sendable, JSON.Coded {
        @Named("returnItems")
        public var returnItems: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.ReturnItem]?
        @Named("invalidReturnItems")
        public var invalidReturnItems: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.InvalidReturnItem]?
        @Named("returnAuthorizations")
        public var returnAuthorizations: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.ReturnAuthorization]?

        public init(
            returnItems: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.ReturnItem]? = nil,
            invalidReturnItems: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.InvalidReturnItem]? = nil,
            returnAuthorizations: [Amazon.`Selling Partner`.FulfillmentOutboundV2020.ReturnAuthorization]? = nil
        ) {
            self.returnItems = returnItems
            self.invalidReturnItems = invalidReturnItems
            self.returnAuthorizations = returnAuthorizations
        }
    }
}
