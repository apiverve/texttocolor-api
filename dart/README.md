# Text to Color API - Dart/Flutter Client

Text to Color converts color names and descriptive color text into hexadecimal color codes. CSS names, hex/rgb()/hsl() values and about 900 everyday color names such as burgundy, charcoal or navy blue resolve to their real color; other text is hashed to a stable color. Paid plans add RGB, HSL, and CMYK formats.

[![pub package](https://img.shields.io/pub/v/apiverve_texttocolor.svg)](https://pub.dev/packages/apiverve_texttocolor)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Text to Color API](https://apiverve.com/marketplace/texttocolor?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_texttocolor: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_texttocolor/apiverve_texttocolor.dart';

void main() async {
  final client = TexttocolorClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'color': 'turquoise'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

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

## API Reference

- **API Home:** [Text to Color API](https://apiverve.com/marketplace/texttocolor?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/texttocolor](https://docs.apiverve.com/ref/texttocolor?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
