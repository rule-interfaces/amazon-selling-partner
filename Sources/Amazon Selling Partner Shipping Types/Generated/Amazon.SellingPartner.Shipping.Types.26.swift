public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingInformation: Hashable, Sendable, JSON.Coded {
        @Named("trackingId")
        public var trackingId: String
        public var summary: Amazon.SellingPartner.Shipping.TrackingSummary
        @Named("promisedDeliveryDate")
        public var promisedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("eventHistory")
        public var eventHistory: [Amazon.SellingPartner.Shipping.Event]

        public init(
            trackingId: String,
            summary: Amazon.SellingPartner.Shipping.TrackingSummary,
            promisedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventHistory: [Amazon.SellingPartner.Shipping.Event]
        ) {
            self.trackingId = trackingId
            self.summary = summary
            self.promisedDeliveryDate = promisedDeliveryDate
            self.eventHistory = eventHistory
        }
    }
}
