public import Amazon_Selling_Partner_Transfers

extension Amazon.SellingPartner.Transfers.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Transfers.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Transfers.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Transfers.API.router)
    }
}
