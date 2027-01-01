import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppointmentSlot: Hashable, Sendable, JSON.Coded {
        @Named("slotId")
        public var slotId: String
        @Named("slotTime")
        public var slotTime: Amazon.`Selling Partner`.FulfillmentInbound.AppointmentSlotTime

        public init(slotId: String, slotTime: Amazon.`Selling Partner`.FulfillmentInbound.AppointmentSlotTime) {
            self.slotId = slotId
            self.slotTime = slotTime
        }
    }
}
