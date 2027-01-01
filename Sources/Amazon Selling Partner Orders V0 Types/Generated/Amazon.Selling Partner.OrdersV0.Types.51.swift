import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegulatedInformationField: Hashable, Sendable, JSON.Coded {
        @Named("FieldId")
        public var fieldId: String
        @Named("FieldLabel")
        public var fieldLabel: String
        @Named("FieldType")
        public var fieldType: Amazon.`Selling Partner`.OrdersV0.RegulatedInformationField.FieldType
        @Named("FieldValue")
        public var fieldValue: String

        public init(fieldId: String, fieldLabel: String, fieldType: Amazon.`Selling Partner`.OrdersV0.RegulatedInformationField.FieldType, fieldValue: String) {
            self.fieldId = fieldId
            self.fieldLabel = fieldLabel
            self.fieldType = fieldType
            self.fieldValue = fieldValue
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.RegulatedInformationField.FieldType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Text": .text
            case "FileAttachment": .fileAttachment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "Text"
        case .fileAttachment: "FileAttachment"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.OrdersV0.RegulatedInformationField {
    public enum FieldType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case fileAttachment
        case other(String)
    }
}
