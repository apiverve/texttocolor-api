# Text to Color API - Ruby Gem

Text to Color converts color names and descriptive color text into hexadecimal color codes. CSS names, hex/rgb()/hsl() values and about 900 everyday color names such as burgundy, charcoal or navy blue resolve to their real color; other text is hashed to a stable color. Paid plans add RGB, HSL, and CMYK formats.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_texttocolor'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_texttocolor
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_texttocolor'

# Initialize the client
client = APIVerve::Texttocolor::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({ color: "turquoise" })

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ color: "turquoise" })
  puts response["data"]
rescue APIVerve::Texttocolor::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Texttocolor::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Texttocolor::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
```

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "color": "turquoise",
    "hex": "#40e0d0",
    "rgb": "64, 224, 208",
    "hsl": "174, 72, 56",
    "cmyk": "71, 0, 7, 12",
    "ansi16": 96,
    "matchType": "keyword",
    "channels": {
      "rgbChannels": 3,
      "cmykChannels": 4,
      "ansiChannels": 1,
      "hexChannels": 1,
      "hslChannels": 3
    }
  }
}
```

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/texttocolor?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/texttocolor?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/texttocolor?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
