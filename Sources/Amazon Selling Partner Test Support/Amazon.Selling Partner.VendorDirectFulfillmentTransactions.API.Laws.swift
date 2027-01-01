public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Transactions

extension Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.VendorDirectFulfillmentTransactions.API.router)
    }
}
