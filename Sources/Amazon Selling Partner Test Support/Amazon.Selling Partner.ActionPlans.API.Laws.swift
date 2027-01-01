public import Amazon_Selling_Partner_Action_Plans

extension Amazon.`Selling Partner`.ActionPlans.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.ActionPlans.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.ActionPlans.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.ActionPlans.API.router)
    }
}
