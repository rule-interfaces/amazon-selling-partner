public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contact: Hashable, Sendable, JSON.Coded {
        @Named("contactId")
        public var contactId: String
        public var channel: Amazon.`Selling Partner`.Support.Contact.Channel
        @Named("createdDate")
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("emailContent")
        public var emailContent: Amazon.`Selling Partner`.Support.EmailContent?
        @Named("phoneContent")
        public var phoneContent: Amazon.`Selling Partner`.Support.PhoneContent?
        @Named("chatContent")
        public var chatContent: Amazon.`Selling Partner`.Support.ChatContent?

        public init(
            contactId: String,
            channel: Amazon.`Selling Partner`.Support.Contact.Channel,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            emailContent: Amazon.`Selling Partner`.Support.EmailContent? = nil,
            phoneContent: Amazon.`Selling Partner`.Support.PhoneContent? = nil,
            chatContent: Amazon.`Selling Partner`.Support.ChatContent? = nil
        ) {
            self.contactId = contactId
            self.channel = channel
            self.createdDate = createdDate
            self.emailContent = emailContent
            self.phoneContent = phoneContent
            self.chatContent = chatContent
        }
    }
}

extension Amazon.`Selling Partner`.Support.Contact.Channel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PHONE": .phone
            case "CHAT": .chat
            case "EMAIL": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .phone: "PHONE"
        case .chat: "CHAT"
        case .email: "EMAIL"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Support.Contact {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case phone
        case chat
        case email
        case other(String)
    }
}
