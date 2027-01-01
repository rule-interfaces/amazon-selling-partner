public import Amazon_Selling_Partner_Vendor_Transaction_Status

extension Amazon.`Selling Partner`.VendorTransactionStatus.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.VendorTransactionStatus.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.VendorTransactionStatus.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.VendorTransactionStatus.API.router)
    }
}
