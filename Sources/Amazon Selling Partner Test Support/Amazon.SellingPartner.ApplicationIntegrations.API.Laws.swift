public import Amazon_Selling_Partner_Application_Integrations

extension Amazon.SellingPartner.ApplicationIntegrations.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.ApplicationIntegrations.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.ApplicationIntegrations.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.ApplicationIntegrations.API.router)
    }
}
