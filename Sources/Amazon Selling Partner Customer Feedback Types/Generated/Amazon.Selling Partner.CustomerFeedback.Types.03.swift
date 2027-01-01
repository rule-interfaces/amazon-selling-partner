import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CustomerFeedback {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowseNodeResponse: Hashable, Sendable, JSON.Coded {
        @Named("browseNodeId")
        public var browseNodeId: String
        @Named("displayName")
        public var displayName: String

        public init(browseNodeId: String, displayName: String) {
            self.browseNodeId = browseNodeId
            self.displayName = displayName
        }
    }
}
