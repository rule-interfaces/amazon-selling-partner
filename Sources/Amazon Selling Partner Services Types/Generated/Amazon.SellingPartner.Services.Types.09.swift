import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetAppointmentResponse: Hashable, Sendable, JSON.Coded {
        @Named("appointmentId")
        public var appointmentId: String?
        public var warnings: [Amazon.SellingPartner.Services.Warning]?
        public var errors: [Amazon.SellingPartner.Services.Error]?

        public init(appointmentId: String? = nil, warnings: [Amazon.SellingPartner.Services.Warning]? = nil, errors: [Amazon.SellingPartner.Services.Error]? = nil) {
            self.appointmentId = appointmentId
            self.warnings = warnings
            self.errors = errors
        }
    }
}
