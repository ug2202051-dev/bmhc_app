# BHCMA - Bangladesh Healthcare Centralized Mobile Application

A Flutter-based mobile application for centralizing healthcare appointment management across 8 divisional hospitals in Bangladesh.

## 📋 Project Overview

BHCMA is a comprehensive healthcare solution that improves hospital management and patient experience by providing:

- **Centralized Appointment System**: Book appointments across 8 divisional hospitals
- **Automatic Serial Number Generation**: Reduce overcrowding with organized queuing
- **Doctor Workload Management**: Limit patients per doctor for better service quality
- **Real-time Appointment Tracking**: Monitor appointment status anytime
- **User-friendly Interface**: Clean, intuitive design following modern UI/UX principles

## 🏥 Divisional Hospitals

The application connects 8 major divisional hospitals:

1. **Dhaka Medical College Hospital** - Dhaka
2. **Chittagong Medical College Hospital** - Chattagram
3. **Khulna Medical College Hospital** - Khulna
4. **Rajshahi Medical College Hospital** - Rajshahi
5. **Sylhet Medical College Hospital** - Syllet
6. **Barisal Medical College Hospital** - Barisal
7. **Rangpur Medical College Hospital** - Rangpur
8. **Mymensingh Medical College Hospital** - Mymensingh

## 🎨 Features Implemented

### ✅ User Authentication
- User registration with email validation
- Secure login system
- Password strength validation
- Session management

### ✅ Hospital Management
- Browse all 8 divisional hospitals
- Hospital details with contact information
- Easy hospital selection

### ✅ Department & Doctor Selection
- Department filtering by hospital
- Doctor information display
- Doctor availability status
- Patient capacity tracking

### ✅ Appointment Booking
- Date selection (next 30 days available)
- Time slot selection
- Real-time booking confirmation
- Automatic serial number generation

### ✅ Appointment Tracking
- Serial number display
- Appointment status monitoring
- Detailed appointment information
- Booking confirmation

### ✅ UI/UX Design
- Blue & Green color theme
- Modern, responsive layout
- Material Design principles
- Smooth navigation flow

## 🛠 Technology Stack

### Frontend
- **Flutter 3.x** (Dart)
- **Provider** - State Management
- **Material Design 3** - UI Components

### Architecture
- **MVVM Pattern** with Providers
- **Separation of Concerns** - Models, Services, Providers, Screens
- **Mock Data Service** - For demonstration (Ready for API integration)

## 📁 Project Structure

```
lib/
├── main.dart                          # App entry point with theme setup
├── models/
│   └── models.dart                   # Data models (Patient, Hospital, Doctor, etc.)
├── services/
│   └── data_service.dart             # Mock data service with 8 hospitals
├── providers/
│   ├── auth_provider.dart            # Authentication state management
│   └── app_provider.dart             # App-wide state management
└── screens/
    ├── splash_screen.dart            # Loading screen
    ├── login_screen.dart             # Login & Registration
    ├── dashboard_screen.dart         # Main dashboard
    ├── hospital_selection_screen.dart# Hospital selection
    ├── department_screen.dart        # Department selection
    ├── doctor_selection_screen.dart  # Doctor selection
    ├── booking_screen.dart           # Appointment booking
    └── status_screen.dart            # Confirmation & tracking
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.11.3 or higher
- Dart SDK (comes with Flutter)
- Android Studio / Xcode (for emulators)
- Visual Studio Code or Android Studio

### Installation

1. **Clone the repository**
   ```bash
   cd d:\5th semester\Software\TEST\bmhc_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

4. **Build for release** (optional)
   ```bash
   flutter build apk          # Android
   flutter build ios          # iOS
   ```

## 🔐 Demo Credentials

For testing the application:
- **Email**: `sanaul@example.com`
- **Password**: `password123`

## 📝 Usage Guide

### Registration
1. Tap "Sign Up" on the login screen
2. Enter your details (Name, Email, Phone, Password)
3. Confirm password and register
4. Login with your credentials

### Booking an Appointment
1. Dashboard → "Schedule Now" button
2. Select a hospital from 8 divisional hospitals
3. Choose a department (6+ specializations available)
4. Pick a doctor (125+ doctors available)
5. Select date (Next 30 days)
6. Select time slot (Multiple slots per day)
7. Confirm appointment
8. Receive serial number and confirmation

### Tracking Appointments
1. Visit Dashboard
2. Check appointment status
3. View serial number and details
4. Arrive 15 minutes early with serial number

## 🌟 Key Achievements

✅ Complete Flutter frontend implementation
✅ State management with Provider pattern
✅ Mock data for 8 hospitals with departments & doctors
✅ Real serial number generation
✅ Form validation and error handling
✅ Modern, responsive UI design
✅ Smooth navigation and user flow
✅ Demo credentials for testing

## 🔄 Data Flow

```
Login/Register
     ↓
Dashboard (View Hospitals & Services)
     ↓
Select Hospital
     ↓
Select Department
     ↓
Select Doctor
     ↓
Select Date & Time
     ↓
Confirm Appointment
     ↓
Receive Serial Number & Confirmation
```

## 🔐 Security Features

- Email format validation
- Password strength requirements (min 6 characters)
- Password confirmation matching
- Input sanitization
- Secure credential handling

## 📊 Data Models

### Patient
- ID, Name, Email, Phone, Password

### Hospital
- ID, Name, Division, Address, Phone Contact

### Department
- ID, Name, Hospital Reference

### Doctor
- ID, Name, Specialization, Hospital, Department
- Max Patients, Current Patients, Available Slots

### Appointment
- ID, Patient, Doctor, Hospital, Date, Time
- Serial Number, Status, Timestamp

## 🎯 Future Enhancements

1. **Backend Integration**
   - Django REST API integration
   - MySQL database
   - Real  authentication
   - API endpoints for hospitals, doctors, appointments

2. **Advanced Features**
   - Push notifications for appointment reminders
   - AI-based doctor recommendations
   - Multi-language support (Bengali & English)
   - Payment gateway integration
   - Email/SMS confirmations

3. **User Experience**
   - Appointment history & analytics
   - Doctor ratings & reviews
   - Search and filtering
   - Appointment rescheduling
   - Cancellation functionality

4. **Admin Features**
   - Doctor workload management
   - Hospital management console
   - Analytics and reporting
   - Appointment statistics

## 📞 Support

For technical support or inquiries:
- Project: BHCMA (Bangladesh Healthcare Centralized Mobile Application)
- Course: CCE-310 Software Development Project-I
- Institution: Faculty of Computer Science and Engineering

## 📄 License

This project is developed as part of academic coursework.

---

**Version**: 1.0.0  
**Last Updated**: March 30, 2026  
**Status**: ✅ Frontend Complete - Ready for Backend Integration
