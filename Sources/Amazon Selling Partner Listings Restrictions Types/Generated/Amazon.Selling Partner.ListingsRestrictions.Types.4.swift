public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Amazon.`Selling Partner`.ListingsRestrictions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Link: Hashable, Sendable, JSON.Coded {
        public var resource: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var verb: String
        public var title: String?
        public var type: String?

        public init(resource: Coder::Coder.Text<IETF.RFC.`3986`.URI>, verb: String, title: String? = nil, type: String? = nil) {
            self.resource = resource
            self.verb = verb
            self.title = title
            self.type = type
        }
    }
}
