public import Amazon_Selling_Partner_Vendor_Invoices

extension Amazon.SellingPartner.VendorInvoices.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.VendorInvoices.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.VendorInvoices.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.VendorInvoices.API.router)
    }
}
