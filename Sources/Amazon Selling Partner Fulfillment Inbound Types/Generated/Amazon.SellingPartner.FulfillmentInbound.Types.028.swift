import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSelfShipAppointmentSlotsResponse: Hashable, Sendable, JSON.Coded {
        @Named("selfShipAppointmentSlotsAvailability")
        public var selfShipAppointmentSlotsAvailability: Amazon.SellingPartner.FulfillmentInbound.SelfShipAppointmentSlotsAvailability
        public var pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination?

        public init(
            selfShipAppointmentSlotsAvailability: Amazon.SellingPartner.FulfillmentInbound.SelfShipAppointmentSlotsAvailability,
            pagination: Amazon.SellingPartner.FulfillmentInbound.Pagination? = nil
        ) {
            self.selfShipAppointmentSlotsAvailability = selfShipAppointmentSlotsAvailability
            self.pagination = pagination
        }
    }
}
