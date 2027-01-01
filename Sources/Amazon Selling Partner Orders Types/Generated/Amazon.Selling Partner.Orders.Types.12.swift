import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderTax: Hashable, Sendable, JSON.Coded {
        @Named("taxRegistrations")
        public var taxRegistrations: [Amazon.`Selling Partner`.Orders.OrderTaxRegistration]?
        @Named("taxInvoicing")
        public var taxInvoicing: Amazon.`Selling Partner`.Orders.OrderTaxInvoicing?

        public init(taxRegistrations: [Amazon.`Selling Partner`.Orders.OrderTaxRegistration]? = nil, taxInvoicing: Amazon.`Selling Partner`.Orders.OrderTaxInvoicing? = nil) {
            self.taxRegistrations = taxRegistrations
            self.taxInvoicing = taxInvoicing
        }
    }
}
