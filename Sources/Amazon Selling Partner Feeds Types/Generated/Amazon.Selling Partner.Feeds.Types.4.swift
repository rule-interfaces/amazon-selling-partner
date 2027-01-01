import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Feeds {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateFeedDocumentResponse: Hashable, Sendable, JSON.Coded {
        @Named("feedDocumentId")
        public var feedDocumentId: String
        public var url: String

        public init(feedDocumentId: String, url: String) {
            self.feedDocumentId = feedDocumentId
            self.url = url
        }
    }
}
