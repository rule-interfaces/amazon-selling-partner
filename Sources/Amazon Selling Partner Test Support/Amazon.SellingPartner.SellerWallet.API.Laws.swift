public import Amazon_Selling_Partner_Seller_Wallet

extension Amazon.SellingPartner.SellerWallet.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.SellerWallet.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.SellerWallet.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.SellerWallet.API.router)
    }
}
