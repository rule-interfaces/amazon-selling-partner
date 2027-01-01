import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerInvoiceList: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Pagination?
        @Named("customerInvoices")
        public var customerInvoices: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.CustomerInvoice]?

        public init(
            pagination: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Pagination? = nil,
            customerInvoices: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.CustomerInvoice]? = nil
        ) {
            self.pagination = pagination
            self.customerInvoices = customerInvoices
        }
    }
}
