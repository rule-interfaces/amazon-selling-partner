public import Amazon_Selling_Partner_Uploads

extension Amazon.SellingPartner.Uploads.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Uploads.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Uploads.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Uploads.API.router)
    }
}
