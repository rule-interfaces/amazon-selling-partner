import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shipment: Hashable, Sendable, JSON.Coded {
        public var destination: Amazon.SellingPartner.FulfillmentInbound.ShipmentDestination
        @Named("placementOptionId")
        public var placementOptionId: String
        @Named("shipmentId")
        public var shipmentId: String
        public var source: Amazon.SellingPartner.FulfillmentInbound.ShipmentSource
        @Named("amazonReferenceId")
        public var amazonReferenceId: String?
        @Named("contactInformation")
        public var contactInformation: Amazon.SellingPartner.FulfillmentInbound.ContactInformation?
        public var dates: Amazon.SellingPartner.FulfillmentInbound.Dates?
        @Named("freightInformation")
        public var freightInformation: Amazon.SellingPartner.FulfillmentInbound.FreightInformation?
        public var name: String?
        @Named("selectedDeliveryWindow")
        public var selectedDeliveryWindow: Amazon.SellingPartner.FulfillmentInbound.SelectedDeliveryWindow?
        @Named("selectedTransportationOptionId")
        public var selectedTransportationOptionId: String?
        @Named("selfShipAppointmentDetails")
        public var selfShipAppointmentDetails: [Amazon.SellingPartner.FulfillmentInbound.SelfShipAppointmentDetails]?
        @Named("shipmentConfirmationId")
        public var shipmentConfirmationId: String?
        public var status: String?
        @Named("trackingDetails")
        public var trackingDetails: Amazon.SellingPartner.FulfillmentInbound.TrackingDetails?

        @inline(never)
        public init(
            destination: Amazon.SellingPartner.FulfillmentInbound.ShipmentDestination,
            placementOptionId: String,
            shipmentId: String,
            source: Amazon.SellingPartner.FulfillmentInbound.ShipmentSource,
            amazonReferenceId: String? = nil,
            contactInformation: Amazon.SellingPartner.FulfillmentInbound.ContactInformation? = nil,
            dates: Amazon.SellingPartner.FulfillmentInbound.Dates? = nil,
            freightInformation: Amazon.SellingPartner.FulfillmentInbound.FreightInformation? = nil,
            name: String? = nil,
            selectedDeliveryWindow: Amazon.SellingPartner.FulfillmentInbound.SelectedDeliveryWindow? = nil,
            selectedTransportationOptionId: String? = nil,
            selfShipAppointmentDetails: [Amazon.SellingPartner.FulfillmentInbound.SelfShipAppointmentDetails]? = nil,
            shipmentConfirmationId: String? = nil,
            status: String? = nil,
            trackingDetails: Amazon.SellingPartner.FulfillmentInbound.TrackingDetails? = nil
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
