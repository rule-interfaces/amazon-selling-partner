public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Inventory

extension Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.API.router)
    }
}
