import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerInvoiceList: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.SellingPartner.VendorDirectFulfillmentShipping.Pagination?
        @Named("customerInvoices")
        public var customerInvoices: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.CustomerInvoice]?

        public init(
            pagination: Amazon.SellingPartner.VendorDirectFulfillmentShipping.Pagination? = nil,
            customerInvoices: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.CustomerInvoice]? = nil
        ) {
            self.pagination = pagination
            self.customerInvoices = customerInvoices
        }
    }
}
