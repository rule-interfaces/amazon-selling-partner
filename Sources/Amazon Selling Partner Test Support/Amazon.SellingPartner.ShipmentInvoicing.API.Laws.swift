public import Amazon_Selling_Partner_Shipment_Invoicing

extension Amazon.SellingPartner.ShipmentInvoicing.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.ShipmentInvoicing.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.ShipmentInvoicing.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.ShipmentInvoicing.API.router)
    }
}
