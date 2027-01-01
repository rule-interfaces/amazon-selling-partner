public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailContent: Hashable, Sendable, JSON.Coded {
        public var sender: Amazon.`Selling Partner`.Support.Participant
        public var message: String
        public var attachments: [Amazon.`Selling Partner`.Support.Attachment]?

        public init(sender: Amazon.`Selling Partner`.Support.Participant, message: String, attachments: [Amazon.`Selling Partner`.Support.Attachment]? = nil) {
            self.sender = sender
            self.message = message
            self.attachments = attachments
        }
    }
}
