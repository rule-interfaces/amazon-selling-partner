import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Messaging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TriggerConditions: Hashable, Sendable, JSON.Coded {
        @Named("asinList")
        public var asinList: [String]
        @Named("buyerContactTopics")
        public var buyerContactTopics: [Amazon.`Selling Partner`.Messaging.TriggerConditions.BuyerContactTopics]
        @Named("buyerContactType")
        public var buyerContactType: Amazon.`Selling Partner`.Messaging.TriggerConditions.BuyerContactType

        public init(
            asinList: [String],
            buyerContactTopics: [Amazon.`Selling Partner`.Messaging.TriggerConditions.BuyerContactTopics],
            buyerContactType: Amazon.`Selling Partner`.Messaging.TriggerConditions.BuyerContactType
        ) {
            self.asinList = asinList
            self.buyerContactTopics = buyerContactTopics
            self.buyerContactType = buyerContactType
        }
    }
}

extension Amazon.`Selling Partner`.Messaging.TriggerConditions.BuyerContactTopics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRODUCT_DETAILS": .productDetails
            case "WARRANTY": .warranty
            case "PRICING": .pricing
            case "SHIPPING": .shipping
            case "TROUBLESHOOTING": .troubleshooting
            case "WHERES_MY_STUFF": .wheresMyStuff
            case "RETURN_POLICY": .returnPolicy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .productDetails: "PRODUCT_DETAILS"
        case .warranty: "WARRANTY"
        case .pricing: "PRICING"
        case .shipping: "SHIPPING"
        case .troubleshooting: "TROUBLESHOOTING"
        case .wheresMyStuff: "WHERES_MY_STUFF"
        case .returnPolicy: "RETURN_POLICY"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Messaging.TriggerConditions.BuyerContactType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRE_ORDER": .preOrder
            case "POST_ORDER": .postOrder
            case "ANY": .any
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preOrder: "PRE_ORDER"
        case .postOrder: "POST_ORDER"
        case .any: "ANY"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.Messaging.TriggerConditions {
    public enum BuyerContactTopics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case productDetails
        case warranty
        case pricing
        case shipping
        case troubleshooting
        case wheresMyStuff
        case returnPolicy
        case other(String)
    }
}

extension Amazon.`Selling Partner`.Messaging.TriggerConditions {
    public enum BuyerContactType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preOrder
        case postOrder
        case any
        case other(String)
    }
}
