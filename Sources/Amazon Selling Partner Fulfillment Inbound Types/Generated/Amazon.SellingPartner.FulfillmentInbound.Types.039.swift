import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentTransportationConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("readyToShipWindow")
        public var readyToShipWindow: Amazon.SellingPartner.FulfillmentInbound.WindowInput
        @Named("shipmentId")
        public var shipmentId: String
        @Named("contactInformation")
        public var contactInformation: Amazon.SellingPartner.FulfillmentInbound.ContactInformation?
        @Named("freightInformation")
        public var freightInformation: Amazon.SellingPartner.FulfillmentInbound.FreightInformation?
        public var pallets: [Amazon.SellingPartner.FulfillmentInbound.PalletInput]?

        public init(
            readyToShipWindow: Amazon.SellingPartner.FulfillmentInbound.WindowInput,
            shipmentId: String,
            contactInformation: Amazon.SellingPartner.FulfillmentInbound.ContactInformation? = nil,
            freightInformation: Amazon.SellingPartner.FulfillmentInbound.FreightInformation? = nil,
            pallets: [Amazon.SellingPartner.FulfillmentInbound.PalletInput]? = nil
        ) {
            self.readyToShipWindow = readyToShipWindow
            self.shipmentId = shipmentId
            self.contactInformation = contactInformation
            self.freightInformation = freightInformation
            self.pallets = pallets
        }
    }
}
