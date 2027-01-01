public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeInterval: Hashable, Sendable, JSON.Coded {
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}
