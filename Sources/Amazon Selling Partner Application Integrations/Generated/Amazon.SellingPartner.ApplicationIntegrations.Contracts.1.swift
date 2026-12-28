public import Amazon_Selling_Partner_Application_Integrations_Types
public import Coder
import Coder_Macros
public import Decimal
public import Form
import Form_Decimal
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
import JSON_Decimal
public import JSON_Macros

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deletion: Deletion.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.RequestValues.CallAsFunction
            ) async throws(Amazon.SellingPartner.ApplicationIntegrations.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.Reply.CallAsFunctionHeaders, JSON>
        }
    }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion: HTTP.Interface {}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "appIntegrations/2024-04-01/notifications/deletion"
        HTTP.Body.json(AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.RequestValues.CallAsFunction.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.Reply.CallAsFunctionHeaders>,
                HTTP.Reply.JSON<JSON.Codec>
            >,
            Amazon.SellingPartner.ApplicationIntegrations.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.Reply.CallAsFunctionHeaders.self), HTTP.Reply.JSON(JSON.coder)),
            or: Amazon.SellingPartner.ApplicationIntegrations.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion {
    public enum RequestValues {}
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        @Named("templateId")
        public var templateId: String
        @Named("deletionReason")
        public var deletionReason: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.RequestValues.CallAsFunction.DeletionReason

        public init(templateId: String, deletionReason: AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.RequestValues.CallAsFunction.DeletionReason) {
            self.templateId = templateId
            self.deletionReason = deletionReason
        }
    }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion {
    public enum Reply {}
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.Reply {
    public struct CallAsFunctionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.RequestValues.CallAsFunction.DeletionReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCORRECT_CONTENT": .incorrectContent
            case "INCORRECT_RECIPIENT": .incorrectRecipient
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .incorrectContent: "INCORRECT_CONTENT"
        case .incorrectRecipient: "INCORRECT_RECIPIENT"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.RequestValues.CallAsFunction {
    public enum DeletionReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incorrectContent
        case incorrectRecipient
        case other(String)
    }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.Reply.CallAsFunctionHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerApplicationIntegrationsContracts.API.Notifications.Deletion.Reply.CallAsFunctionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("x-amzn-RateLimit-Limit")
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        @Named("x-amzn-RequestId")
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}
