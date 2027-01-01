public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schedule: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("eventId")
        public var eventId: String?

        public init(startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, eventId: String? = nil) {
            self.startDate = startDate
            self.endDate = endDate
            self.eventId = eventId
        }
    }
}
