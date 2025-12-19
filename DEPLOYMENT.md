# Deployment Guide

Complete guide for deploying The IAH Creations App to Google Play Store, Apple App Store, and Web.

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [Google Play Store Deployment](#google-play-store-deployment)
3. [Apple App Store Deployment](#apple-app-store-deployment)
4. [Web Deployment](#web-deployment)
5. [Post-Deployment](#post-deployment)

---

## Prerequisites

### Required Accounts
- [x] Google Play Console account ($25 one-time fee)
- [x] Apple Developer account ($99/year)
- [x] Firebase project
- [x] Domain name (for web deployment)

### Required Tools
- Flutter SDK 3.10+
- Android Studio
- Xcode (macOS only)
- Firebase CLI
- Git

### Required Files
- App icons (1024x1024 PNG)
- Screenshots (various sizes)
- Privacy policy URL
- Terms & conditions URL
- App description and metadata

---

## Google Play Store Deployment

### Step 1: Prepare Release Build

#### 1.1 Generate Upload Keystore

```bash
keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

**Important**: Save the passwords securely!

#### 1.2 Create key.properties

Create `android/key.properties`:

```properties
storePassword=YOUR_STORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=upload
storeFile=C:/Users/YourName/upload-keystore.jks
```

#### 1.3 Update App Version

In `pubspec.yaml`:
```yaml
version: 1.0.0+1  # version+buildNumber
```

#### 1.4 Build App Bundle

```bash
flutter clean
flutter pub get
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

### Step 2: Google Play Console Setup

#### 2.1 Create App

1. Go to [Google Play Console](https://play.google.com/console)
2. Click "Create app"
3. Fill in:
   - App name: **The IAH Creations**
   - Default language: **English (United States)**
   - App or game: **App**
   - Free or paid: **Free**
4. Accept declarations and create

#### 2.2 Store Listing

**App details:**
- Short description (80 chars max):
  ```
  AI-powered platform to create production-ready websites in 24-72 hours
  ```

- Full description (4000 chars max):
  ```
  The IAH Creations - AI-Powered Web Development Platform
  
  Transform your ideas into production-ready websites in just 24-72 hours using cutting-edge AI technology!
  
  🚀 KEY FEATURES:
  
  ✨ AI Builder
  - Generate code with Gemini 2.0 AI
  - Simply describe your project in plain English
  - Get production-ready code instantly
  
  🔒 Enterprise Security
  - 256-bit encryption
  - Blockchain code protection
  - Dark web monitoring (Enterprise)
  
  ⚡ Fast Deployment
  - 24-72 hour delivery guarantee
  - Automated deployment pipeline
  - 99.9% uptime SLA
  
  🎨 Premium Templates
  - 500+ ready-to-use designs
  - Fully customizable
  - Mobile-responsive
  
  💬 24/7 Support
  - Community support (Free)
  - Email support (Pro)
  - Phone support (Enterprise)
  
  📊 Real-time Analytics
  - Performance monitoring
  - User behavior insights
  - Custom reports
  
  💰 FLEXIBLE PRICING:
  
  Free Plan:
  - 3 AI prompts/day
  - View-only templates
  - Community support
  
  Pro Plan (₹999/month):
  - 50 AI prompts/day
  - 10 template downloads
  - 24h email support
  - Blockchain protection
  
  Enterprise Plan (₹2999/month):
  - Unlimited prompts
  - Unlimited downloads
  - 24/7 phone support
  - Dark web monitoring
  - Dedicated manager
  
  🌟 WHY CHOOSE US?
  
  - Powered by Google's Gemini 2.0 AI
  - 1000+ successful projects
  - Industry-leading security
  - Transparent pricing
  - No hidden fees
  
  📱 PERFECT FOR:
  - Startups and entrepreneurs
  - Small businesses
  - Freelancers
  - Agencies
  - Enterprise companies
  
  🔧 SUPPORTED PLATFORMS:
  - Android
  - iOS
  - Web
  - Desktop (coming soon)
  
  Download now and start building your dream website today!
  
  Contact: theiahcreations@gmail.com
  Website: https://theiahcreations.com
  ```

**Graphics:**
- App icon: 512x512 PNG (32-bit)
- Feature graphic: 1024x500 PNG/JPEG
- Phone screenshots: At least 2 (16:9 or 9:16 ratio)
- 7-inch tablet screenshots: At least 2
- 10-inch tablet screenshots: At least 2

**Categorization:**
- App category: **Business**
- Tags: web development, AI, website builder, business tools

**Contact details:**
- Email: theiahcreations@gmail.com
- Website: https://theiahcreations.com
- Phone: +91-XXXXXXXXXX

**Privacy policy:**
- URL: https://theiahcreations.com/privacy

#### 2.3 Content Rating

1. Complete questionnaire
2. Select appropriate ratings
3. Apply ratings

#### 2.4 Target Audience

- Target age: 18+
- Content: Business/Productivity

#### 2.5 App Content

- Privacy policy: Required
- Ads: No (or Yes if applicable)
- In-app purchases: Yes (Pro/Enterprise plans)
- Data safety: Complete form

#### 2.6 Upload Release

1. Go to "Production" → "Create new release"
2. Upload `app-release.aab`
3. Add release notes:
   ```
   Initial release of The IAH Creations App
   
   Features:
   - AI-powered code generation
   - Premium template library
   - Real-time analytics
   - Multi-tier pricing plans
   - 24/7 support system
   ```
4. Review and rollout

### Step 3: Review Process

- Review time: 1-7 days
- Check status in Play Console
- Respond to any review feedback

---

## Apple App Store Deployment

### Step 1: Prepare iOS Build

#### 1.1 Configure Xcode

```bash
open ios/Runner.xcworkspace
```

In Xcode:
1. Select Runner target
2. Set Team (Apple Developer account)
3. Set Bundle Identifier: `com.iahcreations.app`
4. Set Version: `1.0.0`
5. Set Build: `1`

#### 1.2 Build Archive

```bash
flutter build ipa --release
```

Output: `build/ios/ipa/iah_creations_app.ipa`

### Step 2: App Store Connect Setup

#### 2.1 Create App

1. Go to [App Store Connect](https://appstoreconnect.apple.com)
2. Click "My Apps" → "+"
3. Fill in:
   - Platform: iOS
   - Name: The IAH Creations
   - Primary Language: English (U.S.)
   - Bundle ID: com.iahcreations.app
   - SKU: IAHCREATIONS001

#### 2.2 App Information

- Name: The IAH Creations
- Subtitle: AI-Powered Web Development
- Category: Business
- Secondary Category: Productivity

#### 2.3 Pricing and Availability

- Price: Free
- Availability: All countries
- In-App Purchases: Configure Pro and Enterprise plans

#### 2.4 App Privacy

Complete privacy questionnaire based on data collection

#### 2.5 Prepare for Submission

**Screenshots (required sizes):**
- 6.5" Display: 1284x2778 (iPhone 14 Pro Max)
- 5.5" Display: 1242x2208 (iPhone 8 Plus)
- 12.9" Display: 2048x2732 (iPad Pro)

**App Preview (optional):**
- 30-second video showcasing features

**Description:**
```
Transform your ideas into production-ready websites in 24-72 hours with AI!

The IAH Creations is your complete web development platform powered by Google's Gemini 2.0 AI.

KEY FEATURES:
• AI Builder - Generate code from plain English
• 500+ Premium Templates
• Enterprise Security with Blockchain Protection
• 24-72 Hour Delivery Guarantee
• Real-time Analytics
• 24/7 Support

PRICING:
• Free: 3 AI prompts/day
• Pro (₹999/mo): 50 prompts/day + blockchain protection
• Enterprise (₹2999/mo): Unlimited + dark web monitoring

Perfect for startups, businesses, and enterprises.

Download now and start building!
```

**Keywords:**
```
web development,AI,website builder,business,code generator,templates,app builder
```

**Support URL:** https://theiahcreations.com/support
**Marketing URL:** https://theiahcreations.com
**Privacy Policy URL:** https://theiahcreations.com/privacy

#### 2.6 Upload Build

Using Xcode or Transporter:
1. Upload IPA file
2. Wait for processing (10-30 minutes)
3. Select build in App Store Connect
4. Submit for review

### Step 3: Review Process

- Review time: 24-48 hours
- Check status in App Store Connect
- Respond to any rejection reasons

---

## Web Deployment

### Step 1: Build Web Version

```bash
flutter build web --release --web-renderer html
```

### Step 2: Firebase Hosting

#### 2.1 Install Firebase CLI

```bash
npm install -g firebase-tools
firebase login
```

#### 2.2 Initialize Firebase

```bash
firebase init hosting
```

Select:
- Public directory: `build/web`
- Single-page app: Yes
- Automatic builds: No

#### 2.3 Deploy

```bash
firebase deploy --only hosting
```

### Step 3: Custom Domain

1. Go to Firebase Console → Hosting
2. Click "Add custom domain"
3. Enter: `app.theiahcreations.com`
4. Follow DNS configuration steps
5. Wait for SSL certificate (24 hours)

---

## Post-Deployment

### Monitoring

1. **Firebase Analytics**
   - Track user engagement
   - Monitor crash reports
   - Analyze user behavior

2. **Play Console / App Store Connect**
   - Monitor ratings and reviews
   - Track downloads and installs
   - Analyze user retention

3. **Performance Monitoring**
   - App load times
   - API response times
   - Error rates

### Updates

#### Version Update Process

1. Update version in `pubspec.yaml`:
   ```yaml
   version: 1.0.1+2  # Increment version and build number
   ```

2. Update CHANGELOG.md

3. Build new release:
   ```bash
   flutter build appbundle --release  # Android
   flutter build ipa --release        # iOS
   flutter build web --release        # Web
   ```

4. Upload to respective stores

5. Add release notes

#### Release Schedule

- **Patch updates**: As needed (bug fixes)
- **Minor updates**: Monthly (new features)
- **Major updates**: Quarterly (major features)

### Marketing

1. **App Store Optimization (ASO)**
   - Update keywords regularly
   - A/B test screenshots
   - Encourage positive reviews

2. **Social Media**
   - Announce new features
   - Share user success stories
   - Engage with community

3. **Content Marketing**
   - Blog posts
   - Tutorial videos
   - Case studies

### Support

- Monitor support emails
- Respond to reviews
- Update FAQ based on common questions
- Maintain documentation

---

## Troubleshooting

### Common Issues

**Build Failures:**
```bash
flutter clean
flutter pub get
flutter build [platform] --release
```

**Signing Issues (iOS):**
- Verify certificates in Xcode
- Check provisioning profiles
- Ensure Bundle ID matches

**Play Store Rejection:**
- Review policy violations
- Update content rating
- Fix reported issues

**App Store Rejection:**
- Common reasons: Privacy policy, crashes, incomplete info
- Fix issues and resubmit
- Respond to reviewer notes

---

## Checklist

### Pre-Launch
- [ ] All features tested
- [ ] No critical bugs
- [ ] Privacy policy published
- [ ] Terms & conditions published
- [ ] Support email active
- [ ] Analytics configured
- [ ] Crash reporting enabled
- [ ] Screenshots prepared
- [ ] App descriptions written
- [ ] Keywords researched

### Launch Day
- [ ] Submit to Google Play
- [ ] Submit to App Store
- [ ] Deploy to web
- [ ] Announce on social media
- [ ] Send press release
- [ ] Update website
- [ ] Monitor for issues

### Post-Launch
- [ ] Monitor reviews daily
- [ ] Respond to support requests
- [ ] Track analytics
- [ ] Plan first update
- [ ] Gather user feedback

---

**For questions or assistance, contact: theiahcreations@gmail.com**