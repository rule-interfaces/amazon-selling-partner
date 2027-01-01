public import Amazon_Selling_Partner_Vendor_Invoices

extension Amazon.`Selling Partner`.VendorInvoices.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.VendorInvoices.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.VendorInvoices.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.VendorInvoices.API.router)
    }
}
