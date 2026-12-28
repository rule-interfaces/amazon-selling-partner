public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailContent: Hashable, Sendable, JSON.Coded {
        public var sender: Amazon.SellingPartner.Support.Participant
        public var message: String
        public var attachments: [Amazon.SellingPartner.Support.Attachment]?

        public init(sender: Amazon.SellingPartner.Support.Participant, message: String, attachments: [Amazon.SellingPartner.Support.Attachment]? = nil) {
            self.sender = sender
            self.message = message
            self.attachments = attachments
        }
    }
}
