public import Amazon_Selling_Partner_Action_Items

extension Amazon.`Selling Partner`.ActionItems.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.ActionItems.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.ActionItems.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.ActionItems.API.router)
    }
}
