public import Amazon_Selling_Partner_Action_Items

extension Amazon.SellingPartner.ActionItems.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.ActionItems.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.ActionItems.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.ActionItems.API.router)
    }
}
