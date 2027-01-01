import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationDetails: Hashable, Sendable, JSON.Coded {
        @Named("autoResponseText")
        public var autoResponseText: String
        @Named("autoResponseAttachmentUrl")
        public var autoResponseAttachmentUrl: String?

        public init(autoResponseText: String, autoResponseAttachmentUrl: String? = nil) {
            self.autoResponseText = autoResponseText
            self.autoResponseAttachmentUrl = autoResponseAttachmentUrl
        }
    }
}
