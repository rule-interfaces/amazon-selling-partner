public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorTrafficTrafficAggregate: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("glanceViews")
        public var glanceViews: Int64

        public init(startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, glanceViews: Int64) {
            self.startDate = startDate
            self.endDate = endDate
            self.glanceViews = glanceViews
        }
    }
}
