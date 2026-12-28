import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppointmentSlot: Hashable, Sendable, JSON.Coded {
        @Named("slotId")
        public var slotId: String
        @Named("slotTime")
        public var slotTime: Amazon.SellingPartner.FulfillmentInbound.AppointmentSlotTime

        public init(slotId: String, slotTime: Amazon.SellingPartner.FulfillmentInbound.AppointmentSlotTime) {
            self.slotId = slotId
            self.slotTime = slotTime
        }
    }
}
