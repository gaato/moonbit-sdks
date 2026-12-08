///|
test "transport effects retain identity instead of becoming SDK values" {
  @driver.run_sync(() => {
    let original = @http.TransportError(
      kind=Network,
      phase=Head,
      detail="reset",
    )
    let api = @anthropic.Anthropic::new(
      api_key="test",
      @client.from_fn((_, _) => raise original),
      @mock.FakeClock::new(),
      retry=@client.RetryPolicy::none(),
    )
    try {
      ignore(api.list_models())
      fail("transport failure became a value")
    } catch {
      @http.TransportError(..) as actual =>
        assert_true(physical_equal(original, actual))
      error => raise error
    }
  })
}

///|
test "validation is a value and callback decode exceptions remain effects" {
  @driver.run_sync(() => {
    let backend = @testing.BackendStub::new().expect(
      _ => true,
      @testing.Canned::bytes(200, body=b"data: {\"type\":\"message_stop\"}\n\n"),
    )
    let api = @anthropic.Anthropic::new(
      api_key="test",
      backend,
      @mock.FakeClock::new(),
    )
    assert_true(
      api.create_message(
        @anthropic.MessageRequest::new(model="m", max_tokens=8, messages=[], extra={
          "model": "collision",
        }),
      )
      is Err(@anthropic.Validation(_)),
    )
    assert_eq(backend.sent().length(), 0)
    let original = CallerFailure("raised by the caller")
    try {
      ignore(
        api.stream_message(
          @anthropic.MessageRequest::new(model="m", max_tokens=8, messages=[]),
          _ => raise original,
        ),
      )
      fail("callback exception became a value")
    } catch {
      CallerFailure(_) as actual =>
        assert_true(physical_equal(original, actual))
      error => raise error
    }
    assert_eq(backend.sent().length(), 1)
    backend.verify()
  })
}

///|
/// An error of the test's own, so the identity check does not depend on the
/// representation of another package's error type.
suberror CallerFailure {
  CallerFailure(String)
}
