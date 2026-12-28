#if HTTPClient
    import HTTP
    import HTTP_Client
    import OAuth

    extension OAuth.Credential {
        nonisolated func kept() async throws(HTTP.Client.Error) -> OAuth.Token? {
            do throws(OAuth.Error) {
                return try await token()
            } catch {
                switch error {
                case .refused, .ended: return nil
                case .client(let error): throw error
                default: throw .unreachable
                }
            }
        }
    }
#endif
