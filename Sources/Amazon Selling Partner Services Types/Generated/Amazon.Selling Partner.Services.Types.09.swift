import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetAppointmentResponse: Hashable, Sendable, JSON.Coded {
        @Named("appointmentId")
        public var appointmentId: String?
        public var warnings: [Amazon.`Selling Partner`.Services.Warning]?
        public var errors: [Amazon.`Selling Partner`.Services.Error]?

        public init(appointmentId: String? = nil, warnings: [Amazon.`Selling Partner`.Services.Warning]? = nil, errors: [Amazon.`Selling Partner`.Services.Error]? = nil) {
            self.appointmentId = appointmentId
            self.warnings = warnings
            self.errors = errors
        }
    }
}
