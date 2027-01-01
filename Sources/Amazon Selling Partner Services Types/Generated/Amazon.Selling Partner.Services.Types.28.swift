public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FixedSlot: Hashable, Sendable, JSON.Coded {
        @Named("startDateTime")
        public var startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("scheduledCapacity")
        public var scheduledCapacity: Int32?
        @Named("availableCapacity")
        public var availableCapacity: Int32?
        @Named("encumberedCapacity")
        public var encumberedCapacity: Int32?
        @Named("reservedCapacity")
        public var reservedCapacity: Int32?

        public init(
            startDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scheduledCapacity: Int32? = nil,
            availableCapacity: Int32? = nil,
            encumberedCapacity: Int32? = nil,
            reservedCapacity: Int32? = nil
        ) {
            self.startDateTime = startDateTime
            self.scheduledCapacity = scheduledCapacity
            self.availableCapacity = availableCapacity
            self.encumberedCapacity = encumberedCapacity
            self.reservedCapacity = reservedCapacity
        }
    }
}
