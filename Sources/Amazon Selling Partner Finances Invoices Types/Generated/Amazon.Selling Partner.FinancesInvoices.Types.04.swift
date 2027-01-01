import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceItem: Hashable, Sendable, JSON.Coded {
        @Named("lineItemId")
        public var lineItemId: String
        @Named("totalAmount")
        public var totalAmount: Amazon.`Selling Partner`.FinancesInvoices.Currency
        @Named("lineItemContext")
        public var lineItemContext: Amazon.`Selling Partner`.FinancesInvoices.LineItemContext
        @Named("unitCost")
        public var unitCost: Amazon.`Selling Partner`.FinancesInvoices.Currency?
        public var quantity: Int32?
        @Named("taxRateCodes")
        public var taxRateCodes: [String]?
        @Named("totalAmountBreakdown")
        public var totalAmountBreakdown: [Amazon.`Selling Partner`.FinancesInvoices.Breakdown]?
        @Named("relatedItemIdentifiers")
        public var relatedItemIdentifiers: [Amazon.`Selling Partner`.FinancesInvoices.RelatedIdentifier]?

        public init(
            lineItemId: String,
            totalAmount: Amazon.`Selling Partner`.FinancesInvoices.Currency,
            lineItemContext: Amazon.`Selling Partner`.FinancesInvoices.LineItemContext,
            unitCost: Amazon.`Selling Partner`.FinancesInvoices.Currency? = nil,
            quantity: Int32? = nil,
            taxRateCodes: [String]? = nil,
            totalAmountBreakdown: [Amazon.`Selling Partner`.FinancesInvoices.Breakdown]? = nil,
            relatedItemIdentifiers: [Amazon.`Selling Partner`.FinancesInvoices.RelatedIdentifier]? = nil
        ) {
            self.lineItemId = lineItemId
            self.totalAmount = totalAmount
            self.lineItemContext = lineItemContext
            self.unitCost = unitCost
            self.quantity = quantity
            self.taxRateCodes = taxRateCodes
            self.totalAmountBreakdown = totalAmountBreakdown
            self.relatedItemIdentifiers = relatedItemIdentifiers
        }
    }
}
