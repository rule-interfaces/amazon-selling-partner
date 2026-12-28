public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Orders

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.VendorDirectFulfillmentOrders.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.VendorDirectFulfillmentOrders.API.router)
    }
}
