import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransportationSelection: Hashable, Sendable, JSON.Coded {
        @Named("shipmentId")
        public var shipmentId: String
        @Named("transportationOptionId")
        public var transportationOptionId: String
        @Named("contactInformation")
        public var contactInformation: Amazon.SellingPartner.FulfillmentInbound.ContactInformation?

        public init(shipmentId: String, transportationOptionId: String, contactInformation: Amazon.SellingPartner.FulfillmentInbound.ContactInformation? = nil) {
            self.shipmentId = shipmentId
            self.transportationOptionId = transportationOptionId
            self.contactInformation = contactInformation
        }
    }
}
