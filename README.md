# delivery-flutter

Flutter client that talks to the existing NestJS backend (delivery-app-backend).

Features (initial slice):
- Login / Register (JWT)
- Orders list + details
- Place/Update bid
- Update order status
- Basic wallet view (balance, escrow)
- Realtime refresh via Socket.IO

## Setup

1) Install Flutter (3.24+)
2) Update API base in `lib/config.dart` or via env-like `--dart-define=API_BASE=http://10.0.2.2:3000`
3) Get packages:
   flutter pub get
4) Run:
   flutter run -d chrome   # or emulator/device

For Android emulator use 10.0.2.2 for localhost; for iOS Simulator use 127.0.0.1.

