public import Amazon_Selling_Partner_Vendor_Shipments

extension Amazon.`Selling Partner`.VendorShipments.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.VendorShipments.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.VendorShipments.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.VendorShipments.API.router)
    }
}
