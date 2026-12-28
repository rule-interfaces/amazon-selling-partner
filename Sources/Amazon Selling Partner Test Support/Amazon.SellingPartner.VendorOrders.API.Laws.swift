public import Amazon_Selling_Partner_Vendor_Orders

extension Amazon.SellingPartner.VendorOrders.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.VendorOrders.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.VendorOrders.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.VendorOrders.API.router)
    }
}
