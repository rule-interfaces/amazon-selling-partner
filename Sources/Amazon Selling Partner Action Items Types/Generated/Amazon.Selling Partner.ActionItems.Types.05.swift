public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionItem: Hashable, Sendable, JSON.Coded {
        @Named("actionItemId")
        public var actionItemId: String
        public var type: Amazon.`Selling Partner`.ActionItems.ActionItemType
        public var description: Amazon.`Selling Partner`.ActionItems.LocalizedText
        public var status: [Amazon.`Selling Partner`.ActionItems.ActionItem.Status]
        @Named("lastUpdatedDate")
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var impacts: [Amazon.`Selling Partner`.ActionItems.Impact]?
        public var resolutions: [Amazon.`Selling Partner`.ActionItems.Resolution]?
        public var references: Amazon.`Selling Partner`.ActionItems.References?
        @Named("dueDate")
        public var dueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            actionItemId: String,
            type: Amazon.`Selling Partner`.ActionItems.ActionItemType,
            description: Amazon.`Selling Partner`.ActionItems.LocalizedText,
            status: [Amazon.`Selling Partner`.ActionItems.ActionItem.Status],
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            impacts: [Amazon.`Selling Partner`.ActionItems.Impact]? = nil,
            resolutions: [Amazon.`Selling Partner`.ActionItems.Resolution]? = nil,
            references: Amazon.`Selling Partner`.ActionItems.References? = nil,
            dueDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.actionItemId = actionItemId
            self.type = type
            self.description = description
            self.status = status
            self.lastUpdatedDate = lastUpdatedDate
            self.impacts = impacts
            self.resolutions = resolutions
            self.references = references
            self.dueDate = dueDate
        }
    }
}

extension Amazon.`Selling Partner`.ActionItems.ActionItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING_SELLING_PARTNER": .pendingSellingPartner
            case "AUTOMATABLE": .automatable
            case "DISMISSABLE": .dismissable
            case "SNOOZABLE": .snoozable
            case "DISMISSED": .dismissed
            case "SNOOZED": .snoozed
            case "OVERDUE": .overdue
            case "ACTIONED": .actioned
            case "RESOLVED": .resolved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingSellingPartner: "PENDING_SELLING_PARTNER"
        case .automatable: "AUTOMATABLE"
        case .dismissable: "DISMISSABLE"
        case .snoozable: "SNOOZABLE"
        case .dismissed: "DISMISSED"
        case .snoozed: "SNOOZED"
        case .overdue: "OVERDUE"
        case .actioned: "ACTIONED"
        case .resolved: "RESOLVED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ActionItems.ActionItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingSellingPartner
        case automatable
        case dismissable
        case snoozable
        case dismissed
        case snoozed
        case overdue
        case actioned
        case resolved
        case other(String)
    }
}
