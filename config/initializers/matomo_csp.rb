# frozen_string_literal: true

# Autorizza nella Content Security Policy il server Matomo indicato in MATOMO_SERVER_ADDRESS
# (script in app/views/layouts/decidim/_head_extra.html.erb): senza, il browser blocca matomo.js
Rails.application.config.after_initialize do
  host = begin
    URI.parse(ENV["MATOMO_SERVER_ADDRESS"].to_s).host
  rescue URI::InvalidURIError
    nil
  end
  next if host.blank?

  extra = Decidim.content_security_policies_extra
  %w(script-src connect-src img-src).each do |directive|
    extra[directive] = Array(extra[directive]) | [host]
  end
end
