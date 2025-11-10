# Requirements Document

## Introduction

Promo Dodo is a Flutter-based mobile application that provides users with a curated feed of promotional products and services, similar to Zalando Lounge and Bash.com. The app focuses exclusively on flash sales, limited-time deals, and exclusive offers, creating a premium shopping experience with countdown timers and urgency-driven design. Built using Flutter/Dart with Firebase backend, the platform serves both consumers seeking exclusive deals and businesses looking to promote their products through various monetization strategies including sponsored listings, affiliate networks, and advertising revenue.

## Requirements

### Requirement 1: Flash Sale Feed Experience

**User Story:** As a mobile user, I want to browse exclusive flash sales and limited-time offers in a Zalando Lounge/Bash.com style interface, so that I can quickly discover premium deals with clear urgency indicators.

#### Acceptance Criteria

1. WHEN the user opens the app THEN the system SHALL display a grid-based layout of flash sale campaigns with large product images
2. WHEN displaying flash sales THEN the system SHALL show discount percentages, original prices, and sale prices prominently
3. WHEN the user scrolls through campaigns THEN the system SHALL load additional content with smooth pagination
4. WHEN a flash sale is active THEN the system SHALL display sale duration and availability status
5. IF a flash sale expires THEN the system SHALL immediately remove it from the active feed and show "Sale Ended" status
6. WHEN the user taps on a campaign THEN the system SHALL navigate to a dedicated campaign page with multiple products
7. WHEN displaying campaigns THEN the system SHALL show "New", "Ending Soon", or "Hot Deal" badges for different urgency levels

### Requirement 2: Wishlist and Sale Notifications

**User Story:** As a user interested in specific brands or product categories, I want to add items to my wishlist and receive notifications when similar products go on flash sale, so that I never miss deals on products I care about.

#### Acceptance Criteria

1. WHEN the user views a product THEN the system SHALL provide a heart icon to add items to wishlist
2. WHEN the user adds items to wishlist THEN the system SHALL save them to Firebase with user authentication
3. WHEN products similar to wishlist items go on flash sale THEN the system SHALL send push notifications via Firebase Cloud Messaging
4. WHEN sending notifications THEN the system SHALL include campaign name, discount percentage, and sale duration information
5. IF the user follows specific brands THEN the system SHALL notify them when those brands launch new campaigns
6. WHEN the user manages their wishlist THEN the system SHALL allow viewing, removing, and organizing items by categories
7. WHEN wishlist items become available in sales THEN the system SHALL highlight them with special "Wishlist Match" indicators

### Requirement 3: Monetization Through Sponsored Content

**User Story:** As a business owner, I want to promote my deals at the top of user feeds, so that I can increase visibility and drive more customers to my promotions.

#### Acceptance Criteria

1. WHEN businesses pay for sponsored listings THEN the system SHALL display their promotions prominently in the feed
2. WHEN showing sponsored content THEN the system SHALL clearly label it as "Sponsored" or "Featured"
3. WHEN displaying sponsored posts THEN the system SHALL maintain the same visual quality and format as organic content
4. WHEN businesses create sponsored content THEN the system SHALL provide targeting options based on location, demographics, and interests
5. IF a sponsored promotion expires THEN the system SHALL automatically remove it from featured placement
6. WHEN tracking sponsored content THEN the system SHALL provide analytics on impressions, clicks, and conversions

### Requirement 4: Affiliate Network Integration

**User Story:** As a user browsing deals, I want access to promotions from major retailers and brands, so that I can find comprehensive deals from trusted sources without the app needing manual content creation.

#### Acceptance Criteria

1. WHEN the system integrates with affiliate networks THEN it SHALL automatically fetch deals from Awin, CJ Affiliate, Rakuten, and Amazon Associates
2. WHEN displaying affiliate deals THEN the system SHALL show real-time pricing and availability
3. WHEN a user clicks through to purchase THEN the system SHALL properly track affiliate commissions
4. WHEN affiliate deals update THEN the system SHALL refresh content automatically without manual intervention
5. IF an affiliate deal becomes unavailable THEN the system SHALL remove it from the feed within 1 hour
6. WHEN showing affiliate content THEN the system SHALL maintain consistent formatting with other promotions

### Requirement 5: South African Market Integration

**User Story:** As a South African user, I want to see local deals from major retailers and service providers, so that I can access relevant promotions from businesses I actually shop with.

#### Acceptance Criteria

1. WHEN the system detects South African users THEN it SHALL prioritize local retailer integrations
2. WHEN integrating with local retailers THEN the system SHALL connect to Takealot, Superbalist, Shoprite, Checkers, and Pick n Pay APIs
3. WHEN displaying local deals THEN the system SHALL show location-specific promotions based on user's city or region
4. WHEN local services post promotions THEN the system SHALL support restaurants, salons, gyms, and delivery services
5. IF the user is near a physical store THEN the system SHALL highlight in-store promotions and deals
6. WHEN targeting students THEN the system SHALL provide campus-specific deals and youth-oriented promotions

### Requirement 6: Advertising Revenue Integration

**User Story:** As an app operator, I want to generate revenue through integrated advertising, so that the app can remain free for users while creating sustainable income streams.

#### Acceptance Criteria

1. WHEN the app loads THEN the system SHALL integrate Google AdMob for automated ad serving
2. WHEN displaying ads THEN the system SHALL show them as native content or banner format between promotions
3. WHEN serving ads THEN the system SHALL target relevant brands like Nike, Adidas, Samsung based on user behavior
4. WHEN users interact with ads THEN the system SHALL track CPM (cost per impression) and CPC (cost per click) metrics
5. IF ad content is inappropriate THEN the system SHALL provide user reporting mechanisms
6. WHEN balancing content THEN the system SHALL maintain a ratio that prioritizes promotions over pure advertising

### Requirement 7: Firebase Authentication and Comprehensive User Profiles

**User Story:** As a regular user, I want to create an account using Firebase Authentication and set detailed preferences across multiple service categories, so that I can receive highly personalized promotions relevant to my lifestyle and interests.

#### Acceptance Criteria

1. WHEN a new user opens the app THEN the system SHALL provide Firebase Authentication options including email, Google, and phone number
2. WHEN setting up user profile THEN the system SHALL collect gender preferences (Male, Female, Other/Prefer not to say)
3. WHEN setting up location THEN the system SHALL allow users to select their city or enable location access for local deals
4. WHEN setting up interests THEN the system SHALL provide comprehensive service categories including:
   - Personal Care: Haircuts & Barbershops, Beauty Salons, Nail & Manicure Services, Spas & Massages, Skincare Clinics
   - Fitness: Gyms & Fitness Studios, Yoga & Pilates Classes
   - Fashion: Clothing Stores (Men's, Women's, Unisex, Streetwear, Luxury, Budget), Shoe Stores (Sneakers, Formal, Sports, Luxury), Accessories & Jewelry
   - Food & Dining: Restaurants (Fast Food, Casual Dining, Fine Dining, Takeaway, Buffets), Cafés & Coffee Shops, Dessert & Ice Cream Shops
   - Entertainment: Nightlife (Bars, Clubs, Lounges), Events & Entertainment (Concerts, Festivals, Theatre, Sports), Gaming Stores & E-Sports
   - Shopping: Electronics & Tech Stores, Grocery Stores & Supermarkets, Health Food Stores, Pharmacies & Wellness Shops, Bookstores & Stationery
   - Services: Mobile & Gadget Repairs, Car Wash & Auto Services, Special Local Services (Tailors, Dry Cleaners, Shoe Repairs, Key Cutting)
   - Lifestyle: Home Decor & Furniture, Florists & Gift Shops, Pet Stores & Pet Grooming, Kids & Family Activities
   - Travel & Learning: Travel & Tourism Deals (Flights, Hotels, Car Rentals), Education & Courses (Workshops, Classes, Online Learning)
   - Financial: Finance & Banking Deals (Credit Cards, Loans, Insurance promos), Subscription Services (Streaming, Gym, Apps, Magazines)
5. WHEN the user has an account THEN the system SHALL sync all profile data via Firebase Firestore across devices in real-time
6. WHEN personalizing content THEN the system SHALL use Firebase Analytics to track user behavior and filter promotions based on selected interest categories
7. IF the user wants privacy THEN the system SHALL provide granular privacy controls stored in Firebase user profiles
8. WHEN managing account settings THEN the system SHALL allow users to update all preferences, notification settings, and privacy controls through Firebase
9. WHEN users sign in THEN the system SHALL maintain authentication state using Firebase Auth persistence
10. WHEN displaying promotions THEN the system SHALL prioritize deals matching the user's selected interest categories and location

### Requirement 8: Flutter Performance and Firebase Optimization

**User Story:** As a South African mobile user concerned about data costs, I want the Flutter app to be data-efficient and fast-loading with Firebase optimization, so that I can browse flash sales without worrying about excessive data usage.

#### Acceptance Criteria

1. WHEN the app loads content THEN the system SHALL use Firebase Storage with image compression and CDN optimization for fast delivery
2. WHEN users enable data-saving mode THEN the system SHALL implement Flutter's cached_network_image with lower resolution variants
3. WHEN loading campaigns THEN the system SHALL use Firebase Firestore offline persistence to cache content locally
4. WHEN the user has poor connectivity THEN the system SHALL gracefully handle offline scenarios using Flutter connectivity package and show cached Firebase data
5. IF the user is on a slow connection THEN the system SHALL implement progressive image loading with Flutter's FadeInImage widget
6. WHEN tracking usage THEN the system SHALL use Firebase Analytics to monitor app performance and provide users with data consumption insights
7. WHEN syncing data THEN the system SHALL implement Firebase Firestore's efficient delta sync to minimize bandwidth usage

### Requirement 9: Flutter Framework and Firebase Backend Integration

**User Story:** As a developer building Promo Dodo, I want to use Flutter with Firebase as the complete backend solution, so that I can rapidly develop a cross-platform app with real-time features and scalable infrastructure.

#### Acceptance Criteria

1. WHEN developing the mobile app THEN the system SHALL be built using Flutter framework with Dart programming language
2. WHEN implementing backend services THEN the system SHALL use Firebase as the primary backend-as-a-service platform
3. WHEN storing campaign data THEN the system SHALL use Firebase Firestore for real-time database operations
4. WHEN handling user authentication THEN the system SHALL implement Firebase Authentication with multiple sign-in providers
5. WHEN storing media assets THEN the system SHALL use Firebase Storage for images, videos, and other campaign media
6. WHEN sending notifications THEN the system SHALL use Firebase Cloud Messaging for push notifications
7. WHEN tracking analytics THEN the system SHALL implement Firebase Analytics for user behavior and campaign performance
8. WHEN implementing real-time features THEN the system SHALL use Firestore real-time listeners for live campaign updates and availability changes
9. IF deploying cloud functions THEN the system SHALL use Firebase Functions for server-side logic like payment processing and affiliate tracking