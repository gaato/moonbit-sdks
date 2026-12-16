///|
/// The 0.19 schema remains callable through 0.20.x even when the selected
/// operations no longer refer to these error responses.
#warnings("-deprecated")
test "the previous error constructors and open union still round trip" {
  let payloads : Array[@gen.ErrorResponseError] = [
    ApiError(@gen.APIError::new(message="detail", type_="api_error")),
    AuthenticationError(
      @gen.AuthenticationError::new(
        message="detail",
        type_="authentication_error",
      ),
    ),
    BillingError(
      @gen.BillingError::new(message="detail", type_="billing_error"),
    ),
    InvalidRequestError(
      @gen.InvalidRequestError::new(
        message="detail",
        type_="invalid_request_error",
      ),
    ),
    NotFoundError(
      @gen.NotFoundError::new(message="detail", type_="not_found_error"),
    ),
    OverloadedError(
      @gen.OverloadedError::new(message="detail", type_="overloaded_error"),
    ),
    PermissionError(
      @gen.PermissionError::new(message="detail", type_="permission_error"),
    ),
    RateLimitError(
      @gen.RateLimitError::new(message="detail", type_="rate_limit_error"),
    ),
    TimeoutError(
      @gen.GatewayTimeoutError::new(message="detail", type_="timeout_error"),
    ),
    Unknown("future", { "type": "future", "extra": 2 }),
  ]
  for payload in payloads {
    let response = @gen.ErrorResponse::new(error=payload, request_id="request")
    let decoded : @gen.ErrorResponse = @json.from_json(response.to_json())
    assert_true(decoded == response)
  }
  let missing_id = @gen.ErrorResponse::new(error=payloads[0])
  let decoded : @gen.ErrorResponse = @json.from_json(missing_id.to_json())
  assert_true(decoded.request_id is None)
}
