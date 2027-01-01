public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatContent: Hashable, Sendable, JSON.Coded {
        public var events: [Amazon.`Selling Partner`.Support.ChatEvent]
        public var transcript: String

        public init(events: [Amazon.`Selling Partner`.Support.ChatEvent], transcript: String) {
            self.events = events
            self.transcript = transcript
        }
    }
}
