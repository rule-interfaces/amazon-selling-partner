public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateRange: Hashable, Sendable, JSON.Coded {
        public var earliest: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var latest: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(earliest: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, latest: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.earliest = earliest
            self.latest = latest
        }
    }
}
