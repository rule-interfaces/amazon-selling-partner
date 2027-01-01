import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipment: Hashable, Sendable, JSON.Coded {
        @Named("shipmentId")
        public var shipmentId: String
        @Named("clientReferenceId")
        public var clientReferenceId: String
        @Named("shipFrom")
        public var shipFrom: Amazon.`Selling Partner`.Shipping.ShipmentAddress
        @Named("shipTo")
        public var shipTo: Amazon.`Selling Partner`.Shipping.ShipmentAddress
        public var containers: [Amazon.`Selling Partner`.Shipping.Container]
        @Named("acceptedRate")
        public var acceptedRate: Amazon.`Selling Partner`.Shipping.AcceptedRate?
        public var shipper: Amazon.`Selling Partner`.Shipping.Party?

        @inline(never)
        public init(
            shipmentId: String,
            clientReferenceId: String,
            shipFrom: Amazon.`Selling Partner`.Shipping.ShipmentAddress,
            shipTo: Amazon.`Selling Partner`.Shipping.ShipmentAddress,
            containers: [Amazon.`Selling Partner`.Shipping.Container],
            acceptedRate: Amazon.`Selling Partner`.Shipping.AcceptedRate? = nil,
            shipper: Amazon.`Selling Partner`.Shipping.Party? = nil
        ) {
            self.shipmentId = shipmentId
            self.clientReferenceId = clientReferenceId
            self.shipFrom = shipFrom
            self.shipTo = shipTo
            self.containers = containers
            self.acceptedRate = acceptedRate
            self.shipper = shipper
        }
    }
}
