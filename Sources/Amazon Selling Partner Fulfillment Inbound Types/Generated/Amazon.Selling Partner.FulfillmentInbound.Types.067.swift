public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelfShipAppointmentSlotsAvailability: Hashable, Sendable, JSON.Coded {
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var slots: [Amazon.`Selling Partner`.FulfillmentInbound.AppointmentSlot]?

        public init(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, slots: [Amazon.`Selling Partner`.FulfillmentInbound.AppointmentSlot]? = nil) {
            self.expiresAt = expiresAt
            self.slots = slots
        }
    }
}
