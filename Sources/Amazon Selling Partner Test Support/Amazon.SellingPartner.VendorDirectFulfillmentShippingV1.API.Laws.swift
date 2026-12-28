public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Shipping_V1

extension Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.API.router)
    }
}
