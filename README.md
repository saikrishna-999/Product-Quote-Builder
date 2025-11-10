# Product Quote Builder (Flutter)

A Flutter application for building professional product/service quotations with dynamic line items, real-time calculations, and a printable preview layout.

## Features

- Client information input (name, address, reference)
- Dynamic add/remove line items
- Per-item calculation: `((rate - discount) * quantity) + tax` (exclusive mode)
- Tax mode toggle: Exclusive vs Inclusive
- Real-time subtotal, tax total, grand total
- Responsive two-pane layout (form + preview) on wide screens
- Professional preview with DataTable


## Getting Started

### 1. Install Flutter SDK

Follow official guide: https://docs.flutter.dev/get-started/install
Ensure `flutter --version` works in your terminal.

### 2. Fetch dependencies

```powershell
flutter pub get
```

### 3. Run the app

```powershell
flutter run
```


## Project Structure

```
lib/
  main.dart
  theme.dart
  models/
    line_item.dart
    quote.dart
  utils/
    calculations.dart
  widgets/
    line_item_row.dart
    quote_preview.dart
  screens/
    quote_builder_screen.dart
```

## Calculation Logic

Exclusive Mode:

- Base = max(rate - discount, 0) \* quantity
- Tax = Base \* (taxPercent / 100)
- Total = Base + Tax

Inclusive Mode:

- Entered rate assumed tax-inclusive
- Base (pre-tax) extracted: `total / (1 + pct)`
- Tax = `total - base`


