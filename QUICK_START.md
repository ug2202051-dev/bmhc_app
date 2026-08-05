# BHCMA Quick Start Guide

## 🚀 Running the Application

### Step 1: Setup
```bash
cd "d:\5th semester\Software\TEST\bmhc_app"
flutter pub get
```

### Step 2: Run
```bash
flutter run
```

The app will launch on your default emulator/device.

---

## 🔐 Demo Login

**Email**: `sanaul@example.com`  
**Password**: `password123`

---

## 📱 Main Flow

### 1. **Splash Screen**
- Displays BHCMA logo
- Shows tagline: "Smart Healthcare for Bangladesh"
- Auto-transitions to login after 3 seconds

### 2. **Login/Registration**
- **Login**: Enter email and password
- **Sign Up**: Click "Sign Up" → Fill registration form
  - Full Name: Any name
  - Email: Valid email format
  - Phone: 10+ digits
  - Password: Min 6 characters
  - Confirm Password: Must match

### 3. **Dashboard**
- Welcome message with your name
- Quick statistics
- "Schedule Now" button for new appointment
- Featured hospitals list
- Logout option in top-right menu

### 4. **Booking Process**
1. **Hospital Selection**
   - Choose from 8 divisional hospitals
   - See hospital details and location
   - Tap to select

2. **Department Selection**
   - View departments in selected hospital
   - Tap to select department

3. **Doctor Selection**
   - View available doctors
   - See capacity (e.g., 12/20 patients)
   - Green = Available, Red = Full
   - Tap to select

4. **Date & Time Selection**
   - Scroll through dates (next 30 days available)
   - Select your preferred date
   - Choose from available time slots
   - Confirm appointment

5. **Confirmation**
   - View appointment details
   - Receive serial number
   - See important notes
   - Option to book another or return to dashboard

---

## 🏥 Available Data

### Hospitals (8)
1. Dhaka Medical College Hospital (Dhaka)
2. Chittagong Medical College Hospital (Chattagram)
3. Khulna Medical College Hospital (Khulna)
4. Rajshahi Medical College Hospital (Rajshahi)
5. Sylhet Medical College Hospital (Syllet)
6. Barisal Medical College Hospital (Barisal)
7. Rangpur Medical College Hospital (Rangpur)
8. Mymensingh Medical College Hospital (Mymensingh)

### Departments
- Cardiology
- Neurology
- Orthopedics
- Pediatrics
- General Surgery

### Sample Doctors
- Dr. Ahmed Khan (Cardiology)
- Dr. Fatima Begum (Neurology)
- Dr. Rahman Hassan (Orthopedics)
- Dr. Sharifa Islam (Cardiology)
- Dr. Karim Uddin (Pediatrics)

---

## 🎯 Features to Try

✅ **Register a new account** with your own details  
✅ **Login** with registered credentials  
✅ **Browse all 8 hospitals** with details  
✅ **Navigate through departments** by hospital  
✅ **View doctor availability** and capacity  
✅ **Book appointments** with date & time selection  
✅ **Get serial numbers** automatically  
✅ **View appointment confirmation** with all details  
✅ **Logout** from dashboard menu  

---

## 📋 Test Scenarios

### Scenario 1: Complete Booking
1. Login with demo credentials
2. Tap "Schedule Now"
3. Select "Dhaka Medical College Hospital"
4. Select "Cardiology"
5. Select "Dr. Ahmed Khan"
6. Choose a date
7. Choose a time slot
8. Confirm appointment
9. View serial number

### Scenario 2: New User Registration
1. Tap "Sign Up"
2. Enter your details:
   - Name: Test User
   - Email: testuser@example.com
   - Phone: 01700000001
   - Password: Test123
   - Confirm: Test123
3. Login with new account
4. Proceed with booking

### Scenario 3: Multiple Bookings
1. After confirmation, tap "Book Another Appointment"
2. Select different hospital/doctor
3. Get another serial number

---

## ⚙️ Customization

### Change Demo Credentials
Edit `lib/services/data_service.dart`:
```dart
Patient(
  id: '1',
  name: 'Your Name',
  email: 'youremail@example.com',
  phone: '01700000001',
  password: 'yourpassword',
),
```

### Add More Doctors
Edit `lib/services/data_service.dart` → `doctors` list

### Modify Colors
Edit `lib/main.dart` → `ThemeData` → `colorScheme` colors

---

## 🔧 Troubleshooting

### App won't run?
```bash
flutter clean
flutter pub get
flutter run
```

### Emulator issues?
```bash
flutter emulators
flutter emulators launch <emulator-id>
flutter run
```

### Hot Reload not working?
- Press `R` in terminal
- Or run `flutter run`

---

## 📚 Important Files

- `lib/main.dart` - App configuration & theme
- `lib/models/models.dart` - Data structures
- `lib/services/data_service.dart` - Mock data
- `lib/providers/auth_provider.dart` - Login/Register logic
- `lib/providers/app_provider.dart` - Booking logic
- `lib/screens/` - All UI screens

---

## 🎨 UI Color Codes

- **Primary Blue**: #1E88E5
- **Secondary Green**: #43A047
- **Dark Blue**: #1565C0
- **Dark Green**: #2E7D32
- **Error Red**: #D32F2F

---

## ✅ Checklist

- [x] Splash screen with animation
- [x] Login with validation
- [x] Registration with validation
- [x] Dashboard with statistics
- [x] Hospital selection (8 hospitals)
- [x] Department selection
- [x] Doctor selection with availability
- [x] Date picker (30 days)
- [x] Time slot selection
- [x] Serial number generation
- [x] Appointment confirmation
- [x] State management (Provider)
- [x] Error handling
- [x] Responsive design
- [x] Professional UI/UX

---

## 📞 Support

For issues or questions:
1. Check the error message
2. Ensure all dependencies are installed
3. Try `flutter clean` and `flutter pub get`
4. Refer to IMPLEMENTATION_GUIDE.md for detailed info

---

**Happy Booking! 🏥**
