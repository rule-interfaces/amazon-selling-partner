import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedAsset: Hashable, Sendable, JSON.Coded {
        @Named("assetType")
        public var assetType: String?
        @Named("assetName")
        public var assetName: String?
        @Named("additionalAttributes")
        public var additionalAttributes: [String: String]?

        public init(assetType: String? = nil, assetName: String? = nil, additionalAttributes: [String: String]? = nil) {
            self.assetType = assetType
            self.assetName = assetName
            self.additionalAttributes = additionalAttributes
        }
    }
}
