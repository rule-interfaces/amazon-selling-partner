public import Amazon_Selling_Partner_A_Plus_Content

extension Amazon.`Selling Partner`.APlusContent.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.APlusContent.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.APlusContent.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.APlusContent.API.router)
    }
}
