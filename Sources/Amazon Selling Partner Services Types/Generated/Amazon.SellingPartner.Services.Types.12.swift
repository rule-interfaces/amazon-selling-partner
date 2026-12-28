public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetServiceJobsResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.Services.JobListing?
        public var errors: [Amazon.SellingPartner.Services.Error]?

        public init(payload: Amazon.SellingPartner.Services.JobListing? = nil, errors: [Amazon.SellingPartner.Services.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
