import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EncryptionDetails: Hashable, Sendable, JSON.Coded {
        public var standard: String
        @Named("initializationVector")
        public var initializationVector: String
        public var key: String

        public init(standard: String, initializationVector: String, key: String) {
            self.standard = standard
            self.initializationVector = initializationVector
            self.key = key
        }
    }
}
