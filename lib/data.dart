import 'package:flutter/material.dart';

const Map<String, Color> moodBgColors = {
  'Relax': Color(0xFF9DAD71),
  'Romantic': Color(0xFFDF8F9C),
  'Productive': Color(0xFFFAF4D4),
  'Adventure': Color(0xFF660005),
  'Social': Color(0xFFC4956A),
  'No Mood': Color(0xFFF2EEE8),
};

const Map<String, Color> moodTextColors = {
  'Relax': Color(0xFF2d3518),
  'Romantic': Color(0xFF4a1520),
  'Productive': Color(0xFF4a3c00),
  'Adventure': Color(0xFFFFD0D2),
  'Social': Color(0xFF2a1500),
  'No Mood': Color(0xFF3a3530),
};

class Place {
  final String name;
  final String type;
  final String meta;
  final double? rating;
  final String hours;
  final String reviews;
  final bool isBest;
  final String bestLabel;
  final String mapsUrl;
  final String quietHours;
  final String peakHours;

  const Place({
    required this.name,
    required this.type,
    required this.meta,
    this.rating,
    required this.hours,
    required this.reviews,
    this.isBest = false,
    this.bestLabel = '',
    this.mapsUrl = '',
    required this.quietHours,
    required this.peakHours,
  });
}

class Outfit {
  final String num;
  final String title;
  final String description;
  final List<String> imageUrls;

  const Outfit({
    required this.num,
    required this.title,
    required this.description,
    this.imageUrls = const [],
  });
}

class MoodData {
  final String mood;
  final String emoji;
  final String heading;
  final String hint;
  final List<Outfit> outfits;
  final List<Place> places;
  final bool isNoMood;

  const MoodData({
    required this.mood,
    required this.emoji,
    required this.heading,
    required this.hint,
    required this.outfits,
    this.places = const [],
    this.isNoMood = false,
  });
}

const List<MoodData> moodData = [
  MoodData(
    mood: 'Relax',
    emoji: '🌿',
    heading: 'Relax',
    hint: 'Soft textures · Muted tones · Comfortable layers',
    outfits: [
      Outfit(
        num: 'Look 01',
        title: 'Countryside Soft',
        description:
            'Pink gingham top + wide leg jeans + sandals.',
        imageUrls: [
          'assets/images/relax_1.jpg',
        ],
      ),
      Outfit(
        num: 'Look 02',
        title: 'Café Comfort',
        description:
            'Dark oversized jacket + crop tee + cargo pants.',
        imageUrls: [
          'assets/images/relax_2.jpg',
        ],
      ),
      Outfit(
        num: 'Look 03',
        title: 'Book Nook Chic',
        description:
            'Ribbed tank under a long knit cardigan, straight jeans, mule sandals. A canvas tote for your haul. Cozy meets cool.',
        imageUrls: [
          'assets/images/relax_3.jpg',
        ],
      ),
    ],
    places: [
      Place(
        name: 'Cubbon Park',
        type: 'Park',
        meta: 'Heart of Bengaluru · Free entry',
        rating: 4.4,
        hours: 'Tue–Sun · 6 AM–6 PM',
        reviews: '142K',
        isBest: true,
        bestLabel: 'Best for morning walks',
        mapsUrl: 'https://maps.google.com/?q=Cubbon+Park+Bangalore',
        quietHours: '6am – 8am',
        peakHours: '8am – 10am',
      ),
      Place(
        name: 'Lalbagh Botanical Garden',
        type: 'Botanical Garden',
        meta: 'Rose garden, bonsai & glass house · ₹30',
        rating: 4.4,
        hours: 'Daily · 5 AM–7 PM',
        reviews: '174K',
        mapsUrl:
            'https://maps.google.com/?q=Lalbagh+Botanical+Garden+Bangalore',
        quietHours: '5am – 7am',
        peakHours: '10am – 12pm',
      ),
      Place(
        name: 'Third Wave Coffee',
        type: 'Café',
        meta: 'Specialty brews · Lavelle Road',
        rating: 4.6,
        hours: 'Daily · 8 AM–12 AM',
        reviews: '870',
        isBest: true,
        bestLabel: 'Best specialty coffee',
        mapsUrl:
            'https://maps.google.com/?q=Third+Wave+Coffee+Lavelle+Road+Bangalore',
        quietHours: '8am – 10am',
        peakHours: '12pm – 2pm',
      ),
      Place(
        name: 'Drip and Drop Coffee',
        type: 'Café',
        meta: 'Warmest vibes · JP Nagar',
        rating: 4.8,
        hours: 'Mon–Thu 9 AM–10 PM · Fri–Sun 8 AM–11 PM',
        reviews: '874',
        isBest: true,
        bestLabel: 'Highest rated café',
        mapsUrl:
            'https://maps.google.com/?q=Drip+and+Drop+Coffee+JP+Nagar+Bangalore',
        quietHours: '9am – 11am',
        peakHours: '3pm – 6pm',
      ),
      Place(
        name: 'Trippy Goat Cafe',
        type: 'Café & Bar',
        meta: 'Pet-friendly · MG Road area',
        rating: 4.3,
        hours: 'Daily 10:30 AM–11:30 PM · Wknd 9 AM',
        reviews: '908',
        mapsUrl:
            'https://maps.google.com/?q=Trippy+Goat+Cafe+MG+Road+Bangalore',
        quietHours: '10am – 12pm',
        peakHours: '6pm – 9pm',
      ),
      Place(
        name: 'Blossom Book House',
        type: 'Bookstore',
        meta: 'Books old & new · Church St',
        rating: 4.7,
        hours: 'Daily · 10:30 AM–10:30 PM',
        reviews: '17K',
        isBest: true,
        bestLabel: 'Bangalore icon',
        mapsUrl:
            'https://maps.google.com/?q=Blossom+Book+House+Church+Street+Bangalore',
        quietHours: '10am – 12pm',
        peakHours: '4pm – 7pm',
      ),
      Place(
        name: 'Beanlore Coffee Roasters',
        type: 'Café',
        meta: 'Aesthetic café · Indiranagar',
        rating: 4.3,
        hours: 'Daily · 8:30 AM–11 PM',
        reviews: '165',
        mapsUrl:
            'https://maps.google.com/?q=Beanlore+Coffee+Roasters+Indiranagar+Bangalore',
        quietHours: '8am – 10am',
        peakHours: '12pm – 2pm',
      ),
    ],
  ),
  MoodData(
    mood: 'Romantic',
    emoji: '🕯️',
    heading: 'Romantic',
    hint: 'Soft glam · Candlelit ready · Feminine silhouettes',
    outfits: [
      Outfit(
        num: 'Look 01',
        title: 'Candlelit Slip',
        description:
            'Silky slip dress in wine or blush. Strappy block heels, delicate gold chain, mini satin clutch. Timeless and effortless.',
        imageUrls: [
          'assets/images/romantic_1.jpg',
        ],
      ),
      Outfit(
        num: 'Look 02',
        title: 'Rooftop Glam',
        description:
            'Deep emerald wrap dress with a plunge neckline. Barely-there heels, gold hoops, a small evening bag. Head-turning.',
        imageUrls: [
          'assets/images/romantic_2.jpg',
        ],
      ),
      Outfit(
        num: 'Look 03',
        title: 'Chic Understated',
        description:
            'Pink striped shirt + ripped wide leg jeans + pink heels.',
        imageUrls: [
         'assets/images/romantic_3.jpg', 
        ],
      ),
    ],
    places: [
      Place(
        name: 'Beige Bangalore',
        type: 'Rooftop Lounge',
        meta: 'Desert-chic rooftop · Marathahalli',
        rating: 4.5,
        hours: 'Daily · 12 PM–12:30 AM',
        reviews: '736',
        isBest: true,
        bestLabel: 'Best rooftop vibe',
        mapsUrl:
            'https://maps.google.com/?q=Beige+Bangalore+Marathahalli',
        quietHours: '12pm – 2pm',
        peakHours: '8pm – 11pm',
      ),
      Place(
        name: 'Atlantis Pan Asian',
        type: 'Restaurant',
        meta: 'Gorgeous interiors · Koramangala',
        rating: 4.4,
        hours: 'Daily · 12 PM–12:30 AM',
        reviews: '3.1K',
        mapsUrl:
            'https://maps.google.com/?q=Atlantis+Pan+Asian+Koramangala+Bangalore',
        quietHours: '12pm – 2pm',
        peakHours: '8pm – 11pm',
      ),
      Place(
        name: 'Mykos Craft Kitchen & Bar',
        type: 'Restaurant',
        meta: 'Most Romantic Restaurant 2025',
        rating: 4.5,
        hours: 'Daily · 12 PM–12:30 AM',
        reviews: '5.3K',
        isBest: true,
        bestLabel: 'Most romantic award',
        mapsUrl:
            'https://maps.google.com/?q=Mykos+Craft+Kitchen+Bar+Bannerghatta+Bangalore',
        quietHours: '12pm – 2pm',
        peakHours: '8pm – 11pm',
      ),
      Place(
        name: 'The Palms Brew & Kitchen',
        type: 'Brewery',
        meta: 'Tropical lush vibes · JP Nagar',
        rating: 4.7,
        hours: 'Daily · 12 PM–12 AM',
        reviews: '5.6K',
        isBest: true,
        bestLabel: 'Highest rated',
        mapsUrl:
            'https://maps.google.com/?q=The+Palms+Brew+Kitchen+JP+Nagar+Bangalore',
        quietHours: '12pm – 2pm',
        peakHours: '7pm – 10pm',
      ),
      Place(
        name: 'Olive Beach',
        type: 'Mediterranean',
        meta: 'Fine dining · Mediterranean · Ashok Nagar',
        rating: 4.5,
        hours: 'Mon–Sat 12–3:30 PM, 7–11:30 PM · Sun 12–11:30 PM',
        reviews: '8K',
        isBest: true,
        bestLabel: 'Classic fine dining',
        mapsUrl:
            'https://maps.google.com/?q=Olive+Beach+Restaurant+Bangalore',
        quietHours: '12pm – 1pm',
        peakHours: '8pm – 11pm',
      ),
      Place(
        name: 'Citrus Trail Farm & Kitchen',
        type: 'Farm & Kitchen',
        meta: 'Nature hideaway · Book via WhatsApp',
        rating: 4.2,
        hours: 'Daily · 9 AM–6 PM',
        reviews: '3K',
        mapsUrl:
            'https://maps.google.com/?q=Citrus+Trail+Farm+Kitchen+Bangalore',
        quietHours: '9am – 11am',
        peakHours: '1pm – 3pm',
      ),
      Place(
        name: 'Kried Burgers',
        type: 'Food Truck',
        meta: 'JP Nagar · Artisan burgers',
        rating: 4.1,
        hours: 'Tue–Sun · 6:30 PM–10 PM',
        reviews: '276',
        isBest: true,
        bestLabel: 'Best casual date night',
        mapsUrl:
            'https://maps.google.com/?q=Kried+Food+Truck+JP+Nagar+Bangalore',
        quietHours: '6:30pm – 7:30pm',
        peakHours: '8pm – 10pm',
      ),
    ],
  ),
  MoodData(
    mood: 'Productive',
    emoji: '✍️',
    heading: 'Productive',
    hint: 'Clean lines · Neutral palette · Focused energy',
    outfits: [
      Outfit(
        num: 'Look 01',
        title: 'Sharp & Smart',
        description:
            'Blue striped oversized shirt + wide leg jeans.',
        imageUrls: [
          'assets/images/productive_1.jpg',
        ],
      ),
      Outfit(
        num: 'Look 02',
        title: 'Soft Focus',
        description:
            'Cream long coat + black turtleneck + flare jeans + chain bag.',
        imageUrls: [
         'assets/images/productive_2.jpg',
        ],
      ),
      Outfit(
        num: 'Look 03',
        title: 'Café Worker',
        description:
            ' Red cardigan + white tee + wide leg jeans + cap + tote.',
        imageUrls: [
          'assets/images/productive_3.jpg',
        ],
      ),
    ],
    places: [
      Place(
        name: 'The Kind Roastery & Brew Room',
        type: 'Café',
        meta: 'Natural light · Indiranagar',
        rating: 4.3,
        hours: 'Daily · 8 AM–1 AM',
        reviews: '997',
        isBest: true,
        bestLabel: 'Best for deep work',
        mapsUrl:
            'https://maps.google.com/?q=The+Kind+Roastery+Indiranagar+Bangalore',
        quietHours: '8am – 11am',
        peakHours: '12pm – 3pm',
      ),
      Place(
        name: 'ee Kavii Kafe',
        type: 'Café',
        meta: 'Multi-level · JP Nagar',
        rating: 4.2,
        hours: 'Mon–Fri 10 AM–11 PM',
        reviews: '730',
        mapsUrl:
            'https://maps.google.com/?q=ee+Kavii+Kafe+JP+Nagar+Bangalore',
        quietHours: '10am – 12pm',
        peakHours: '2pm – 5pm',
      ),
      Place(
        name: 'Atta Galatta',
        type: 'Bookstore & Events',
        meta: 'Books + author events · Indiranagar',
        rating: 4.6,
        hours: 'Tue–Sun · 11 AM–7 PM',
        reviews: '581',
        isBest: true,
        bestLabel: 'Best cultural spot',
        mapsUrl:
            'https://maps.google.com/?q=Atta+Galatta+Indiranagar+Bangalore',
        quietHours: '11am – 1pm',
        peakHours: '4pm – 7pm',
      ),
      Place(
        name: 'Beku – Café Bakery Bookstore',
        type: 'Café & Books',
        meta: 'Under rain trees · JP Nagar',
        rating: 4.7,
        hours: 'Daily · 11 AM–11 PM',
        reviews: '1.5K',
        isBest: true,
        bestLabel: 'Best outdoor work café',
        mapsUrl:
            'https://maps.google.com/?q=Beku+Cafe+JP+Nagar+Bangalore',
        quietHours: '11am – 1pm',
        peakHours: '4pm – 7pm',
      ),
    ],
  ),
  MoodData(
    mood: 'Adventure',
    emoji: '⛰️',
    heading: 'Adventure',
    hint: 'Functional chic · Bold colours · Ready to move',
    outfits: [
      Outfit(
        num: 'Look 01',
        title: 'Trail Chic',
        description:
            'Loose pant + pullover with white Trail shoes, crossbody belt bag, cap. Head Torch ,Sporty and sharp.',
        imageUrls: [
          'assets/images/adventure_1.jpg',
        ],
      ),
      Outfit(
        num: 'Look 02',
        title: 'Cargo Cool',
        description:
            'Cargo pants with a fitted jacket. Chunky white sneakers, bandana in your hair. Bold and ready for anything.',
        imageUrls: [
          'assets/images/adventure_2.jpg',
        ],
      ),
      Outfit(
        num: 'Look 03',
        title: 'Night Trek Glam',
        description:
            'Oversized Tshirt with baggy pants. Baseball cap, backpack. Practical meets aesthetic.',
        imageUrls: [
          'assets/images/adventure_3.jpg',
        ],
      ),
    ],
    places: [
      Place(
        name: 'Nandi Hills',
        type: 'Trek & Sunrise',
        meta: 'Iconic sunrise trek · ~60 km away',
        hours: 'Early morning best',
        reviews: '',
        isBest: true,
        bestLabel: 'Most iconic trek',
        mapsUrl: 'https://maps.google.com/?q=Nandi+Hills+Bangalore',
        quietHours: '5am – 6am',
        peakHours: '6am – 8am',
      ),
      Place(
        name: 'Skandagiri Hills',
        type: 'Night Trek',
        meta: 'Night trek · ~70 km · ₹250–500',
        rating: 4.5,
        hours: 'Book in advance',
        reviews: '3K',
        isBest: true,
        bestLabel: 'Best night trek',
        mapsUrl:
            'https://maps.google.com/?q=Skandagiri+Hills+Bangalore',
        quietHours: '11pm – 1am',
        peakHours: '2am – 4am',
      ),
      Place(
        name: 'Savandurga Hill',
        type: 'Trek',
        meta: "Asia's largest monolith · ~50 km",
        rating: 4.6,
        hours: 'Morning preferred',
        reviews: '4.8K',
        mapsUrl:
            'https://maps.google.com/?q=Savandurga+Hill+Bangalore',
        quietHours: '6am – 7am',
        peakHours: '8am – 11am',
      ),
      Place(
        name: 'Burnout Gokart',
        type: 'Go-Karting',
        meta: '16 laps ₹800 · Kanakapura Rd',
        rating: 4.2,
        hours: 'Daily · 10 AM–5 AM',
        reviews: '4.8K',
        isBest: true,
        bestLabel: 'Best late-night fun',
        mapsUrl:
            'https://maps.google.com/?q=Burnout+Gokart+Kanakapura+Bangalore',
        quietHours: '10am – 12pm',
        peakHours: '6pm – 10pm',
      ),
      Place(
        name: 'Amoeba – HM Leisure',
        type: 'Bowling & Arcade',
        meta: 'Bowling · Neon arcade · Church St',
        rating: 4.1,
        hours: 'Daily · 10:30 AM–1 AM',
        reviews: '6.7K',
        mapsUrl:
            'https://maps.google.com/?q=Amoeba+Bowling+Church+Street+Bangalore',
        quietHours: '10am – 1pm',
        peakHours: '6pm – 11pm',
      ),
      Place(
        name: 'Lulu Mall',
        type: 'Shopping & Entertainment',
        meta: 'Huge mall · Funtura amusement · Rajajinagar',
        rating: 4.4,
        hours: 'Daily 9 AM–11 PM · Sat–Sun till 12 AM',
        reviews: '59K',
        isBest: true,
        bestLabel: 'Best indoor adventure',
        mapsUrl:
            'https://maps.google.com/?q=Lulu+Mall+Rajajinagar+Bangalore',
        quietHours: '9am – 11am',
        peakHours: '5pm – 9pm',
      ),
    ],
  ),
  MoodData(
    mood: 'Social',
    emoji: '🥂',
    heading: 'Social',
    hint: 'Fun & laid-back · Statement pieces · Out with the girls',
    outfits: [
      Outfit(
        num: 'Look 01',
        title: 'Casual Chic',
        description:
            'Crop top with jeans layered with Leather Jacket. Sneakers or Heels, small shoulder bag, hoop earrings. You are the vibe.',
        imageUrls: [
          'assets/images/social_1.jpg',
        ],
      ),
      Outfit(
        num: 'Look 02',
        title: 'Girls Night Out',
        description:
            'Strappy Long Dress. Heels, layered necklaces, a shoulder bag, hair tied in bun + hoops. Effortlessly social.',
        imageUrls: [
          'assets/images/social_2.jpg',
        ],
      ),
      Outfit(
        num: 'Look 03',
        title: 'Brunch Babe',
        description:
            'White tee + blue jeans layered with medium long brown coat. A black/red pullover if it gets cool. Instagram-ready without trying.',
        imageUrls: [
         'assets/images/social_3.jpg',
        ],
      ),
    ],
    places: [
      Place(
        name: 'Church Street Social',
        type: 'Bar & Café',
        meta: 'Iconic street · Multiple spots to explore',
        hours: 'All day & night',
        reviews: '',
        isBest: true,
        bestLabel: "Bangalore's social hub",
        mapsUrl:
            'https://maps.google.com/?q=Church+Street+Bangalore',
        quietHours: '11am – 1pm',
        peakHours: '7pm – 11pm',
      ),
      Place(
        name: 'The Pet People Cafe',
        type: 'Pet Café',
        meta: 'Plant-based · Dogs welcome · HSR Layout',
        rating: 4.7,
        hours: 'Daily · 10 AM–10 PM',
        reviews: '1.2K',
        isBest: true,
        bestLabel: 'Most unique café',
        mapsUrl:
            'https://maps.google.com/?q=The+Pet+People+Cafe+HSR+Layout+Bangalore',
        quietHours: '10am – 12pm',
        peakHours: '3pm – 6pm',
      ),
      Place(
        name: 'Dialogues Cafe',
        type: 'Café & Co-work',
        meta: 'Chill vibes · Koramangala',
        rating: 4.3,
        hours: 'Daily · 9:30 AM–10 PM',
        reviews: '2.3K',
        mapsUrl:
            'https://maps.google.com/?q=Dialogues+Cafe+Koramangala+Bangalore',
        quietHours: '9am – 11am',
        peakHours: '4pm – 7pm',
      ),
      Place(
        name: 'Kried Burgers',
        type: 'Food Truck',
        meta: 'JP Nagar · Artisan burgers',
        rating: 4.1,
        hours: 'Tue–Sun · 6:30 PM–10 PM',
        reviews: '276',
        isBest: true,
        bestLabel: 'Best burger in town',
        mapsUrl:
            'https://maps.google.com/?q=Kried+Food+Truck+JP+Nagar+Bangalore',
        quietHours: '6:30pm – 7:30pm',
        peakHours: '8pm – 10pm',
      ),
      Place(
        name: 'Trippy Goat Cafe',
        type: 'Café & Bar',
        meta: 'Outdoor seating · Pet-friendly · MG Road',
        rating: 4.3,
        hours: 'Daily 10:30 AM–11:30 PM',
        reviews: '908',
        mapsUrl:
            'https://maps.google.com/?q=Trippy+Goat+Cafe+MG+Road+Bangalore',
        quietHours: '10am – 12pm',
        peakHours: '6pm – 9pm',
      ),
    ],
  ),
  MoodData(
    mood: 'No Mood',
    emoji: '🌙',
    heading: 'No Mood',
    hint: 'Just you · Breathe easy · Soft & unhurried',
    isNoMood: true,
    outfits: [
      Outfit(
        num: 'Look 01',
        title: 'Cloud Day',
        description:
        'Yoga pants and sports bra for meditation and wind down!',          
        imageUrls: [
          'assets/images/no mood_1.jpg',
        ],
      ),
      Outfit(
        num: 'Look 02',
        title: 'Gentle Morning',
        description:
            'Flowy wide-leg joggers with a ribbed tank. A shawl or light hoodie. Bare feet or slides. Warmth without effort.',
        imageUrls: [
          'assets/images/no mood_2.jpg',
        ],
      ),
      Outfit(
        num: 'Look 03',
        title: 'Cosy & Kind',
        description:
            "Your softest outfit. Oversized linen shirt, loose pants. Slip-ons. No fuss. You're going inward today.",
        imageUrls: [
          'assets/images/adventure_3.jpg',
        ],
      ),
    ],
  ),
];