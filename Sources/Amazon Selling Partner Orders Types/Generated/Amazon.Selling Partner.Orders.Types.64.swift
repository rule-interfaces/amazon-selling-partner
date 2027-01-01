import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessHour: Hashable, Sendable, JSON.Coded {
        @Named("dayOfWeek")
        public var dayOfWeek: Amazon.`Selling Partner`.Orders.BusinessHour.DayOfWeek?
        @Named("timeWindows")
        public var timeWindows: [Amazon.`Selling Partner`.Orders.TimeWindow]?

        public init(dayOfWeek: Amazon.`Selling Partner`.Orders.BusinessHour.DayOfWeek? = nil, timeWindows: [Amazon.`Selling Partner`.Orders.TimeWindow]? = nil) {
            self.dayOfWeek = dayOfWeek
            self.timeWindows = timeWindows
        }
    }
}

extension Amazon.`Selling Partner`.Orders.BusinessHour.DayOfWeek {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUN": .sun
            case "MON": .mon
            case "TUE": .tue
            case "WED": .wed
            case "THU": .thu
            case "FRI": .fri
            case "SAT": .sat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sun: "SUN"
        case .mon: "MON"
        case .tue: "TUE"
        case .wed: "WED"
        case .thu: "THU"
        case .fri: "FRI"
        case .sat: "SAT"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Orders.BusinessHour {
    public enum DayOfWeek: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sun
        case mon
        case tue
        case wed
        case thu
        case fri
        case sat
        case other(String)
    }
}
