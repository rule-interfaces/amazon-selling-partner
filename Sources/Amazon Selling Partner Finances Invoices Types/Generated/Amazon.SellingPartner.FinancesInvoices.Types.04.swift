import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FinancesInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceItem: Hashable, Sendable, JSON.Coded {
        @Named("lineItemId")
        public var lineItemId: String
        @Named("totalAmount")
        public var totalAmount: Amazon.SellingPartner.FinancesInvoices.Currency
        @Named("lineItemContext")
        public var lineItemContext: Amazon.SellingPartner.FinancesInvoices.LineItemContext
        @Named("unitCost")
        public var unitCost: Amazon.SellingPartner.FinancesInvoices.Currency?
        public var quantity: Int32?
        @Named("taxRateCodes")
        public var taxRateCodes: [String]?
        @Named("totalAmountBreakdown")
        public var totalAmountBreakdown: [Amazon.SellingPartner.FinancesInvoices.Breakdown]?
        @Named("relatedItemIdentifiers")
        public var relatedItemIdentifiers: [Amazon.SellingPartner.FinancesInvoices.RelatedIdentifier]?

        public init(
            lineItemId: String,
            totalAmount: Amazon.SellingPartner.FinancesInvoices.Currency,
            lineItemContext: Amazon.SellingPartner.FinancesInvoices.LineItemContext,
            unitCost: Amazon.SellingPartner.FinancesInvoices.Currency? = nil,
            quantity: Int32? = nil,
            taxRateCodes: [String]? = nil,
            totalAmountBreakdown: [Amazon.SellingPartner.FinancesInvoices.Breakdown]? = nil,
            relatedItemIdentifiers: [Amazon.SellingPartner.FinancesInvoices.RelatedIdentifier]? = nil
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
