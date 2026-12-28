public import Amazon_Selling_Partner_Notifications

extension Amazon.SellingPartner.Notifications.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Notifications.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Notifications.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Notifications.API.router)
    }
}
