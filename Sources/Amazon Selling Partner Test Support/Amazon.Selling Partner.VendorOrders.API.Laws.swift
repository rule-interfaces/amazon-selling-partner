public import Amazon_Selling_Partner_Vendor_Orders

extension Amazon.`Selling Partner`.VendorOrders.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.VendorOrders.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.VendorOrders.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.VendorOrders.API.router)
    }
}
