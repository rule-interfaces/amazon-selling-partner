import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobListing: Hashable, Sendable, JSON.Coded {
        @Named("totalResultSize")
        public var totalResultSize: Int64?
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("previousPageToken")
        public var previousPageToken: String?
        public var jobs: [Amazon.SellingPartner.Services.ServiceJob]?

        public init(totalResultSize: Int64? = nil, nextPageToken: String? = nil, previousPageToken: String? = nil, jobs: [Amazon.SellingPartner.Services.ServiceJob]? = nil) {
            self.totalResultSize = totalResultSize
            self.nextPageToken = nextPageToken
            self.previousPageToken = previousPageToken
            self.jobs = jobs
        }
    }
}
