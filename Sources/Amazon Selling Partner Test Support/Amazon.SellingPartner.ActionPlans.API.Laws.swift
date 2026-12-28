public import Amazon_Selling_Partner_Action_Plans

extension Amazon.SellingPartner.ActionPlans.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.ActionPlans.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.ActionPlans.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.ActionPlans.API.router)
    }
}
