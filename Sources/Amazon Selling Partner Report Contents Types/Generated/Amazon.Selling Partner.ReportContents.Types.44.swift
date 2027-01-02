public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
public import JSON_Decimal
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorRealTimeSalesReportData: Hashable, Sendable, JSON.Coded {
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var asin: String
        @Named("orderedUnits")
        public var orderedUnits: Int64
        @Named("orderedRevenue")
        public var orderedRevenue: JSON.Decimal

        public init(startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, asin: String, orderedUnits: Int64, orderedRevenue: JSON.Decimal) {
            self.startTime = startTime
            self.endTime = endTime
            self.asin = asin
            self.orderedUnits = orderedUnits
            self.orderedRevenue = orderedRevenue
        }
    }
}
