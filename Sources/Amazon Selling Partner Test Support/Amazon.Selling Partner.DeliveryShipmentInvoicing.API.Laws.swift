public import Amazon_Selling_Partner_Delivery_Shipment_Invoicing

extension Amazon.`Selling Partner`.DeliveryShipmentInvoicing.API {
    public enum Laws {}
}

extension Amazon.`Selling Partner`.DeliveryShipmentInvoicing.API.Laws {
    public static func reads(_ call: Amazon.`Selling Partner`.DeliveryShipmentInvoicing.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.`Selling Partner`.DeliveryShipmentInvoicing.API.router)
    }
}
