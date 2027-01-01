import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DismissActionItemResponse: Hashable, Sendable, JSON.Coded {
        @Named("actionItemId")
        public var actionItemId: String
        public var status: [Amazon.`Selling Partner`.ActionItems.DismissActionItemResponse.Status]

        public init(actionItemId: String, status: [Amazon.`Selling Partner`.ActionItems.DismissActionItemResponse.Status]) {
            self.actionItemId = actionItemId
            self.status = status
        }
    }
}

extension Amazon.`Selling Partner`.ActionItems.DismissActionItemResponse.Status {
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

extension Amazon.`Selling Partner`.ActionItems.DismissActionItemResponse {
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
