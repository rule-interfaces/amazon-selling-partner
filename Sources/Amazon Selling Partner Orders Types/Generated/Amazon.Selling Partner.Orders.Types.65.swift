public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExceptionDate: Hashable, Sendable, JSON.Coded {
        @Named("exceptionDate")
        public var exceptionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        @Named("exceptionDateType")
        public var exceptionDateType: Amazon.`Selling Partner`.Orders.ExceptionDate.ExceptionDateType?
        @Named("timeWindows")
        public var timeWindows: [Amazon.`Selling Partner`.Orders.TimeWindow]?

        public init(
            exceptionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            exceptionDateType: Amazon.`Selling Partner`.Orders.ExceptionDate.ExceptionDateType? = nil,
            timeWindows: [Amazon.`Selling Partner`.Orders.TimeWindow]? = nil
        ) {
            self.exceptionDate = exceptionDate
            self.exceptionDateType = exceptionDateType
            self.timeWindows = timeWindows
        }
    }
}

extension Amazon.`Selling Partner`.Orders.ExceptionDate.ExceptionDateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CLOSED": .closed
            case "OPEN": .open
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .closed: "CLOSED"
        case .open: "OPEN"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Orders.ExceptionDate {
    public enum ExceptionDateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case closed
        case open
        case other(String)
    }
}
