import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureSettings: Hashable, Sendable, JSON.Coded {
        @Named("featureName")
        public var featureName: String?
        @Named("featureFulfillmentPolicy")
        public var featureFulfillmentPolicy: Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings.FeatureFulfillmentPolicy?

        public init(featureName: String? = nil, featureFulfillmentPolicy: Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings.FeatureFulfillmentPolicy? = nil) {
            self.featureName = featureName
            self.featureFulfillmentPolicy = featureFulfillmentPolicy
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings.FeatureFulfillmentPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Required": .required
            case "NotRequired": .notRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .required: "Required"
        case .notRequired: "NotRequired"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020.FeatureSettings {
    public enum FeatureFulfillmentPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case required
        case notRequired
        case other(String)
    }
}
