public import Amazon_Selling_Partner_FBA_Inventory

extension Amazon.`Selling Partner`.FBAInventory.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.FBAInventory.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.FBAInventory.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.FBAInventory.API.router)
    }
}
