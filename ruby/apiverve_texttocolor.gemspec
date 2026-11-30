# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_texttocolor"
  spec.version       = "1.2.7"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "Text to Color API - Ruby Client"
  spec.description   = "Text to Color converts color names and descriptive color text into hexadecimal color codes. CSS names, hex/rgb()/hsl() values and about 900 everyday color names such as burgundy, charcoal or navy blue resolve to their real color; other text is hashed to a stable color. Paid plans add RGB, HSL, and CMYK formats."
  spec.homepage      = "https://apiverve.com/marketplace/texttocolor?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/texttocolor-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/texttocolor"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
