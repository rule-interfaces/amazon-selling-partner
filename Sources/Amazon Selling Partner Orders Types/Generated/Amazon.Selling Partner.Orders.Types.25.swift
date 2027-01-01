public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateTimeRange: Hashable, Sendable, JSON.Coded {
        @Named("earliestDateTime")
        public var earliestDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("latestDateTime")
        public var latestDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(earliestDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, latestDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.earliestDateTime = earliestDateTime
            self.latestDateTime = latestDateTime
        }
    }
}
