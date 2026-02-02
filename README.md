# Spanner - Bike Maintenance Tracker

A Flutter app that helps cyclists track component wear and maintenance schedules for their bikes. Syncs with Strava to automatically track mileage and riding hours.

## Features

### Bike Management
- Add multiple bikes (Mountain, Road, Gravel, Hybrid, E-Bike)
- Track total distance and hours per bike
- Link bikes to Strava gear for automatic mileage sync

### Component Tracking
- Track 20+ component types organized by category:
  - **Suspension**: Fork (lowers/full service), Shock (air can/full service), Dropper post
  - **Drivetrain**: Chain, Cassette, Chainring
  - **Brakes**: Pads (front/rear), Rotors, Brake fluid
  - **Wheels/Tyres**: Front/rear tyres, Sealant
  - **Bearings**: Bottom bracket, Headset, Hub bearings, Pivot bearings
  - **Other**: Rear derailleur, Cables/housing, Pedals
- Set service intervals by kilometers or hours
- Visual wear indicators showing component health
- Service history logging

### AI Bike Scanner
- Take photos of your bike
- AI-powered component identification using OpenAI Vision
- Automatic detection of brand/model for components
- Suggested service intervals based on manufacturer recommendations

### Strava Integration
- OAuth 2.0 authentication flow
- Sync rides automatically
- Link app bikes to Strava gear
- Full sync option to match Strava totals

### Maintenance Alerts
- Real-time alerts when components need attention
- Alerts screen showing all due/overdue items
- Mark components as serviced or replaced

### Statistics
- Overall maintenance stats
- Component health overview
- Ride history

## Tech Stack

- **Framework**: Flutter 3.8+
- **State Management**: Riverpod with code generation
- **Backend**: Supabase (PostgreSQL, Auth, Realtime)
- **Routing**: GoRouter
- **AI**: OpenAI Vision API for bike scanning
- **External API**: Strava API v3

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── app.dart                  # Root widget with deep link handling
├── core/
│   ├── constants/            # App constants, Strava config, component types
│   ├── router/               # GoRouter configuration
│   ├── theme/                # App theme and colors
│   └── utils/                # Wear calculator, component mappers
├── data/
│   ├── datasources/          # Supabase initialization
│   ├── models/               # Freezed data models
│   ├── repositories/         # Data layer (bikes, components, rides, etc.)
│   └── services/             # External services (Strava, OpenAI)
├── presentation/
│   ├── screens/              # All app screens by feature
│   └── widgets/              # Reusable UI components
└── providers/                # Riverpod providers
```

## Database Schema

The app uses Supabase with the following main tables:
- `profiles` - User profiles (auto-created on signup)
- `bikes` - User's bikes with Strava gear linking
- `components` - Bike components with service intervals
- `service_intervals` - Multiple interval types per component
- `service_history` - Log of all services/replacements
- `rides` - Synced rides from Strava
- `default_intervals` - Default service intervals per component type
- `component_tips` - AI-generated maintenance tips

See `supabase/migrations/` for full schema.

## Setup

### Prerequisites
- Flutter SDK 3.8+
- Supabase project
- Strava API application (for Strava integration)
- OpenAI API key (for AI scanner)

### Environment Configuration

1. **Supabase**: Update `lib/data/datasources/supabase_datasource.dart` with your project URL and anon key

2. **Strava**: Update `lib/core/constants/strava_constants.dart`:
   - `clientId` - Your Strava API client ID
   - `clientSecret` - Your Strava API client secret
   - Configure redirect URI in Strava app settings

3. **OpenAI**: Update `lib/core/constants/openai_constants.dart` with your API key

4. **Deep Links**: Configure URL scheme for Strava OAuth callback:
   - iOS: `ios/Runner/Info.plist`
   - Android: `android/app/src/main/AndroidManifest.xml`

### Database Setup

Run the migrations in your Supabase SQL Editor:
1. `supabase/migrations/00000_consolidated_schema.sql`
2. `supabase/migrations/00001_component_tips.sql`

See `supabase/MANUAL_MIGRATION_GUIDE.md` if you encounter issues.

### Running the App

```bash
# Get dependencies
flutter pub get

# Generate code (Freezed, Riverpod)
dart run build_runner build --delete-conflicting-outputs

# Run on device/simulator
flutter run
```

## Key Features Implementation

### Wear Calculation
Components track wear as a percentage based on:
- Distance traveled since last service
- Hours ridden since last service
- Configured service interval

### Strava Sync
- Incremental sync: Fetches new activities since last sync
- Full sync: Resets bike totals to match Strava exactly
- Gear mapping: Link app bikes to Strava bikes

### AI Scanner Flow
1. User takes 1-3 photos of their bike
2. Images sent to OpenAI Vision API
3. AI identifies visible components with brand/model
4. Returns suggested service intervals
5. User reviews and adds components to bike

## Screens

- **Splash**: Initial loading and auth check
- **Login**: Supabase email/password authentication
- **Home**: Tab navigation (Bikes, Alerts, Stats, Settings)
- **Bikes**: List of user's bikes
- **Bike Detail**: Components, rides, service history
- **Add/Edit Bike**: Bike form with type selection
- **Component Detail**: Service history, wear indicator
- **Add/Edit Component**: Component form with intervals
- **Add Ride**: Manual ride entry
- **Alerts**: Due/overdue maintenance items
- **Stats**: Overall statistics
- **Settings**: App settings
- **Strava Settings**: Connect/disconnect, sync options
- **Bike Mapping**: Link app bikes to Strava gear
- **AI Scanner**: Photo capture and analysis
- **Scan Results**: Review and save detected components

## License

Private project - all rights reserved.
