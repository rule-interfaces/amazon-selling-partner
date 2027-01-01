import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipment: Hashable, Sendable, JSON.Coded {
        public var destination: Amazon.`Selling Partner`.FulfillmentInbound.ShipmentDestination
        @Named("placementOptionId")
        public var placementOptionId: String
        @Named("shipmentId")
        public var shipmentId: String
        public var source: Amazon.`Selling Partner`.FulfillmentInbound.ShipmentSource
        @Named("amazonReferenceId")
        public var amazonReferenceId: String?
        @Named("contactInformation")
        public var contactInformation: Amazon.`Selling Partner`.FulfillmentInbound.ContactInformation?
        public var dates: Amazon.`Selling Partner`.FulfillmentInbound.Dates?
        @Named("freightInformation")
        public var freightInformation: Amazon.`Selling Partner`.FulfillmentInbound.FreightInformation?
        public var name: String?
        @Named("selectedDeliveryWindow")
        public var selectedDeliveryWindow: Amazon.`Selling Partner`.FulfillmentInbound.SelectedDeliveryWindow?
        @Named("selectedTransportationOptionId")
        public var selectedTransportationOptionId: String?
        @Named("selfShipAppointmentDetails")
        public var selfShipAppointmentDetails: [Amazon.`Selling Partner`.FulfillmentInbound.SelfShipAppointmentDetails]?
        @Named("shipmentConfirmationId")
        public var shipmentConfirmationId: String?
        public var status: String?
        @Named("trackingDetails")
        public var trackingDetails: Amazon.`Selling Partner`.FulfillmentInbound.TrackingDetails?

        @inline(never)
        public init(
            destination: Amazon.`Selling Partner`.FulfillmentInbound.ShipmentDestination,
            placementOptionId: String,
            shipmentId: String,
            source: Amazon.`Selling Partner`.FulfillmentInbound.ShipmentSource,
            amazonReferenceId: String? = nil,
            contactInformation: Amazon.`Selling Partner`.FulfillmentInbound.ContactInformation? = nil,
            dates: Amazon.`Selling Partner`.FulfillmentInbound.Dates? = nil,
            freightInformation: Amazon.`Selling Partner`.FulfillmentInbound.FreightInformation? = nil,
            name: String? = nil,
            selectedDeliveryWindow: Amazon.`Selling Partner`.FulfillmentInbound.SelectedDeliveryWindow? = nil,
            selectedTransportationOptionId: String? = nil,
            selfShipAppointmentDetails: [Amazon.`Selling Partner`.FulfillmentInbound.SelfShipAppointmentDetails]? = nil,
            shipmentConfirmationId: String? = nil,
            status: String? = nil,
            trackingDetails: Amazon.`Selling Partner`.FulfillmentInbound.TrackingDetails? = nil
        ) {
            self.destination = destination
            self.placementOptionId = placementOptionId
            self.shipmentId = shipmentId
            self.source = source
            self.amazonReferenceId = amazonReferenceId
            self.contactInformation = contactInformation
            self.dates = dates
            self.freightInformation = freightInformation
            self.name = name
            self.selectedDeliveryWindow = selectedDeliveryWindow
            self.selectedTransportationOptionId = selectedTransportationOptionId
            self.selfShipAppointmentDetails = selfShipAppointmentDetails
            self.shipmentConfirmationId = shipmentConfirmationId
            self.status = status
            self.trackingDetails = trackingDetails
        }
    }
}
