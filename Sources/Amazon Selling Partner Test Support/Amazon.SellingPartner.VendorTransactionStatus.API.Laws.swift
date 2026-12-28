public import Amazon_Selling_Partner_Vendor_Transaction_Status

extension Amazon.SellingPartner.VendorTransactionStatus.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.VendorTransactionStatus.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.VendorTransactionStatus.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.VendorTransactionStatus.API.router)
    }
}
