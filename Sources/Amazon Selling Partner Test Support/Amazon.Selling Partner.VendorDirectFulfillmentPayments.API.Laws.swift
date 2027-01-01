public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Payments

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.VendorDirectFulfillmentPayments.API.router)
    }
}
