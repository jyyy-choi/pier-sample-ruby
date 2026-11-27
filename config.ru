require "json"

app = lambda do |env|
  if env["PATH_INFO"] == "/healthz"
    [200, { "content-type" => "application/json" }, [{ ok: true, ruby: RUBY_VERSION }.to_json]]
  else
    body = <<~HTML
      <!doctype html><meta charset="utf-8"><title>pier sample · ruby</title>
      <main style="font-family:system-ui;margin:3rem auto;max-width:34rem;line-height:1.7">
      <h1>pier sample · Ruby (Rack + Puma)</h1>
      <p>Ruby #{RUBY_VERSION} · bundler 로 설치하고 puma 로 실행합니다.</p>
      <p><a href="/healthz">/healthz</a></p></main>
    HTML
    [200, { "content-type" => "text/html; charset=utf-8" }, [body]]
  end
end

run app
