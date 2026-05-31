import 'package:faith_path/data/models/prayer_model.dart';

class SamplePrayers {
  SamplePrayers._();

  static const List<Prayer> prayers = [
    Prayer(
      id: '1',
      title: 'Morning Offering',
      category: 'Morning Prayer',
      description: 'Offer your day to God at sunrise.',
      fullText:
          'O Jesus, through the Immaculate Heart of Mary, I offer You my prayers, works, joys, and sufferings of this day for all the intentions of Your Sacred Heart, in union with the Holy Sacrifice of the Mass throughout the world, in reparation for my sins, for the intentions of all my relatives and friends, and in particular for the intentions of the Holy Father. Amen.',
    ),
    Prayer(
      id: '2',
      title: 'Evening Prayer of Thanks',
      category: 'Evening Prayer',
      description: 'Close your day with gratitude.',
      fullText:
          'Lord, thank You for the blessings of this day. Forgive me where I have failed, and grant me peaceful rest. Watch over my loved ones and all who are in need. Mary, Mother of God, pray for us. Amen.',
    ),
    Prayer(
      id: '3',
      title: 'Prayer Before Exam',
      category: 'Prayer Before Exam',
      description: 'Seek wisdom and calm before studying or tests.',
      fullText:
          'Holy Spirit, grant me wisdom, focus, and peace. Help me to do my best and to trust in God\'s plan. St. Joseph of Cupertino, pray for me. St. Thomas Aquinas, pray for me. Amen.',
    ),
    Prayer(
      id: '4',
      title: 'Prayer for Family',
      category: 'Prayer for Family',
      description: 'Lift your family to God\'s care.',
      fullText:
          'Heavenly Father, bless my family. Protect us, guide us, and help us to love one another as You love us. May our home be a place of peace, forgiveness, and faith. Through Christ our Lord. Amen.',
    ),
    Prayer(
      id: '5',
      title: 'Prayer for Guidance',
      category: 'Prayer for Guidance',
      description: 'Ask God for direction in decisions.',
      fullText:
          'Lord, I do not know what lies ahead. Guide my steps, open my heart to Your will, and give me courage to follow where You lead. Mary, Seat of Wisdom, pray for me. Amen.',
    ),
    Prayer(
      id: '6',
      title: 'Prayer for Healing',
      category: 'Prayer for Healing',
      description: 'Pray for physical, emotional, or spiritual healing.',
      fullText:
          'Lord Jesus, Divine Physician, I bring before You those who are sick or suffering. Comfort them, strengthen them, and grant healing according to Your holy will. May they feel Your loving presence. Amen.',
    ),
    Prayer(
      id: '7',
      title: 'Prayer of Gratitude',
      category: 'Prayer of Gratitude',
      description: 'Thank God for His many gifts.',
      fullText:
          'Gracious God, thank You for life, faith, family, and every blessing I often take for granted. Teach me to live with a grateful heart each day. Amen.',
    ),
    Prayer(
      id: '8',
      title: 'Act of Contrition',
      category: 'Act of Contrition',
      description: 'Express sorrow for sin and desire for conversion.',
      fullText:
          'O my God, I am heartily sorry for having offended You, and I detest all my sins because of Your just punishments, but most of all because they offend You, my God, Who are all-good and deserving of all my love. I firmly resolve, with the help of Your grace, to sin no more and to avoid the near occasion of sin. Amen.',
    ),
    Prayer(
      id: '9',
      title: 'Prayer to the Holy Spirit',
      category: 'Prayer to the Holy Spirit',
      description: 'Invite the Spirit into your heart.',
      fullText:
          'Come, Holy Spirit, fill the hearts of Your faithful and enkindle in them the fire of Your love. Send forth Your Spirit and they shall be created, and You shall renew the face of the earth. Amen.',
    ),
    Prayer(
      id: '10',
      title: 'Grace Before Meals',
      category: 'Prayer Before Meals',
      description: 'Bless your food and those who prepared it.',
      fullText:
          'Bless us, O Lord, and these Your gifts, which we are about to receive from Your bounty, through Christ our Lord. Amen.',
    ),
    Prayer(
      id: '11',
      title: 'Angel of God',
      category: 'Morning Prayer',
      description: 'A short prayer to your guardian angel.',
      fullText:
          'Angel of God, my guardian dear, to whom God\'s love commits me here, ever this day be at my side, to light and guard, to rule and guide. Amen.',
    ),
    Prayer(
      id: '12',
      title: 'Memorare',
      category: 'Prayer for Guidance',
      description: 'Trust in Mary\'s intercession.',
      fullText:
          'Remember, O most gracious Virgin Mary, that never was it known that anyone who fled to thy protection, implored thy help, or sought thy intercession was left unaided. Inspired by this confidence, I fly unto thee, O Virgin of virgins, my Mother. To thee do I come, before thee I stand, sinful and sorrowful. O Mother of the Word Incarnate, despise not my petitions, but in thy mercy hear and answer me. Amen.',
    ),
  ];

  static List<String> get categories {
    return prayers.map((p) => p.category).toSet().toList()..sort();
  }
}
