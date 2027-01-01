import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BusinessHours: Hashable, Sendable, JSON.Coded {
        @Named("DayOfWeek")
        public var dayOfWeek: Amazon.`Selling Partner`.OrdersV0.BusinessHours.DayOfWeek?
        @Named("OpenIntervals")
        public var openIntervals: [Amazon.`Selling Partner`.OrdersV0.OpenInterval]?

        public init(dayOfWeek: Amazon.`Selling Partner`.OrdersV0.BusinessHours.DayOfWeek? = nil, openIntervals: [Amazon.`Selling Partner`.OrdersV0.OpenInterval]? = nil) {
            self.dayOfWeek = dayOfWeek
            self.openIntervals = openIntervals
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.BusinessHours.DayOfWeek {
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

extension Amazon.`Selling Partner`.OrdersV0.BusinessHours {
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
