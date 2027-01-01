public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateScheduleRecord: Hashable, Sendable, JSON.Coded {
        public var availability: Amazon.`Selling Partner`.Services.AvailabilityRecord?
        public var warnings: [Amazon.`Selling Partner`.Services.Warning]?
        public var errors: [Amazon.`Selling Partner`.Services.Error]?

        public init(
            availability: Amazon.`Selling Partner`.Services.AvailabilityRecord? = nil,
            warnings: [Amazon.`Selling Partner`.Services.Warning]? = nil,
            errors: [Amazon.`Selling Partner`.Services.Error]? = nil
        ) {
            self.availability = availability
            self.warnings = warnings
            self.errors = errors
        }
    }
}
