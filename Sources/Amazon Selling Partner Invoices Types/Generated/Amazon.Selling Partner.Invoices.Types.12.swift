import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoicesAttributes: Hashable, Sendable, JSON.Coded {
        @Named("invoiceStatusOptions")
        public var invoiceStatusOptions: [Amazon.`Selling Partner`.Invoices.AttributeOption]?
        @Named("invoiceTypeOptions")
        public var invoiceTypeOptions: [Amazon.`Selling Partner`.Invoices.AttributeOption]?
        @Named("transactionIdentifierNameOptions")
        public var transactionIdentifierNameOptions: [Amazon.`Selling Partner`.Invoices.AttributeOption]?
        @Named("transactionTypeOptions")
        public var transactionTypeOptions: [Amazon.`Selling Partner`.Invoices.AttributeOption]?

        public init(
            invoiceStatusOptions: [Amazon.`Selling Partner`.Invoices.AttributeOption]? = nil,
            invoiceTypeOptions: [Amazon.`Selling Partner`.Invoices.AttributeOption]? = nil,
            transactionIdentifierNameOptions: [Amazon.`Selling Partner`.Invoices.AttributeOption]? = nil,
            transactionTypeOptions: [Amazon.`Selling Partner`.Invoices.AttributeOption]? = nil
        ) {
            self.invoiceStatusOptions = invoiceStatusOptions
            self.invoiceTypeOptions = invoiceTypeOptions
            self.transactionIdentifierNameOptions = transactionIdentifierNameOptions
            self.transactionTypeOptions = transactionTypeOptions
        }
    }
}
