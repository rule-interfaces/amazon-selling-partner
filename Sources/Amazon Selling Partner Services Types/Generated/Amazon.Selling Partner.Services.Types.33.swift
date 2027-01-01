import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDocumentUploadDestination: Hashable, Sendable, JSON.Coded {
        @Named("uploadDestinationId")
        public var uploadDestinationId: String
        public var url: String
        @Named("encryptionDetails")
        public var encryptionDetails: Amazon.`Selling Partner`.Services.EncryptionDetails
        public var headers: JSON?

        public init(uploadDestinationId: String, url: String, encryptionDetails: Amazon.`Selling Partner`.Services.EncryptionDetails, headers: JSON? = nil) {
            self.uploadDestinationId = uploadDestinationId
            self.url = url
            self.encryptionDetails = encryptionDetails
            self.headers = headers
        }
    }
}
