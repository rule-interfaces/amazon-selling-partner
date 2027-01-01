public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignAppointmentResourcesResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.Services.AssignAppointmentResourcesResponse.Payload?
        public var errors: [Amazon.`Selling Partner`.Services.Error]?

        public init(payload: Amazon.`Selling Partner`.Services.AssignAppointmentResourcesResponse.Payload? = nil, errors: [Amazon.`Selling Partner`.Services.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}

extension Amazon.`Selling Partner`.Services.AssignAppointmentResourcesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        public var warnings: [Amazon.`Selling Partner`.Services.Warning]?

        public init(warnings: [Amazon.`Selling Partner`.Services.Warning]? = nil) {
            self.warnings = warnings
        }
    }
}
