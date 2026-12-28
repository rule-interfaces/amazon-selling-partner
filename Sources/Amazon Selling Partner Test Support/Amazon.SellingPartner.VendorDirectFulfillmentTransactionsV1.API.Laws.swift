public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Transactions_V1

extension Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.VendorDirectFulfillmentTransactionsV1.API.router)
    }
}
