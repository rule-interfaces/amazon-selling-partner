public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.API.router)
    }
}
