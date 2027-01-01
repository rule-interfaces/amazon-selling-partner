import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ProductPricingV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DetailedShippingTimeType: Hashable, Sendable, JSON.Coded {
        @Named("minimumHours")
        public var minimumHours: Int64?
        @Named("maximumHours")
        public var maximumHours: Int64?
        @Named("availableDate")
        public var availableDate: String?
        @Named("availabilityType")
        public var availabilityType: Amazon.`Selling Partner`.ProductPricingV0.DetailedShippingTimeType.AvailabilityType?

        public init(
            minimumHours: Int64? = nil,
            maximumHours: Int64? = nil,
            availableDate: String? = nil,
            availabilityType: Amazon.`Selling Partner`.ProductPricingV0.DetailedShippingTimeType.AvailabilityType? = nil
        ) {
            self.minimumHours = minimumHours
            self.maximumHours = maximumHours
            self.availableDate = availableDate
            self.availabilityType = availabilityType
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.DetailedShippingTimeType.AvailabilityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOW": .now
            case "FUTURE_WITHOUT_DATE": .futureWithoutDate
            case "FUTURE_WITH_DATE": .futureWithDate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .now: "NOW"
        case .futureWithoutDate: "FUTURE_WITHOUT_DATE"
        case .futureWithDate: "FUTURE_WITH_DATE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ProductPricingV0.DetailedShippingTimeType {
    public enum AvailabilityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case now
        case futureWithoutDate
        case futureWithDate
        case other(String)
    }
}
