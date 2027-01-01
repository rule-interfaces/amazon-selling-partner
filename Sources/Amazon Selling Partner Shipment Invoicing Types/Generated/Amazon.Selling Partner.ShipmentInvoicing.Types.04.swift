import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentInvoiceStatusResponse: Hashable, Sendable, JSON.Coded {
        @Named("Shipments")
        public var shipments: Amazon.`Selling Partner`.ShipmentInvoicing.ShipmentInvoiceStatusInfo?

        public init(shipments: Amazon.`Selling Partner`.ShipmentInvoicing.ShipmentInvoiceStatusInfo? = nil) {
            self.shipments = shipments
        }
    }
}
