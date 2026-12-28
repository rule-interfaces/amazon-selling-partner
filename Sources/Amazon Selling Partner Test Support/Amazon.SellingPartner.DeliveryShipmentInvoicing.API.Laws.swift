public import Amazon_Selling_Partner_Delivery_Shipment_Invoicing

extension Amazon.SellingPartner.DeliveryShipmentInvoicing.API {
    public enum Laws {}
}

extension Amazon.SellingPartner.DeliveryShipmentInvoicing.API.Laws {
    public static func reads(_ call: Amazon.SellingPartner.DeliveryShipmentInvoicing.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.SellingPartner.DeliveryShipmentInvoicing.API.router)
    }
}
