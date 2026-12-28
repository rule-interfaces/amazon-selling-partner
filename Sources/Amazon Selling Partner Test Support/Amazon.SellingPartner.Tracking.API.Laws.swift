public import Amazon_Selling_Partner_Tracking

extension Amazon.SellingPartner.Tracking.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Tracking.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Tracking.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Tracking.API.router)
    }
}
