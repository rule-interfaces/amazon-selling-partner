import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleSelfShipAppointmentResponse: Hashable, Sendable, JSON.Coded {
        @Named("selfShipAppointmentDetails")
        public var selfShipAppointmentDetails: Amazon.SellingPartner.FulfillmentInbound.SelfShipAppointmentDetails

        public init(selfShipAppointmentDetails: Amazon.SellingPartner.FulfillmentInbound.SelfShipAppointmentDetails) {
            self.selfShipAppointmentDetails = selfShipAppointmentDetails
        }
    }
}
