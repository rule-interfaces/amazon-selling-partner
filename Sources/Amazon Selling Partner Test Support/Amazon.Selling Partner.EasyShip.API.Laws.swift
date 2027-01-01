public import Amazon_Selling_Partner_Easy_Ship

extension Amazon.`Selling Partner`.EasyShip.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.EasyShip.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.EasyShip.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.EasyShip.API.router)
    }
}
