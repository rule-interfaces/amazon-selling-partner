import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FinancesInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchingContext: Hashable, Sendable, JSON.Coded {
        @Named("matchedQuantity")
        public var matchedQuantity: Int32
        @Named("matchedAmount")
        public var matchedAmount: Amazon.SellingPartner.FinancesInvoices.Currency
        @Named("quantityVariance")
        public var quantityVariance: Int32?
        @Named("priceVariance")
        public var priceVariance: Amazon.SellingPartner.FinancesInvoices.Currency?
        @Named("paidQuantity")
        public var paidQuantity: Int32?
        @Named("paidAmount")
        public var paidAmount: Amazon.SellingPartner.FinancesInvoices.Currency?
        @Named("varianceReasons")
        public var varianceReasons: [Amazon.SellingPartner.FinancesInvoices.VarianceReason]?

        public init(
            matchedQuantity: Int32,
            matchedAmount: Amazon.SellingPartner.FinancesInvoices.Currency,
            quantityVariance: Int32? = nil,
            priceVariance: Amazon.SellingPartner.FinancesInvoices.Currency? = nil,
            paidQuantity: Int32? = nil,
            paidAmount: Amazon.SellingPartner.FinancesInvoices.Currency? = nil,
            varianceReasons: [Amazon.SellingPartner.FinancesInvoices.VarianceReason]? = nil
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
