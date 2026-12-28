import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicesAttributes: Hashable, Sendable, JSON.Coded {
        @Named("invoiceStatusOptions")
        public var invoiceStatusOptions: [Amazon.SellingPartner.Invoices.AttributeOption]?
        @Named("invoiceTypeOptions")
        public var invoiceTypeOptions: [Amazon.SellingPartner.Invoices.AttributeOption]?
        @Named("transactionIdentifierNameOptions")
        public var transactionIdentifierNameOptions: [Amazon.SellingPartner.Invoices.AttributeOption]?
        @Named("transactionTypeOptions")
        public var transactionTypeOptions: [Amazon.SellingPartner.Invoices.AttributeOption]?

        public init(
            invoiceStatusOptions: [Amazon.SellingPartner.Invoices.AttributeOption]? = nil,
            invoiceTypeOptions: [Amazon.SellingPartner.Invoices.AttributeOption]? = nil,
            transactionIdentifierNameOptions: [Amazon.SellingPartner.Invoices.AttributeOption]? = nil,
            transactionTypeOptions: [Amazon.SellingPartner.Invoices.AttributeOption]? = nil
        ) {
            self.invoiceStatusOptions = invoiceStatusOptions
            self.invoiceTypeOptions = invoiceTypeOptions
            self.transactionIdentifierNameOptions = transactionIdentifierNameOptions
            self.transactionTypeOptions = transactionTypeOptions
        }
    }
}
