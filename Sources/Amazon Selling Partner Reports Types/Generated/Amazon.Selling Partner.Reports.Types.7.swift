import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Reports {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportDocument: Hashable, Sendable, JSON.Coded {
        @Named("reportDocumentId")
        public var reportDocumentId: String
        public var url: String
        @Named("compressionAlgorithm")
        public var compressionAlgorithm: String?

        public init(reportDocumentId: String, url: String, compressionAlgorithm: String? = nil) {
            self.reportDocumentId = reportDocumentId
            self.url = url
            self.compressionAlgorithm = compressionAlgorithm
        }
    }
}
