public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("automationId")
        public var automationId: String
        @Named("automationType")
        public var automationType: String
        @Named("automationStatus")
        public var automationStatus: Amazon.`Selling Partner`.Messaging.AutomationConfiguration.AutomationStatus
        @Named("automationDisplayName")
        public var automationDisplayName: String
        @Named("automationSubType")
        public var automationSubType: String?
        @Named("currentAutomationVersion")
        public var currentAutomationVersion: Int64?
        @Named("latestAutomationVersion")
        public var latestAutomationVersion: Int64?
        @Named("marketplaceAutomations")
        public var marketplaceAutomations: [Amazon.`Selling Partner`.Messaging.MarketplaceAutomation]?
        @Named("createdDateTime")
        public var createdDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastUpdatedDateTime")
        public var lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            automationId: String,
            automationType: String,
            automationStatus: Amazon.`Selling Partner`.Messaging.AutomationConfiguration.AutomationStatus,
            automationDisplayName: String,
            automationSubType: String? = nil,
            currentAutomationVersion: Int64? = nil,
            latestAutomationVersion: Int64? = nil,
            marketplaceAutomations: [Amazon.`Selling Partner`.Messaging.MarketplaceAutomation]? = nil,
            createdDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUpdatedDateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.automationId = automationId
            self.automationType = automationType
            self.automationStatus = automationStatus
            self.automationDisplayName = automationDisplayName
            self.automationSubType = automationSubType
            self.currentAutomationVersion = currentAutomationVersion
            self.latestAutomationVersion = latestAutomationVersion
            self.marketplaceAutomations = marketplaceAutomations
            self.createdDateTime = createdDateTime
            self.lastUpdatedDateTime = lastUpdatedDateTime
        }
    }
}

extension Amazon.`Selling Partner`.Messaging.AutomationConfiguration.AutomationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ACTIVE": .active
            case "DEACTIVATED": .deactivated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "ACTIVE"
        case .deactivated: "DEACTIVATED"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Messaging.AutomationConfiguration {
    public enum AutomationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deactivated
        case other(String)
    }
}
