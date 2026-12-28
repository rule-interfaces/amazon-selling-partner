public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAppointmentSlotsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.Services.AppointmentSlotReport?
        public var errors: [Amazon.SellingPartner.Services.Error]?

        public init(payload: Amazon.SellingPartner.Services.AppointmentSlotReport? = nil, errors: [Amazon.SellingPartner.Services.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
