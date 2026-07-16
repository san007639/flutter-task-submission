import 'dart:math';

import '../../domain/entities/user_profile.dart';

class HomeUserModel extends UserProfile {
  HomeUserModel({
    required super.id,
    required super.name,
    required super.firstName,
    required super.lastName,
    required super.age,
    required super.city,
    required super.country,
    required super.distanceKm,
    required super.imageUrl,
    required super.jobTitle,
    required super.height,
    required super.relationshipGoal,
    required super.bio,
    required super.education,
    required super.workStyle,
    required super.ambitionLevel,
    required super.loveLanguage,
    required super.religion,
    required super.interestedIn,
    required super.zodiac,
    required super.motherTongue,
    required super.interests,
    required super.matchPercent,
    required super.trustPercent,
    required super.replyTime,
    required super.videoTitle,
  });

  factory HomeUserModel.fromJson(Map<String, dynamic> json) {
    final nameData = Map<String, dynamic>.from(json['name'] as Map<String, dynamic>? ?? {});
    final locationData = Map<String, dynamic>.from(json['location'] as Map<String, dynamic>? ?? {});
    final pictureData = Map<String, dynamic>.from(json['picture'] as Map<String, dynamic>? ?? {});
    final dobData = Map<String, dynamic>.from(json['dob'] as Map<String, dynamic>? ?? {});
    final loginData = Map<String, dynamic>.from(json['login'] as Map<String, dynamic>? ?? {});

    final firstName = nameData['first']?.toString() ?? 'Alex';
    final lastName = nameData['last']?.toString() ?? 'Rivera';
    final id = loginData['uuid']?.toString() ?? '$firstName-$lastName';
    final random = Random(id.hashCode);
    final interests = <String>[
      'Travel',
      'Coffee',
      'Trekking',
      'Books',
      'Yoga',
      'Photography',
      'Cooking',
      'Design',
      'Wellness',
      'Music',
    ]..shuffle(random);
    final workStyles = ['Balanced', 'Ambitious', 'Creative', 'Driven'];
    final ambitions = ['Growth seeker', 'Future builder', 'World explorer', 'Dream chaser'];
    final loveLanguages = ['Quality time', 'Words of affirmation', 'Acts of service', 'Physical touch'];
    final religions = ['Open-minded', 'Spiritual', 'Curious', 'Free spirit'];
    final interestedIns = ['Serious relationship', 'Long term', 'New connections', 'Meaningful conversations'];
    final zodiacs = ['Leo', 'Gemini', 'Libra', 'Scorpio', 'Aries', 'Pisces'];
    final languages = ['English', 'Hindi', 'Spanish', 'French', 'Tamil', 'Bengali'];

    final matchPercent = 70 + random.nextInt(30);
    final trustPercent = 85 + random.nextInt(15);
    final replyTime = '~${1 + random.nextInt(7)}m Reply';
    final distanceKm = 1 + random.nextInt(10);

    return HomeUserModel(
      id: id,
      name: '$firstName $lastName',
      firstName: firstName,
      lastName: lastName,
      age: (dobData['age'] as int?) ?? 24,
      city: locationData['city']?.toString() ?? 'Mumbai',
      country: locationData['country']?.toString() ?? 'India',
      distanceKm: distanceKm,
      imageUrl: pictureData['large']?.toString() ?? 'https://via.placeholder.com/400',
      jobTitle: ['Creative Lead', 'Product Designer', 'Marketing Manager', 'Content Strategist', 'Brand Curator'][random.nextInt(5)],
      height: "${5 + random.nextInt(2)}'${4 + random.nextInt(10)}\" (${150 + random.nextInt(35)} cm)",
      relationshipGoal: interestedIns[random.nextInt(interestedIns.length)],
      bio: 'Outgoing, thoughtful, and eager to explore great conversations over coffee or city nights.',
      education: ['MBA', 'B.Tech', 'B.Des', 'MFA', 'BBA'][random.nextInt(5)],
      workStyle: workStyles[random.nextInt(workStyles.length)],
      ambitionLevel: ambitions[random.nextInt(ambitions.length)],
      loveLanguage: loveLanguages[random.nextInt(loveLanguages.length)],
      religion: religions[random.nextInt(religions.length)],
      interestedIn: interestedIns[random.nextInt(interestedIns.length)],
      zodiac: zodiacs[random.nextInt(zodiacs.length)],
      motherTongue: languages[random.nextInt(languages.length)],
      interests: interests.take(6).toList(),
      matchPercent: matchPercent,
      trustPercent: trustPercent,
      replyTime: replyTime,
      videoTitle: 'Video intro - 0:28',
    );
  }
}
