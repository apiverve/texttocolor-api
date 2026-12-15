# Text to Color API - PHP Package

Text to Color converts color names and descriptive color text into hexadecimal color codes. CSS names, hex/rgb()/hsl() values and about 900 everyday color names such as burgundy, charcoal or navy blue resolve to their real color; other text is hashed to a stable color. Paid plans add RGB, HSL, and CMYK formats.

## Installation

Install via Composer:

```bash
composer require apiverve/texttocolor
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Texttocolor\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute(['color' => 'turquoise']);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Texttocolor\Client;
use APIVerve\Texttocolor\Exceptions\APIException;
use APIVerve\Texttocolor\Exceptions\ValidationException;

try {
    $response = $client->execute(['color' => 'turquoise']);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/texttocolor?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/texttocolor?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/texttocolor?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
