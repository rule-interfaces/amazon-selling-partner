#if HTTPClient
    public import Amazon_Selling_Partner
    public import Amazon_Login_HTTP_Client

    extension Amazon.SellingPartner {
        public typealias Stage = Amazon.Login.Stage
    }
#endif
