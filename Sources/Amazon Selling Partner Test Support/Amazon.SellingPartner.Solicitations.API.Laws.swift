public import Amazon_Selling_Partner_Solicitations

extension Amazon.SellingPartner.Solicitations.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Solicitations.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Solicitations.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Solicitations.API.router)
    }
}
