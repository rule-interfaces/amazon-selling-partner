import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderTax: Hashable, Sendable, JSON.Coded {
        @Named("taxRegistrations")
        public var taxRegistrations: [Amazon.SellingPartner.Orders.OrderTaxRegistration]?
        @Named("taxInvoicing")
        public var taxInvoicing: Amazon.SellingPartner.Orders.OrderTaxInvoicing?

        public init(taxRegistrations: [Amazon.SellingPartner.Orders.OrderTaxRegistration]? = nil, taxInvoicing: Amazon.SellingPartner.Orders.OrderTaxInvoicing? = nil) {
            self.taxRegistrations = taxRegistrations
            self.taxInvoicing = taxInvoicing
        }
    }
}
