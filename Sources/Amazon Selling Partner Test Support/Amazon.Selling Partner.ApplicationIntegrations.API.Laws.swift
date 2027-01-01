public import Amazon_Selling_Partner_Application_Integrations

extension Amazon.`Selling Partner`.ApplicationIntegrations.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.ApplicationIntegrations.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.ApplicationIntegrations.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.ApplicationIntegrations.API.router)
    }
}
