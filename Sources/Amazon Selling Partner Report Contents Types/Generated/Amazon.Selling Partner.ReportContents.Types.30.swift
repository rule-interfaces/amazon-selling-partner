public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerSalesAndTrafficSalesAndTrafficByDate: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>
        @Named("salesByDate")
        public var salesByDate: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficSalesByDate
        @Named("trafficByDate")
        public var trafficByDate: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficTrafficByDate

        public init(
            date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
            salesByDate: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficSalesByDate,
            trafficByDate: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficTrafficByDate
        ) {
            self.date = date
            self.salesByDate = salesByDate
            self.trafficByDate = trafficByDate
        }
    }
}
