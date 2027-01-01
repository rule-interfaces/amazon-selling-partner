import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MessagingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachment: Hashable, Sendable, JSON.Coded {
        @Named("uploadDestinationId")
        public var uploadDestinationId: String
        @Named("fileName")
        public var fileName: String

        public init(uploadDestinationId: String, fileName: String) {
            self.uploadDestinationId = uploadDestinationId
            self.fileName = fileName
        }
    }
}
