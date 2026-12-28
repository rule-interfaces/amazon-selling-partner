public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateServiceDocumentUploadDestination: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.Services.ServiceDocumentUploadDestination?
        public var errors: [Amazon.SellingPartner.Services.Error]?

        public init(payload: Amazon.SellingPartner.Services.ServiceDocumentUploadDestination? = nil, errors: [Amazon.SellingPartner.Services.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
