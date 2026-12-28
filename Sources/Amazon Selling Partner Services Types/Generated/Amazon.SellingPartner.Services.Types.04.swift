public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssignAppointmentResourcesResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.Services.AssignAppointmentResourcesResponse.Payload?
        public var errors: [Amazon.SellingPartner.Services.Error]?

        public init(payload: Amazon.SellingPartner.Services.AssignAppointmentResourcesResponse.Payload? = nil, errors: [Amazon.SellingPartner.Services.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}

extension Amazon.SellingPartner.Services.AssignAppointmentResourcesResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        public var warnings: [Amazon.SellingPartner.Services.Warning]?

        public init(warnings: [Amazon.SellingPartner.Services.Warning]? = nil) {
            self.warnings = warnings
        }
    }
}
