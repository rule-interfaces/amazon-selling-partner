public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RangeSlot: Hashable, Sendable, JSON.Coded {
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endDateTime")
        public var endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var capacity: Int32?

        public init(startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, endDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, capacity: Int32? = nil) {
            self.startDateTime = startDateTime
            self.endDateTime = endDateTime
            self.capacity = capacity
        }
    }
}
