public import Amazon_Selling_Partner_Vehicles

extension Amazon.`Selling Partner`.Vehicles.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.Vehicles.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.Vehicles.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.Vehicles.API.router)
    }
}
