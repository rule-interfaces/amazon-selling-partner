import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Uploads {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadDestination: Hashable, Sendable, JSON.Coded {
        @Named("uploadDestinationId")
        public var uploadDestinationId: String?
        public var url: String?
        public var headers: JSON?

        public init(uploadDestinationId: String? = nil, url: String? = nil, headers: JSON? = nil) {
            self.uploadDestinationId = uploadDestinationId
            self.url = url
            self.headers = headers
        }
    }
}
