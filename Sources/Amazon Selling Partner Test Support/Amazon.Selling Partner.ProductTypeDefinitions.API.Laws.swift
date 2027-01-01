public import Amazon_Selling_Partner_Product_Type_Definitions

extension Amazon.`Selling Partner`.ProductTypeDefinitions.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.ProductTypeDefinitions.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.ProductTypeDefinitions.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.ProductTypeDefinitions.API.router)
    }
}
