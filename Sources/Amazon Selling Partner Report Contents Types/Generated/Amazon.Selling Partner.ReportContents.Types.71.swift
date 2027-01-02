import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellingPartnerSearchCatalogPerformanceCurrencyAmount: Hashable, Sendable, JSON.Coded {
        public var amount: JSON.Decimal
        @Named("currencyCode")
        public var currencyCode: String

        public init(amount: JSON.Decimal, currencyCode: String) {
            self.amount = amount
            self.currencyCode = currencyCode
        }
    }
}
