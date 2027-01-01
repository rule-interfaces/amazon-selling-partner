import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleSelfShipAppointmentResponse: Hashable, Sendable, JSON.Coded {
        @Named("selfShipAppointmentDetails")
        public var selfShipAppointmentDetails: Amazon.`Selling Partner`.FulfillmentInbound.SelfShipAppointmentDetails

        public init(selfShipAppointmentDetails: Amazon.`Selling Partner`.FulfillmentInbound.SelfShipAppointmentDetails) {
            self.selfShipAppointmentDetails = selfShipAppointmentDetails
        }
    }
}
