public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Uploads {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateUploadDestinationResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.Uploads.UploadDestination?
        public var errors: [Amazon.SellingPartner.Uploads.Error]?

        public init(payload: Amazon.SellingPartner.Uploads.UploadDestination? = nil, errors: [Amazon.SellingPartner.Uploads.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
