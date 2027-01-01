public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateReservationRecord: Hashable, Sendable, JSON.Coded {
        public var reservation: Amazon.`Selling Partner`.Services.Reservation?
        public var warnings: [Amazon.`Selling Partner`.Services.Warning]?
        public var errors: [Amazon.`Selling Partner`.Services.Error]?

        public init(
            reservation: Amazon.`Selling Partner`.Services.Reservation? = nil,
            warnings: [Amazon.`Selling Partner`.Services.Warning]? = nil,
            errors: [Amazon.`Selling Partner`.Services.Error]? = nil
        ) {
            self.reservation = reservation
            self.warnings = warnings
            self.errors = errors
        }
    }
}
