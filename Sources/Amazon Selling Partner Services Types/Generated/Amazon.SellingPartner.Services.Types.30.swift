public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateScheduleRecord: Hashable, Sendable, JSON.Coded {
        public var availability: Amazon.SellingPartner.Services.AvailabilityRecord?
        public var warnings: [Amazon.SellingPartner.Services.Warning]?
        public var errors: [Amazon.SellingPartner.Services.Error]?

        public init(
            availability: Amazon.SellingPartner.Services.AvailabilityRecord? = nil,
            warnings: [Amazon.SellingPartner.Services.Warning]? = nil,
            errors: [Amazon.SellingPartner.Services.Error]? = nil
        ) {
            self.availability = availability
            self.warnings = warnings
            self.errors = errors
        }
    }
}
