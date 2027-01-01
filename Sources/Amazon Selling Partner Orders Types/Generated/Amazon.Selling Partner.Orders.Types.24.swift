import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderTaxInvoicing: Hashable, Sendable, JSON.Coded {
        @Named("buyerInvoicePreference")
        public var buyerInvoicePreference: String?
        @Named("invoiceStatus")
        public var invoiceStatus: String?

        public init(buyerInvoicePreference: String? = nil, invoiceStatus: String? = nil) {
            self.buyerInvoicePreference = buyerInvoicePreference
            self.invoiceStatus = invoiceStatus
        }
    }
}
