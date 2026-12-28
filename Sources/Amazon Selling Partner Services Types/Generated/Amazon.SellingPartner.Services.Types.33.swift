import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDocumentUploadDestination: Hashable, Sendable, JSON.Coded {
        @Named("uploadDestinationId")
        public var uploadDestinationId: String
        public var url: String
        @Named("encryptionDetails")
        public var encryptionDetails: Amazon.SellingPartner.Services.EncryptionDetails
        public var headers: JSON?

        public init(uploadDestinationId: String, url: String, encryptionDetails: Amazon.SellingPartner.Services.EncryptionDetails, headers: JSON? = nil) {
            self.uploadDestinationId = uploadDestinationId
            self.url = url
            self.encryptionDetails = encryptionDetails
            self.headers = headers
        }
    }
}
