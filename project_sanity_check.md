Let's do a full sanity check before touching any code.

---

## Sanity Check List

### Check 1: Verify Project Structure
```bash
cd ~/Study/COMP_6910_Mobile_App_Summer_2026/assignment_2_pet_supplies
find . -not -path '*/\.*' -not -path '*/build/*' | head -40
```

---

### Check 2: Verify Flutter & Dart Versions
```bash
flutter --version
dart --version
```

---

### Check 3: Flutter Doctor
```bash
flutter doctor
```
All should be `[✓]`

---

### Check 4: Get Dependencies
```bash
flutter pub get
```

---

### Check 5: Analyze Code (check for errors in default code)
```bash
flutter analyze
```
Should say `No issues found!`

---

### Check 6: Run Default App
```bash
flutter run
```
The default Flutter counter app should launch on your emulator/simulator. If it runs → your setup is 100% ready.

- Press `r` → hot reload
- Press `R` → hot restart
- Press `q` → quit

---

### Check 7: Run Default Tests
```bash
flutter test
```
Should say `All tests passed!`

---

## What We're Confirming

| Check | What It Confirms |
|---|---|
| Project structure | Flutter project created correctly |
| flutter --version | SDK is correct version |
| flutter doctor | All tools connected |
| flutter pub get | Dependencies resolve cleanly |
| flutter analyze | No syntax errors |
| flutter run | App launches on device |
| flutter test | Test framework works |

---

Run all 7 checks and paste the outputs here — once everything is green we'll replace `main.dart` with the Pet Supplies app!