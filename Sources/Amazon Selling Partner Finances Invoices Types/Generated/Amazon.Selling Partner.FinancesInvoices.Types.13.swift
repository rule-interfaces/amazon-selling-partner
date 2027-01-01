import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchingContext: Hashable, Sendable, JSON.Coded {
        @Named("matchedQuantity")
        public var matchedQuantity: Int32
        @Named("matchedAmount")
        public var matchedAmount: Amazon.`Selling Partner`.FinancesInvoices.Currency
        @Named("quantityVariance")
        public var quantityVariance: Int32?
        @Named("priceVariance")
        public var priceVariance: Amazon.`Selling Partner`.FinancesInvoices.Currency?
        @Named("paidQuantity")
        public var paidQuantity: Int32?
        @Named("paidAmount")
        public var paidAmount: Amazon.`Selling Partner`.FinancesInvoices.Currency?
        @Named("varianceReasons")
        public var varianceReasons: [Amazon.`Selling Partner`.FinancesInvoices.VarianceReason]?

        public init(
            matchedQuantity: Int32,
            matchedAmount: Amazon.`Selling Partner`.FinancesInvoices.Currency,
            quantityVariance: Int32? = nil,
            priceVariance: Amazon.`Selling Partner`.FinancesInvoices.Currency? = nil,
            paidQuantity: Int32? = nil,
            paidAmount: Amazon.`Selling Partner`.FinancesInvoices.Currency? = nil,
            varianceReasons: [Amazon.`Selling Partner`.FinancesInvoices.VarianceReason]? = nil
        ) {
            self.matchedQuantity = matchedQuantity
            self.matchedAmount = matchedAmount
            self.quantityVariance = quantityVariance
            self.priceVariance = priceVariance
            self.paidQuantity = paidQuantity
            self.paidAmount = paidAmount
            self.varianceReasons = varianceReasons
        }
    }
}
