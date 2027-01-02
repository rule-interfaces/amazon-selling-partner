import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerSalesAndTrafficSalesAndTrafficByAsin: Hashable, Sendable, JSON.Coded {
        @Named("parentAsin")
        public var parentAsin: String
        @Named("salesByAsin")
        public var salesByAsin: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficSalesByAsin
        @Named("trafficByAsin")
        public var trafficByAsin: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficTrafficByAsin
        @Named("childAsin")
        public var childAsin: String?
        public var sku: String?

        public init(
            parentAsin: String,
            salesByAsin: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficSalesByAsin,
            trafficByAsin: Amazon.`Selling Partner`.ReportContents.SellerSalesAndTrafficTrafficByAsin,
            childAsin: String? = nil,
            sku: String? = nil
        ) {
            self.parentAsin = parentAsin
            self.salesByAsin = salesByAsin
            self.trafficByAsin = trafficByAsin
            self.childAsin = childAsin
            self.sku = sku
        }
    }
}
