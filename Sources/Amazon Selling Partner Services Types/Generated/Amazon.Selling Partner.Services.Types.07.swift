import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FulfillmentDocument: Hashable, Sendable, JSON.Coded {
        @Named("uploadDestinationId")
        public var uploadDestinationId: String?
        @Named("contentSha256")
        public var contentSha256: String?

        public init(uploadDestinationId: String? = nil, contentSha256: String? = nil) {
            self.uploadDestinationId = uploadDestinationId
            self.contentSha256 = contentSha256
        }
    }
}
