// The generated surface follows operation references in the current spec.
// Keep the public 0.19 DTOs in a separate file so regeneration can drop the
// schemas without breaking importers. Remove after the 0.20 release line.

///|
/// Retained for clients of the 0.19 error schema through 0.20.x.
#warnings("-deprecated")
#deprecated("Use api_error for HTTP failures or the Error event for streams")
#derive(Eq, @debug.Debug)
pub(all) struct APIError {
  message : String
  type_ : String
}

///|
#warnings("-deprecated")
pub extend APIError with Eq::{equal, not_equal}

///|
#warnings("-deprecated")
pub extend APIError with @debug.Debug::{to_repr}

///|
/// Creates a legacy error value.
#warnings("-deprecated")
#deprecated("Use ApiErrorBody for HTTP or streaming errors")
pub fn APIError::new(message~ : String, type_~ : String) -> APIError {
  { message, type_, }
}

///|
#warnings("-deprecated")
pub extend APIError with ToJson::{to_json}

///|
#warnings("-deprecated")
pub impl ToJson for APIError with fn to_json(self) {
  @sdkjson.ObjBuilder::new()
  .field("message", self.message)
  .field("type", self.type_)
  .build()
}

///|
#warnings("-deprecated")
pub extend APIError with @json.FromJson::{from_json}

///|
#warnings("-deprecated")
pub impl @json.FromJson for APIError with fn from_json(value, path) {
  let obj = @sdkjson.expect_object(value, path)
  {
    message: required_field(obj, "message", path),
    type_: required_field(obj, "type", path),
  }
}

///|
/// Retained for clients of the 0.19 error schema through 0.20.x.
#warnings("-deprecated")
#deprecated("Use api_error for HTTP failures or the Error event for streams")
#derive(Eq, @debug.Debug)
pub(all) struct AuthenticationError {
  message : String
  type_ : String
}

///|
#warnings("-deprecated")
pub extend AuthenticationError with Eq::{equal, not_equal}

///|
#warnings("-deprecated")
pub extend AuthenticationError with @debug.Debug::{to_repr}

///|
/// Creates a legacy error value.
#warnings("-deprecated")
#deprecated("Use ApiErrorBody for HTTP or streaming errors")
pub fn AuthenticationError::new(
  message~ : String,
  type_~ : String,
) -> AuthenticationError {
  { message, type_, }
}

///|
#warnings("-deprecated")
pub extend AuthenticationError with ToJson::{to_json}

///|
#warnings("-deprecated")
pub impl ToJson for AuthenticationError with fn to_json(self) {
  @sdkjson.ObjBuilder::new()
  .field("message", self.message)
  .field("type", self.type_)
  .build()
}

///|
#warnings("-deprecated")
pub extend AuthenticationError with @json.FromJson::{from_json}

///|
#warnings("-deprecated")
pub impl @json.FromJson for AuthenticationError with fn from_json(value, path) {
  let obj = @sdkjson.expect_object(value, path)
  {
    message: required_field(obj, "message", path),
    type_: required_field(obj, "type", path),
  }
}

///|
/// Retained for clients of the 0.19 error schema through 0.20.x.
#warnings("-deprecated")
#deprecated("Use api_error for HTTP failures or the Error event for streams")
#derive(Eq, @debug.Debug)
pub(all) struct BillingError {
  message : String
  type_ : String
}

///|
#warnings("-deprecated")
pub extend BillingError with Eq::{equal, not_equal}

///|
#warnings("-deprecated")
pub extend BillingError with @debug.Debug::{to_repr}

///|
/// Creates a legacy error value.
#warnings("-deprecated")
#deprecated("Use ApiErrorBody for HTTP or streaming errors")
pub fn BillingError::new(message~ : String, type_~ : String) -> BillingError {
  { message, type_, }
}

///|
#warnings("-deprecated")
pub extend BillingError with ToJson::{to_json}

///|
#warnings("-deprecated")
pub impl ToJson for BillingError with fn to_json(self) {
  @sdkjson.ObjBuilder::new()
  .field("message", self.message)
  .field("type", self.type_)
  .build()
}

///|
#warnings("-deprecated")
pub extend BillingError with @json.FromJson::{from_json}

///|
#warnings("-deprecated")
pub impl @json.FromJson for BillingError with fn from_json(value, path) {
  let obj = @sdkjson.expect_object(value, path)
  {
    message: required_field(obj, "message", path),
    type_: required_field(obj, "type", path),
  }
}

///|
/// Retained for clients of the 0.19 error schema through 0.20.x.
#warnings("-deprecated")
#deprecated("Use api_error for HTTP failures or the Error event for streams")
#derive(Eq, @debug.Debug)
pub(all) struct GatewayTimeoutError {
  message : String
  type_ : String
}

///|
#warnings("-deprecated")
pub extend GatewayTimeoutError with Eq::{equal, not_equal}

///|
#warnings("-deprecated")
pub extend GatewayTimeoutError with @debug.Debug::{to_repr}

///|
/// Creates a legacy error value.
#warnings("-deprecated")
#deprecated("Use ApiErrorBody for HTTP or streaming errors")
pub fn GatewayTimeoutError::new(
  message~ : String,
  type_~ : String,
) -> GatewayTimeoutError {
  { message, type_, }
}

///|
#warnings("-deprecated")
pub extend GatewayTimeoutError with ToJson::{to_json}

///|
#warnings("-deprecated")
pub impl ToJson for GatewayTimeoutError with fn to_json(self) {
  @sdkjson.ObjBuilder::new()
  .field("message", self.message)
  .field("type", self.type_)
  .build()
}

///|
#warnings("-deprecated")
pub extend GatewayTimeoutError with @json.FromJson::{from_json}

///|
#warnings("-deprecated")
pub impl @json.FromJson for GatewayTimeoutError with fn from_json(value, path) {
  let obj = @sdkjson.expect_object(value, path)
  {
    message: required_field(obj, "message", path),
    type_: required_field(obj, "type", path),
  }
}

///|
/// Retained for clients of the 0.19 error schema through 0.20.x.
#warnings("-deprecated")
#deprecated("Use api_error for HTTP failures or the Error event for streams")
#derive(Eq, @debug.Debug)
pub(all) struct InvalidRequestError {
  message : String
  type_ : String
}

///|
#warnings("-deprecated")
pub extend InvalidRequestError with Eq::{equal, not_equal}

///|
#warnings("-deprecated")
pub extend InvalidRequestError with @debug.Debug::{to_repr}

///|
/// Creates a legacy error value.
#warnings("-deprecated")
#deprecated("Use ApiErrorBody for HTTP or streaming errors")
pub fn InvalidRequestError::new(
  message~ : String,
  type_~ : String,
) -> InvalidRequestError {
  { message, type_, }
}

///|
#warnings("-deprecated")
pub extend InvalidRequestError with ToJson::{to_json}

///|
#warnings("-deprecated")
pub impl ToJson for InvalidRequestError with fn to_json(self) {
  @sdkjson.ObjBuilder::new()
  .field("message", self.message)
  .field("type", self.type_)
  .build()
}

///|
#warnings("-deprecated")
pub extend InvalidRequestError with @json.FromJson::{from_json}

///|
#warnings("-deprecated")
pub impl @json.FromJson for InvalidRequestError with fn from_json(value, path) {
  let obj = @sdkjson.expect_object(value, path)
  {
    message: required_field(obj, "message", path),
    type_: required_field(obj, "type", path),
  }
}

///|
/// Retained for clients of the 0.19 error schema through 0.20.x.
#warnings("-deprecated")
#deprecated("Use api_error for HTTP failures or the Error event for streams")
#derive(Eq, @debug.Debug)
pub(all) struct NotFoundError {
  message : String
  type_ : String
}

///|
#warnings("-deprecated")
pub extend NotFoundError with Eq::{equal, not_equal}

///|
#warnings("-deprecated")
pub extend NotFoundError with @debug.Debug::{to_repr}

///|
/// Creates a legacy error value.
#warnings("-deprecated")
#deprecated("Use ApiErrorBody for HTTP or streaming errors")
pub fn NotFoundError::new(message~ : String, type_~ : String) -> NotFoundError {
  { message, type_, }
}

///|
#warnings("-deprecated")
pub extend NotFoundError with ToJson::{to_json}

///|
#warnings("-deprecated")
pub impl ToJson for NotFoundError with fn to_json(self) {
  @sdkjson.ObjBuilder::new()
  .field("message", self.message)
  .field("type", self.type_)
  .build()
}

///|
#warnings("-deprecated")
pub extend NotFoundError with @json.FromJson::{from_json}

///|
#warnings("-deprecated")
pub impl @json.FromJson for NotFoundError with fn from_json(value, path) {
  let obj = @sdkjson.expect_object(value, path)
  {
    message: required_field(obj, "message", path),
    type_: required_field(obj, "type", path),
  }
}

///|
/// Retained for clients of the 0.19 error schema through 0.20.x.
#warnings("-deprecated")
#deprecated("Use api_error for HTTP failures or the Error event for streams")
#derive(Eq, @debug.Debug)
pub(all) struct OverloadedError {
  message : String
  type_ : String
}

///|
#warnings("-deprecated")
pub extend OverloadedError with Eq::{equal, not_equal}

///|
#warnings("-deprecated")
pub extend OverloadedError with @debug.Debug::{to_repr}

///|
/// Creates a legacy error value.
#warnings("-deprecated")
#deprecated("Use ApiErrorBody for HTTP or streaming errors")
pub fn OverloadedError::new(
  message~ : String,
  type_~ : String,
) -> OverloadedError {
  { message, type_, }
}

///|
#warnings("-deprecated")
pub extend OverloadedError with ToJson::{to_json}

///|
#warnings("-deprecated")
pub impl ToJson for OverloadedError with fn to_json(self) {
  @sdkjson.ObjBuilder::new()
  .field("message", self.message)
  .field("type", self.type_)
  .build()
}

///|
#warnings("-deprecated")
pub extend OverloadedError with @json.FromJson::{from_json}

///|
#warnings("-deprecated")
pub impl @json.FromJson for OverloadedError with fn from_json(value, path) {
  let obj = @sdkjson.expect_object(value, path)
  {
    message: required_field(obj, "message", path),
    type_: required_field(obj, "type", path),
  }
}

///|
/// Retained for clients of the 0.19 error schema through 0.20.x.
#warnings("-deprecated")
#deprecated("Use api_error for HTTP failures or the Error event for streams")
#derive(Eq, @debug.Debug)
pub(all) struct PermissionError {
  message : String
  type_ : String
}

///|
#warnings("-deprecated")
pub extend PermissionError with Eq::{equal, not_equal}

///|
#warnings("-deprecated")
pub extend PermissionError with @debug.Debug::{to_repr}

///|
/// Creates a legacy error value.
#warnings("-deprecated")
#deprecated("Use ApiErrorBody for HTTP or streaming errors")
pub fn PermissionError::new(
  message~ : String,
  type_~ : String,
) -> PermissionError {
  { message, type_, }
}

///|
#warnings("-deprecated")
pub extend PermissionError with ToJson::{to_json}

///|
#warnings("-deprecated")
pub impl ToJson for PermissionError with fn to_json(self) {
  @sdkjson.ObjBuilder::new()
  .field("message", self.message)
  .field("type", self.type_)
  .build()
}

///|
#warnings("-deprecated")
pub extend PermissionError with @json.FromJson::{from_json}

///|
#warnings("-deprecated")
pub impl @json.FromJson for PermissionError with fn from_json(value, path) {
  let obj = @sdkjson.expect_object(value, path)
  {
    message: required_field(obj, "message", path),
    type_: required_field(obj, "type", path),
  }
}

///|
/// Retained for clients of the 0.19 error schema through 0.20.x.
#warnings("-deprecated")
#deprecated("Use api_error for HTTP failures or the Error event for streams")
#derive(Eq, @debug.Debug)
pub(all) struct RateLimitError {
  message : String
  type_ : String
}

///|
#warnings("-deprecated")
pub extend RateLimitError with Eq::{equal, not_equal}

///|
#warnings("-deprecated")
pub extend RateLimitError with @debug.Debug::{to_repr}

///|
/// Creates a legacy error value.
#warnings("-deprecated")
#deprecated("Use ApiErrorBody for HTTP or streaming errors")
pub fn RateLimitError::new(
  message~ : String,
  type_~ : String,
) -> RateLimitError {
  { message, type_, }
}

///|
#warnings("-deprecated")
pub extend RateLimitError with ToJson::{to_json}

///|
#warnings("-deprecated")
pub impl ToJson for RateLimitError with fn to_json(self) {
  @sdkjson.ObjBuilder::new()
  .field("message", self.message)
  .field("type", self.type_)
  .build()
}

///|
#warnings("-deprecated")
pub extend RateLimitError with @json.FromJson::{from_json}

///|
#warnings("-deprecated")
pub impl @json.FromJson for RateLimitError with fn from_json(value, path) {
  let obj = @sdkjson.expect_object(value, path)
  {
    message: required_field(obj, "message", path),
    type_: required_field(obj, "type", path),
  }
}

///|
/// Retained for clients of the 0.19 error schema through 0.20.x.
#warnings("-deprecated")
#deprecated("Use api_error for HTTP failures or the Error event for streams")
#derive(Eq, @debug.Debug)
#non_exhaustive
pub(all) enum ErrorResponseError {
  ApiError(APIError)
  AuthenticationError(AuthenticationError)
  BillingError(BillingError)
  InvalidRequestError(InvalidRequestError)
  NotFoundError(NotFoundError)
  OverloadedError(OverloadedError)
  PermissionError(PermissionError)
  RateLimitError(RateLimitError)
  TimeoutError(GatewayTimeoutError)
  Unknown(String, Json)
}

///|
#warnings("-deprecated")
pub extend ErrorResponseError with Eq::{equal, not_equal}

///|
#warnings("-deprecated")
pub extend ErrorResponseError with @debug.Debug::{to_repr}

///|
///
/// Encodes this tagged union as JSON.
#warnings("-deprecated")
pub extend ErrorResponseError with ToJson::{to_json}

///|
#warnings("-deprecated")
pub impl ToJson for ErrorResponseError with fn to_json(self) {
  match self {
    ErrorResponseError::ApiError(value) => @json.Json::Json(value)
    ErrorResponseError::AuthenticationError(value) => @json.Json::Json(value)
    ErrorResponseError::BillingError(value) => @json.Json::Json(value)
    ErrorResponseError::InvalidRequestError(value) => @json.Json::Json(value)
    ErrorResponseError::NotFoundError(value) => @json.Json::Json(value)
    ErrorResponseError::OverloadedError(value) => @json.Json::Json(value)
    ErrorResponseError::PermissionError(value) => @json.Json::Json(value)
    ErrorResponseError::RateLimitError(value) => @json.Json::Json(value)
    ErrorResponseError::TimeoutError(value) => @json.Json::Json(value)
    ErrorResponseError::Unknown(_, value) => value
  }
}

///|
///
/// Decodes this tagged union from JSON.
#warnings("-deprecated")
pub extend ErrorResponseError with @json.FromJson::{from_json}

///|
#warnings("-deprecated")
pub impl @json.FromJson for ErrorResponseError with fn from_json(value, path) {
  let obj = @sdkjson.expect_object(value, path)
  let tag : String = required_field(obj, "type", path)
  match tag {
    "api_error" => ErrorResponseError::ApiError(@json.from_json(value, path~))
    "authentication_error" =>
      ErrorResponseError::AuthenticationError(@json.from_json(value, path~))
    "billing_error" =>
      ErrorResponseError::BillingError(@json.from_json(value, path~))
    "invalid_request_error" =>
      ErrorResponseError::InvalidRequestError(@json.from_json(value, path~))
    "not_found_error" =>
      ErrorResponseError::NotFoundError(@json.from_json(value, path~))
    "overloaded_error" =>
      ErrorResponseError::OverloadedError(@json.from_json(value, path~))
    "permission_error" =>
      ErrorResponseError::PermissionError(@json.from_json(value, path~))
    "rate_limit_error" =>
      ErrorResponseError::RateLimitError(@json.from_json(value, path~))
    "timeout_error" =>
      ErrorResponseError::TimeoutError(@json.from_json(value, path~))
    other => ErrorResponseError::Unknown(other, value)
  }
}

///|
/// Retained for clients of the 0.19 error schema through 0.20.x.
#warnings("-deprecated")
#deprecated("Use api_error for HTTP failures or the Error event for streams")
#derive(Eq, @debug.Debug)
pub(all) struct ErrorResponse {
  error : ErrorResponseError
  request_id : String?
}

///|
#warnings("-deprecated")
pub extend ErrorResponse with Eq::{equal, not_equal}

///|
#warnings("-deprecated")
pub extend ErrorResponse with @debug.Debug::{to_repr}

///|
/// Creates a legacy error value.
#warnings("-deprecated")
#deprecated("Use ApiErrorBody for HTTP or streaming errors")
pub fn ErrorResponse::new(
  error~ : ErrorResponseError,
  request_id? : String,
) -> ErrorResponse {
  { error, request_id, }
}

///|
#warnings("-deprecated")
pub extend ErrorResponse with ToJson::{to_json}

///|
#warnings("-deprecated")
pub impl ToJson for ErrorResponse with fn to_json(self) {
  @sdkjson.ObjBuilder::new()
  .field("error", self.error)
  .presence(
    "request_id",
    nullable_presence(self.request_id.map(value => value)),
  )
  .field("type", "error")
  .build()
}

///|
#warnings("-deprecated")
pub extend ErrorResponse with @json.FromJson::{from_json}

///|
#warnings("-deprecated")
pub impl @json.FromJson for ErrorResponse with fn from_json(value, path) {
  let obj = @sdkjson.expect_object(value, path)
  {
    error: required_field(obj, "error", path),
    request_id: decode_nullable_field(obj, "request_id", path),
  }
}
