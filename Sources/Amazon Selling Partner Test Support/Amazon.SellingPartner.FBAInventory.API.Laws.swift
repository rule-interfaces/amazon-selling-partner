public import Amazon_Selling_Partner_FBA_Inventory

extension Amazon.SellingPartner.FBAInventory.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.FBAInventory.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.FBAInventory.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.FBAInventory.API.router)
    }
}
