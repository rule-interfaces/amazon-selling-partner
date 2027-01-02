public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerCouponAsinDetails: Hashable, Sendable, JSON.Coded {
        public var asin: String

        public init(asin: String) {
            self.asin = asin
        }
    }
}
