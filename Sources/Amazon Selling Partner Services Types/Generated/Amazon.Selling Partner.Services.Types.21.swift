public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateServiceDocumentUploadDestination: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.Services.ServiceDocumentUploadDestination?
        public var errors: [Amazon.`Selling Partner`.Services.Error]?

        public init(payload: Amazon.`Selling Partner`.Services.ServiceDocumentUploadDestination? = nil, errors: [Amazon.`Selling Partner`.Services.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
