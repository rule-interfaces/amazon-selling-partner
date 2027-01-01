import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerInvoiceList: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Pagination?
        @Named("customerInvoices")
        public var customerInvoices: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.CustomerInvoice]?

        public init(
            pagination: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Pagination? = nil,
            customerInvoices: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.CustomerInvoice]? = nil
        ) {
            self.pagination = pagination
            self.customerInvoices = customerInvoices
        }
    }
}
