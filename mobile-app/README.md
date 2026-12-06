# XYZ Phlebotomist Android App (Flutter)

Role-restricted mobile app for field sample collection technicians.

## Security Isolation
- Only `PHLEBOTOMIST` role tokens are accepted.
- Backend endpoints (`/api/phlebotomist/*`) strictly return only bookings assigned to the logged-in phlebotomist and minimum required customer address/contact details.

## Running Locally (Requires Flutter SDK 3.19+)
```bash
cd mobile-app
flutter pub get
flutter run --dart-define=API_BASE_URL=http://10.0.2.2:5000/api
```
- Use `10.0.2.2` for Android Emulator connecting to `localhost:5000` on your host machine.
- Seeded demo phlebotomist account: `phleb@xyzdiagnostics.local` / `Phleb@1234`.
