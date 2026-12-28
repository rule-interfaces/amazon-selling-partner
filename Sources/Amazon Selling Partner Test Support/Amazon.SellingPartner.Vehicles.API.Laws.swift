public import Amazon_Selling_Partner_Vehicles

extension Amazon.SellingPartner.Vehicles.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.Vehicles.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.Vehicles.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.Vehicles.API.router)
    }
}
