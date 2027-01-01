import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SellerInputDefinition: Hashable, Sendable, JSON.Coded {
        @Named("IsRequired")
        public var isRequired: Bool
        @Named("DataType")
        public var dataType: String
        @Named("Constraints")
        public var constraints: [Amazon.`Selling Partner`.MerchantFulfillment.Constraint]
        @Named("InputDisplayText")
        public var inputDisplayText: String
        @Named("StoredValue")
        public var storedValue: Amazon.`Selling Partner`.MerchantFulfillment.AdditionalSellerInput
        @Named("InputTarget")
        public var inputTarget: Amazon.`Selling Partner`.MerchantFulfillment.SellerInputDefinition.InputTarget?
        @Named("RestrictedSetValues")
        public var restrictedSetValues: [String]?

        public init(
            isRequired: Bool,
            dataType: String,
            constraints: [Amazon.`Selling Partner`.MerchantFulfillment.Constraint],
            inputDisplayText: String,
            storedValue: Amazon.`Selling Partner`.MerchantFulfillment.AdditionalSellerInput,
            inputTarget: Amazon.`Selling Partner`.MerchantFulfillment.SellerInputDefinition.InputTarget? = nil,
            restrictedSetValues: [String]? = nil
        ) {
            self.isRequired = isRequired
            self.dataType = dataType
            self.constraints = constraints
            self.inputDisplayText = inputDisplayText
            self.storedValue = storedValue
            self.inputTarget = inputTarget
            self.restrictedSetValues = restrictedSetValues
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.SellerInputDefinition.InputTarget {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SHIPMENT_LEVEL": .shipmentLevel
            case "ITEM_LEVEL": .itemLevel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shipmentLevel: "SHIPMENT_LEVEL"
        case .itemLevel: "ITEM_LEVEL"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.SellerInputDefinition {
    public enum InputTarget: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shipmentLevel
        case itemLevel
        case other(String)
    }
}
