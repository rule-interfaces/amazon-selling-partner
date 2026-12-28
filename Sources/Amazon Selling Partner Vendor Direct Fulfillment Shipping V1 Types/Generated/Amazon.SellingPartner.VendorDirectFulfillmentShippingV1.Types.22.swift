import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerInvoiceList: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.Pagination?
        @Named("customerInvoices")
        public var customerInvoices: [Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.CustomerInvoice]?

        public init(
            pagination: Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.Pagination? = nil,
            customerInvoices: [Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.CustomerInvoice]? = nil
        ) {
            self.pagination = pagination
            self.customerInvoices = customerInvoices
        }
    }
}
