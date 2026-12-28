public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.VendorDirectFulfillmentShipping.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.VendorDirectFulfillmentShipping.API.router)
    }
}
