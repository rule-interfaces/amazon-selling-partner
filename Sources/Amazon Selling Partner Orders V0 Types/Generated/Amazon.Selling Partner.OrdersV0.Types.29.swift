public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InterimStatusDetail: Hashable, Sendable, JSON.Coded {
        @Named("statusCode")
        public var statusCode: String
        @Named("statusDateTime")
        public var statusDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(statusCode: String, statusDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.statusCode = statusCode
            self.statusDateTime = statusDateTime
        }
    }
}
