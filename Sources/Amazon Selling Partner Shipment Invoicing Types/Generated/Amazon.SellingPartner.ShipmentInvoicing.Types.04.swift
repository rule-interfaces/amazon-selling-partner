import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentInvoiceStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("Shipments")
        public var shipments: Amazon.SellingPartner.ShipmentInvoicing.ShipmentInvoiceStatusInfo?

        public init(shipments: Amazon.SellingPartner.ShipmentInvoicing.ShipmentInvoiceStatusInfo? = nil) {
            self.shipments = shipments
        }
    }
}
