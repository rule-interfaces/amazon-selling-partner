public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentDownload: Hashable, Sendable, JSON.Coded {
        @Named("downloadType")
        public var downloadType: String
        public var uri: String
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(downloadType: String, uri: String, expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.downloadType = downloadType
            self.uri = uri
            self.expiration = expiration
        }
    }
}
