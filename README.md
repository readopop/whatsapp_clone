# WhatsApp Chat UI Clone

A Flutter UI recreation of the supplied WhatsApp chat screenshot.

## Included screen

- Dark WhatsApp-style app bar for **Baby Anty**
- Date pill: **16 July 2024**
- Encryption information notices
- Deleted-message bubble with timestamp **1:59 pm**
- Bottom message composer and green microphone button

> The weekday label is kept as shown in the reference screenshot (**Wednesday**), although 16 July 2024 was a Tuesday.

## Run

Create a Flutter project, then copy this repository's `lib/main.dart` into its `lib/main.dart` file:

```bash
flutter create whatsapp_clone
cd whatsapp_clone
# Replace lib/main.dart with this repository's lib/main.dart
flutter run
```

This is a static UI replica. The header icons, composer, and microphone are visual only; messaging, calls, and attachments are not implemented.
