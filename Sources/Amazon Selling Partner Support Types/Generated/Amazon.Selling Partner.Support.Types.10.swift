public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallbackTiming: Hashable, Sendable, JSON.Coded {
        @Named("earliestCallbackTime")
        public var earliestCallbackTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("latestCallbackTime")
        public var latestCallbackTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(earliestCallbackTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, latestCallbackTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.earliestCallbackTime = earliestCallbackTime
            self.latestCallbackTime = latestCallbackTime
        }
    }
}
