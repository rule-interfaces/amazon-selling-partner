public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionPlan: Hashable, Sendable, JSON.Coded {
        @Named("actionPlanId")
        public var actionPlanId: String
        public var status: [Amazon.`Selling Partner`.ActionPlans.ActionPlan.Status]
        public var type: Amazon.`Selling Partner`.ActionPlans.ActionPlanType?
        public var references: Amazon.`Selling Partner`.ActionPlans.PlanReferences?
        public var inputs: [String: Amazon.`Selling Partner`.ActionPlans.InputValue]?
        @Named("createdDate")
        public var createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdatedDate")
        public var lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("acceptedDate")
        public var acceptedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("completedDate")
        public var completedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var steps: [Amazon.`Selling Partner`.ActionPlans.PlanStep]?
        @Named("startedDate")
        public var startedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("displayName")
        public var displayName: Amazon.`Selling Partner`.ActionPlans.LocalizedText?
        @Named("actionItems")
        public var actionItems: [Amazon.`Selling Partner`.ActionPlans.ActionItem]?

        public init(
            actionPlanId: String,
            status: [Amazon.`Selling Partner`.ActionPlans.ActionPlan.Status],
            type: Amazon.`Selling Partner`.ActionPlans.ActionPlanType? = nil,
            references: Amazon.`Selling Partner`.ActionPlans.PlanReferences? = nil,
            inputs: [String: Amazon.`Selling Partner`.ActionPlans.InputValue]? = nil,
            createdDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            acceptedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            steps: [Amazon.`Selling Partner`.ActionPlans.PlanStep]? = nil,
            startedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            displayName: Amazon.`Selling Partner`.ActionPlans.LocalizedText? = nil,
            actionItems: [Amazon.`Selling Partner`.ActionPlans.ActionItem]? = nil
        ) {
            self.actionPlanId = actionPlanId
            self.status = status
            self.type = type
            self.references = references
            self.inputs = inputs
            self.createdDate = createdDate
            self.lastUpdatedDate = lastUpdatedDate
            self.acceptedDate = acceptedDate
            self.completedDate = completedDate
            self.steps = steps
            self.startedDate = startedDate
            self.displayName = displayName
            self.actionItems = actionItems
        }
    }
}

extension Amazon.`Selling Partner`.ActionPlans.ActionPlan.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "PENDING_SELLING_PARTNER": .pendingSellingPartner
            case "PROCESSING": .processing
            case "DONE": .done
            case "CANCELLED": .cancelled
            case "PARTIAL": .partial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .pendingSellingPartner: "PENDING_SELLING_PARTNER"
        case .processing: "PROCESSING"
        case .done: "DONE"
        case .cancelled: "CANCELLED"
        case .partial: "PARTIAL"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ActionPlans.ActionPlan {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case pendingSellingPartner
        case processing
        case done
        case cancelled
        case partial
        case other(String)
    }
}
