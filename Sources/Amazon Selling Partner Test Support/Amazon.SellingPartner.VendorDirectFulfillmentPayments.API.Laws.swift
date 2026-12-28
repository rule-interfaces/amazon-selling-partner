public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Payments

extension Amazon.SellingPartner.VendorDirectFulfillmentPayments.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.VendorDirectFulfillmentPayments.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.VendorDirectFulfillmentPayments.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.VendorDirectFulfillmentPayments.API.router)
    }
}
