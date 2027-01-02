public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorNetPureProductMarginNetPureProductMarginDetailsByAsin: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var asin: String
        @Named("netPureProductMargin")
        public var netPureProductMargin: JSON.Decimal

        public init(startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>, asin: String, netPureProductMargin: JSON.Decimal) {
            self.startDate = startDate
            self.endDate = endDate
            self.asin = asin
            self.netPureProductMargin = netPureProductMargin
        }
    }
}
