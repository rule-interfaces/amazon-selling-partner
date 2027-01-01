import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfShipAppointmentDetails: Hashable, Sendable, JSON.Coded {
        @Named("appointmentId")
        public var appointmentId: Int64?
        @Named("appointmentSlotTime")
        public var appointmentSlotTime: Amazon.`Selling Partner`.FulfillmentInbound.AppointmentSlotTime?
        @Named("appointmentStatus")
        public var appointmentStatus: String?

        public init(appointmentId: Int64? = nil, appointmentSlotTime: Amazon.`Selling Partner`.FulfillmentInbound.AppointmentSlotTime? = nil, appointmentStatus: String? = nil) {
            self.appointmentId = appointmentId
            self.appointmentSlotTime = appointmentSlotTime
            self.appointmentStatus = appointmentStatus
        }
    }
}
