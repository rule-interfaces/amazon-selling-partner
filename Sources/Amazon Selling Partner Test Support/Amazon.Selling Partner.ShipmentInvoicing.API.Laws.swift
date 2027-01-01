public import Amazon_Selling_Partner_Shipment_Invoicing

extension Amazon.`Selling Partner`.ShipmentInvoicing.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.ShipmentInvoicing.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.ShipmentInvoicing.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.ShipmentInvoicing.API.router)
    }
}
