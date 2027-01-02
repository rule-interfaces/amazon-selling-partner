public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorSalesSalesByAsin: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        public var asin: String
        @Named("shippedCogs")
        public var shippedCogs: Amazon.`Selling Partner`.ReportContents.VendorSalesAmount
        @Named("shippedRevenue")
        public var shippedRevenue: Amazon.`Selling Partner`.ReportContents.VendorSalesAmount
        @Named("shippedUnits")
        public var shippedUnits: Int64
        @Named("customerReturns")
        public var customerReturns: Int64?
        @Named("orderedRevenue")
        public var orderedRevenue: Amazon.`Selling Partner`.ReportContents.VendorSalesAmount?
        @Named("orderedUnits")
        public var orderedUnits: Int64?

        public init(
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            asin: String,
            shippedCogs: Amazon.`Selling Partner`.ReportContents.VendorSalesAmount,
            shippedRevenue: Amazon.`Selling Partner`.ReportContents.VendorSalesAmount,
            shippedUnits: Int64,
            customerReturns: Int64? = nil,
            orderedRevenue: Amazon.`Selling Partner`.ReportContents.VendorSalesAmount? = nil,
            orderedUnits: Int64? = nil
        ) {
            self.startDate = startDate
            self.endDate = endDate
            self.asin = asin
            self.shippedCogs = shippedCogs
            self.shippedRevenue = shippedRevenue
            self.shippedUnits = shippedUnits
            self.customerReturns = customerReturns
            self.orderedRevenue = orderedRevenue
            self.orderedUnits = orderedUnits
        }
    }
}
