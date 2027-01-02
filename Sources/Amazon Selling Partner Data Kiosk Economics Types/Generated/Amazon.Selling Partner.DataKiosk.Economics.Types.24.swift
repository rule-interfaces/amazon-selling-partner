import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EconomicsAggregation: Hashable, Sendable, JSON.Coded {
        public var date: Amazon.`Selling Partner`.DataKiosk.Economics.DateGranularity?
        @Named("productId")
        public var productId: Amazon.`Selling Partner`.DataKiosk.Economics.ProductIdentifierGranularity?

        public init(date: Amazon.`Selling Partner`.DataKiosk.Economics.DateGranularity? = nil, productId: Amazon.`Selling Partner`.DataKiosk.Economics.ProductIdentifierGranularity? = nil) {
            self.date = date
            self.productId = productId
        }
    }
}
