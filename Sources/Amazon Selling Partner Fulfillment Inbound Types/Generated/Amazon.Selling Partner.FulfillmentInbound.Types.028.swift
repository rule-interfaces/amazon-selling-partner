import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSelfShipAppointmentSlotsResponse: Hashable, Sendable, JSON.Coded {
        @Named("selfShipAppointmentSlotsAvailability")
        public var selfShipAppointmentSlotsAvailability: Amazon.`Selling Partner`.FulfillmentInbound.SelfShipAppointmentSlotsAvailability
        public var pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination?

        public init(
            selfShipAppointmentSlotsAvailability: Amazon.`Selling Partner`.FulfillmentInbound.SelfShipAppointmentSlotsAvailability,
            pagination: Amazon.`Selling Partner`.FulfillmentInbound.Pagination? = nil
        ) {
            self.selfShipAppointmentSlotsAvailability = selfShipAppointmentSlotsAvailability
            self.pagination = pagination
        }
    }
}
