public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateReservationResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.Services.CreateReservationRecord?
        public var errors: [Amazon.`Selling Partner`.Services.Error]?

        public init(payload: Amazon.`Selling Partner`.Services.CreateReservationRecord? = nil, errors: [Amazon.`Selling Partner`.Services.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
