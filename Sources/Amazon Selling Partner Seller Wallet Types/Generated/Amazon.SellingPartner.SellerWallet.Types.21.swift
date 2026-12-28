import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduleExpression: Hashable, Sendable, JSON.Coded {
        @Named("scheduleExpressionType")
        public var scheduleExpressionType: Amazon.SellingPartner.SellerWallet.ScheduleExpression.ScheduleExpressionType
        @Named("recurringFrequency")
        public var recurringFrequency: Amazon.SellingPartner.SellerWallet.ScheduleExpression.RecurringFrequency?

        public init(
            scheduleExpressionType: Amazon.SellingPartner.SellerWallet.ScheduleExpression.ScheduleExpressionType,
            recurringFrequency: Amazon.SellingPartner.SellerWallet.ScheduleExpression.RecurringFrequency? = nil
        ) {
            self.scheduleExpressionType = scheduleExpressionType
            self.recurringFrequency = recurringFrequency
        }
    }
}

extension Amazon.SellingPartner.SellerWallet.ScheduleExpression.ScheduleExpressionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RECURRING": .recurring
            case "ONE_TIME": .oneTime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .recurring: "RECURRING"
        case .oneTime: "ONE_TIME"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.SellerWallet.ScheduleExpression.RecurringFrequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAILY": .daily
            case "WEEKLY": .weekly
            case "BIWEEKLY": .biweekly
            case "MONTHLY": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "DAILY"
        case .weekly: "WEEKLY"
        case .biweekly: "BIWEEKLY"
        case .monthly: "MONTHLY"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.SellerWallet.ScheduleExpression {
    public enum ScheduleExpressionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case recurring
        case oneTime
        case other(String)
    }
}

extension Amazon.SellingPartner.SellerWallet.ScheduleExpression {
    public enum RecurringFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case biweekly
        case monthly
        case other(String)
    }
}
