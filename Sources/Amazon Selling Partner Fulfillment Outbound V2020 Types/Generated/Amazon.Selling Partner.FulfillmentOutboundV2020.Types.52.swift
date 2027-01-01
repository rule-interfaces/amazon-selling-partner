public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryOffer: Hashable, Sendable, JSON.Coded {
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("dateRange")
        public var dateRange: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DateRange?
        public var policy: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryPolicy?

        public init(
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dateRange: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DateRange? = nil,
            policy: Amazon.`Selling Partner`.FulfillmentOutboundV2020.DeliveryPolicy? = nil
        ) {
            self.expiresAt = expiresAt
            self.dateRange = dateRange
            self.policy = policy
        }
    }
}
