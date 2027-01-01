public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeSlot: Hashable, Sendable, JSON.Coded {
        @Named("slotId")
        public var slotId: String
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("handoverMethod")
        public var handoverMethod: Amazon.`Selling Partner`.EasyShip.TimeSlot.HandoverMethod?

        public init(
            slotId: String,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            handoverMethod: Amazon.`Selling Partner`.EasyShip.TimeSlot.HandoverMethod? = nil
        ) {
            self.slotId = slotId
            self.startTime = startTime
            self.endTime = endTime
            self.handoverMethod = handoverMethod
        }
    }
}

extension Amazon.`Selling Partner`.EasyShip.TimeSlot.HandoverMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PICKUP": .pickup
            case "DROPOFF": .dropoff
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pickup: "PICKUP"
        case .dropoff: "DROPOFF"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.EasyShip.TimeSlot {
    public enum HandoverMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pickup
        case dropoff
        case other(String)
    }
}
