import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipment: Hashable, Sendable, JSON.Coded {
        @Named("shipmentId")
        public var shipmentId: String
        @Named("clientReferenceId")
        public var clientReferenceId: String
        @Named("shipFrom")
        public var shipFrom: Amazon.SellingPartner.Shipping.ShipmentAddress
        @Named("shipTo")
        public var shipTo: Amazon.SellingPartner.Shipping.ShipmentAddress
        public var containers: [Amazon.SellingPartner.Shipping.Container]
        @Named("acceptedRate")
        public var acceptedRate: Amazon.SellingPartner.Shipping.AcceptedRate?
        public var shipper: Amazon.SellingPartner.Shipping.Party?

        @inline(never)
        public init(
            shipmentId: String,
            clientReferenceId: String,
            shipFrom: Amazon.SellingPartner.Shipping.ShipmentAddress,
            shipTo: Amazon.SellingPartner.Shipping.ShipmentAddress,
            containers: [Amazon.SellingPartner.Shipping.Container],
            acceptedRate: Amazon.SellingPartner.Shipping.AcceptedRate? = nil,
            shipper: Amazon.SellingPartner.Shipping.Party? = nil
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
