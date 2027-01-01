public import Amazon_Selling_Partner_Seller_Wallet

extension Amazon.`Selling Partner`.SellerWallet.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.SellerWallet.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.SellerWallet.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.SellerWallet.API.router)
    }
}
