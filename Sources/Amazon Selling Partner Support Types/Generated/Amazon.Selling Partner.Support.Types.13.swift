public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Support {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatEvent: Hashable, Sendable, JSON.Coded {
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var type: Amazon.`Selling Partner`.Support.ChatEvent.TypeValue
        public var message: String?
        public var participant: Amazon.`Selling Partner`.Support.Participant?
        public var attachments: [Amazon.`Selling Partner`.Support.Attachment]?

        public init(
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            type: Amazon.`Selling Partner`.Support.ChatEvent.TypeValue,
            message: String? = nil,
            participant: Amazon.`Selling Partner`.Support.Participant? = nil,
            attachments: [Amazon.`Selling Partner`.Support.Attachment]? = nil
        ) {
            self.timestamp = timestamp
            self.type = type
            self.message = message
            self.participant = participant
            self.attachments = attachments
        }
    }
}

extension Amazon.`Selling Partner`.Support.ChatEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MESSAGE": .message
            case "ATTACHMENT": .attachment
            case "PARTICIPANT_JOINED": .participantJoined
            case "PARTICIPANT_LEFT": .participantLeft
            case "PARTICIPANT_IDLE": .participantIdle
            case "CHAT_ENDED": .chatEnded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .message: "MESSAGE"
        case .attachment: "ATTACHMENT"
        case .participantJoined: "PARTICIPANT_JOINED"
        case .participantLeft: "PARTICIPANT_LEFT"
        case .participantIdle: "PARTICIPANT_IDLE"
        case .chatEnded: "CHAT_ENDED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Support.ChatEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case message
        case attachment
        case participantJoined
        case participantLeft
        case participantIdle
        case chatEnded
        case other(String)
    }
}
