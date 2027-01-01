import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachment: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("downloadUrl")
        public var downloadUrl: String?

        public init(name: String, downloadUrl: String? = nil) {
            self.name = name
            self.downloadUrl = downloadUrl
        }
    }
}
