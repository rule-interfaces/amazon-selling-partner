public import Amazon_Selling_Partner_Vendor_Direct_Fulfillment_Inventory

extension Amazon.SellingPartner.VendorDirectFulfillmentInventory.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.VendorDirectFulfillmentInventory.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.VendorDirectFulfillmentInventory.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.VendorDirectFulfillmentInventory.API.router)
    }
}
