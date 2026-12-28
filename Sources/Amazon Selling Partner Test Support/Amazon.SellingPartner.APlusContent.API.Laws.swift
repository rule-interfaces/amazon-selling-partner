public import Amazon_Selling_Partner_A_Plus_Content

extension Amazon.SellingPartner.APlusContent.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.APlusContent.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.APlusContent.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.APlusContent.API.router)
    }
}
