import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.DataKiosk.Economics {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EconomicsPreviewAggregation: Hashable, Sendable, JSON.Coded {
        public var date: Amazon.`Selling Partner`.DataKiosk.Economics.EconomicsPreviewDateGranularity?
        @Named("productId")
        public var productId: Amazon.`Selling Partner`.DataKiosk.Economics.EconomicsPreviewProductIdentifierGranularity?

        public init(
            date: Amazon.`Selling Partner`.DataKiosk.Economics.EconomicsPreviewDateGranularity? = nil,
            productId: Amazon.`Selling Partner`.DataKiosk.Economics.EconomicsPreviewProductIdentifierGranularity? = nil
        ) {
            self.date = date
            self.productId = productId
        }
    }
}
