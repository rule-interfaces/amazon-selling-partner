public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.API.router)
    }
}
