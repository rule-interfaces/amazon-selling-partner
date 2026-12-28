public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Transactions

extension Amazon.SellingPartner.VendorDirectFulfillmentTransactions.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.VendorDirectFulfillmentTransactions.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.VendorDirectFulfillmentTransactions.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.VendorDirectFulfillmentTransactions.API.router)
    }
}
