public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Event: Hashable, Sendable, JSON.Coded {
        @Named("eventCode")
        public var eventCode: String
        @Named("eventTime")
        public var eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var location: Amazon.`Selling Partner`.Shipping.Location?

        public init(eventCode: String, eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, location: Amazon.`Selling Partner`.Shipping.Location? = nil) {
            self.eventCode = eventCode
            self.eventTime = eventTime
            self.location = location
        }
    }
}
