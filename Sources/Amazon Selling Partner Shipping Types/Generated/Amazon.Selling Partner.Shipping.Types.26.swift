public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrackingInformation: Hashable, Sendable, JSON.Coded {
        @Named("trackingId")
        public var trackingId: String
        public var summary: Amazon.`Selling Partner`.Shipping.TrackingSummary
        @Named("promisedDeliveryDate")
        public var promisedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("eventHistory")
        public var eventHistory: [Amazon.`Selling Partner`.Shipping.Event]

        public init(
            trackingId: String,
            summary: Amazon.`Selling Partner`.Shipping.TrackingSummary,
            promisedDeliveryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventHistory: [Amazon.`Selling Partner`.Shipping.Event]
        ) {
            self.trackingId = trackingId
            self.summary = summary
            self.promisedDeliveryDate = promisedDeliveryDate
            self.eventHistory = eventHistory
        }
    }
}
