public import Amazon
import Byte
public import Coder
import Decimal
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Amazon.SellingPartner.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Amazon.SellingPartner.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Amazon.SellingPartner.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Amazon.SellingPartner.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        let reasons = input.content.map(Self.reasons) ?? []
        input.content = nil
        return .refused(
            input.status,
            reasons: reasons,
            limit: input.headers[Amazon.SellingPartner.limit].first.map(Self.limit),
            request: input.headers[Amazon.SellingPartner.request].first?.text
        )
    }

    public func serialize(_ output: Amazon.SellingPartner.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let reasons, let limit, let request) = output else { throw .unprintable }
        var headers: [IETF.RFC.`9110`.Field] = []
        var text: [UInt8] = []
        do {
            if let limit { headers.append(.init(name: Amazon.SellingPartner.limit, value: try .init(limit.text))) }
            if let request { headers.append(.init(name: Amazon.SellingPartner.request, value: try .init(request))) }
            if !reasons.isEmpty { try Amazon.SellingPartner.Failure.Reasons.coder.serialize(.init(errors: reasons), into: &text) }
        } catch {
            throw .unprintable
        }
        buffer.status = status
        for header in headers { buffer.headers.append(header) }
        buffer.content = text.isEmpty ? nil : text.map(Byte.init(bitPattern:))
    }

    private static func limit(_ field: IETF.RFC.`9110`.Field.Value) -> Coder.Text<Decimal.Format128> {
        Coder.Text(field.text) { text throws(Decimal.Error) in try Decimal.Format128.text(text.utf8Span.span) }
    }

    private static func reasons(_ content: [Byte]) -> [Amazon.SellingPartner.Failure.Reason] {
        do throws(JSON.Error) {
            return try Amazon.SellingPartner.Failure.Reasons.coder.parse(content.span).errors ?? []
        } catch {
            return []
        }
    }
}

extension Amazon.SellingPartner.Failure.Refusal: Swift.Equatable {}
extension Amazon.SellingPartner.Failure.Refusal: Swift.Hashable {}
