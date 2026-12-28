public import Amazon_Selling_Partner_Easy_Ship

extension Amazon.SellingPartner.EasyShip.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.EasyShip.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.EasyShip.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.EasyShip.API.router)
    }
}
