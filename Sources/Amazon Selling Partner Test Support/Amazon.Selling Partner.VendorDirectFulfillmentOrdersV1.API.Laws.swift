public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders_V1

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.API.router)
    }
}
