import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentTransportationConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("readyToShipWindow")
        public var readyToShipWindow: Amazon.`Selling Partner`.FulfillmentInbound.WindowInput
        @Named("shipmentId")
        public var shipmentId: String
        @Named("contactInformation")
        public var contactInformation: Amazon.`Selling Partner`.FulfillmentInbound.ContactInformation?
        @Named("freightInformation")
        public var freightInformation: Amazon.`Selling Partner`.FulfillmentInbound.FreightInformation?
        public var pallets: [Amazon.`Selling Partner`.FulfillmentInbound.PalletInput]?

        public init(
            readyToShipWindow: Amazon.`Selling Partner`.FulfillmentInbound.WindowInput,
            shipmentId: String,
            contactInformation: Amazon.`Selling Partner`.FulfillmentInbound.ContactInformation? = nil,
            freightInformation: Amazon.`Selling Partner`.FulfillmentInbound.FreightInformation? = nil,
            pallets: [Amazon.`Selling Partner`.FulfillmentInbound.PalletInput]? = nil
        ) {
            self.readyToShipWindow = readyToShipWindow
            self.shipmentId = shipmentId
            self.contactInformation = contactInformation
            self.freightInformation = freightInformation
            self.pallets = pallets
        }
    }
}
