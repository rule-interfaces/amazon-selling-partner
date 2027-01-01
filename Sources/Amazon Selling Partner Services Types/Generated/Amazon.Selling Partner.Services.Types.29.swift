public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recurrence: Hashable, Sendable, JSON.Coded {
        @Named("endTime")
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("daysOfWeek")
        public var daysOfWeek: [Amazon.`Selling Partner`.Services.Recurrence.DaysOfWeek]?
        @Named("daysOfMonth")
        public var daysOfMonth: [Int64]?

        public init(endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, daysOfWeek: [Amazon.`Selling Partner`.Services.Recurrence.DaysOfWeek]? = nil, daysOfMonth: [Int64]? = nil) {
            self.endTime = endTime
            self.daysOfWeek = daysOfWeek
            self.daysOfMonth = daysOfMonth
        }
    }
}

extension Amazon.`Selling Partner`.Services.Recurrence.DaysOfWeek {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MONDAY": .monday
            case "TUESDAY": .tuesday
            case "WEDNESDAY": .wednesday
            case "THURSDAY": .thursday
            case "FRIDAY": .friday
            case "SATURDAY": .saturday
            case "SUNDAY": .sunday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monday: "MONDAY"
        case .tuesday: "TUESDAY"
        case .wednesday: "WEDNESDAY"
        case .thursday: "THURSDAY"
        case .friday: "FRIDAY"
        case .saturday: "SATURDAY"
        case .sunday: "SUNDAY"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Services.Recurrence {
    public enum DaysOfWeek: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monday
        case tuesday
        case wednesday
        case thursday
        case friday
        case saturday
        case sunday
        case other(String)
    }
}
