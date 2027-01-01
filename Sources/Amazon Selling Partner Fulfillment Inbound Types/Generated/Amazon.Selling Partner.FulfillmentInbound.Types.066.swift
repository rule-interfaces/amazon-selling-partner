public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryWindowOption: Hashable, Sendable, JSON.Coded {
        @Named("availabilityType")
        public var availabilityType: String
        @Named("deliveryWindowOptionId")
        public var deliveryWindowOptionId: String
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("validUntil")
        public var validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var discounts: [Amazon.`Selling Partner`.FulfillmentInbound.Incentive]?

        public init(
            availabilityType: String,
            deliveryWindowOptionId: String,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            validUntil: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            discounts: [Amazon.`Selling Partner`.FulfillmentInbound.Incentive]? = nil
        ) {
            self.availabilityType = availabilityType
            self.deliveryWindowOptionId = deliveryWindowOptionId
            self.endDate = endDate
            self.startDate = startDate
            self.validUntil = validUntil
            self.discounts = discounts
        }
    }
}
