public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfferOption: Hashable, Sendable, JSON.Coded {
        @Named("expiryTime")
        public var expiryTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("fulfillmentConfiguration")
        public var fulfillmentConfiguration: Amazon.`Selling Partner`.FulfillmentOutbound.OfferOptionFulfillmentConfiguration?

        public init(expiryTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, fulfillmentConfiguration: Amazon.`Selling Partner`.FulfillmentOutbound.OfferOptionFulfillmentConfiguration? = nil) {
            self.expiryTime = expiryTime
            self.fulfillmentConfiguration = fulfillmentConfiguration
        }
    }
}
