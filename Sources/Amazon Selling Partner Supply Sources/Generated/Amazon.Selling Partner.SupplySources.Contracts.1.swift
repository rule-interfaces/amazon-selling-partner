public import Amazon_Selling_Partner_Supply_Sources_Types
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

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func update(
                supplySourceId: String,
                _ request: AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Request.Update
            ) async throws(Amazon.`Selling Partner`.SupplySources.Failure)
                -> HTTP.Reply.Message<AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Reply.UpdateHeaders, Amazon.`Selling Partner`.SupplySources.ErrorList>
        }
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status: HTTP.Interface {}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "supplySources/2020-07-01/supplySources"
        \.supplySourceId
        "status"
        HTTP.Body.json(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Request.Update.self)
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Reply.UpdateHeaders>,
                HTTP.Reply.JSON<Amazon.`Selling Partner`.SupplySources.ErrorList.Codec>
            >,
            Amazon.`Selling Partner`.SupplySources.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(
                HTTP.Header.reply(AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Reply.UpdateHeaders.self),
                HTTP.Reply.JSON(Amazon.`Selling Partner`.SupplySources.ErrorList.coder)
            ),
            or: Amazon.`Selling Partner`.SupplySources.Failure.refusal
        )
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status {
    public enum Request {}
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var status: AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Request.Update.Status?

        public init(status: AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Request.Update.Status? = nil) {
            self.status = status
        }
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status {
    public enum Reply {}
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Reply {
    public struct UpdateHeaders: Hashable, HTTP.Header.Record {
        public var xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>?
        public var xAmznRequestId: String?

        public init(xAmznRateLimitLimit: Coder::Coder.Text<Decimal::Decimal.Format128>? = nil, xAmznRequestId: String? = nil) {
            self.xAmznRateLimitLimit = xAmznRateLimitLimit
            self.xAmznRequestId = xAmznRequestId
        }
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .inactive: "Inactive"
        case .other(let value): value
        }
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Reply.UpdateHeaders {
    public static var names: [String] { ["x-amzn-RateLimit-Limit", "x-amzn-RequestId"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(xAmznRateLimitLimit: values.xAmznRateLimitLimit, xAmznRequestId: values.xAmznRequestId)
    }

    public var values: Values { .init(xAmznRateLimitLimit: xAmznRateLimitLimit, xAmznRequestId: xAmznRequestId) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension AmazonSellingPartnerSupplySourcesContracts.API.SupplySources.Status.Reply.UpdateHeaders {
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
