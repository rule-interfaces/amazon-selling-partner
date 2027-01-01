public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Uploads {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateUploadDestinationResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.Uploads.UploadDestination?
        public var errors: [Amazon.`Selling Partner`.Uploads.Error]?

        public init(payload: Amazon.`Selling Partner`.Uploads.UploadDestination? = nil, errors: [Amazon.`Selling Partner`.Uploads.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
