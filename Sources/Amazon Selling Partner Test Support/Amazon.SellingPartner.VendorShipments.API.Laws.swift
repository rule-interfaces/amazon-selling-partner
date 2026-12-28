public import Amazon_Selling_Partner_Vendor_Shipments

extension Amazon.SellingPartner.VendorShipments.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.VendorShipments.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.VendorShipments.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.VendorShipments.API.router)
    }
}
