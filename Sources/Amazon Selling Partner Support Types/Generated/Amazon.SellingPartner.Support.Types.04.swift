public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contact: Hashable, Sendable, JSON.Coded {
        @Named("contactId")
        public var contactId: String
        public var channel: Amazon.SellingPartner.Support.Contact.Channel
        @Named("createdDate")
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("emailContent")
        public var emailContent: Amazon.SellingPartner.Support.EmailContent?
        @Named("phoneContent")
        public var phoneContent: Amazon.SellingPartner.Support.PhoneContent?
        @Named("chatContent")
        public var chatContent: Amazon.SellingPartner.Support.ChatContent?

        public init(
            contactId: String,
            channel: Amazon.SellingPartner.Support.Contact.Channel,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            emailContent: Amazon.SellingPartner.Support.EmailContent? = nil,
            phoneContent: Amazon.SellingPartner.Support.PhoneContent? = nil,
            chatContent: Amazon.SellingPartner.Support.ChatContent? = nil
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

extension Amazon.SellingPartner.Support.Contact.Channel {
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

extension Amazon.SellingPartner.Support.Contact {
    public enum Channel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case phone
        case chat
        case email
        case other(String)
    }
}
