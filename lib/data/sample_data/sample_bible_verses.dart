import 'package:faith_path/data/models/bible_verse_model.dart';

class SampleBibleVerses {
  SampleBibleVerses._();

  static const List<BibleVerse> verses = [
    BibleVerse(
      id: '1',
      text: 'Trust in the Lord with all your heart.',
      reference: 'Proverbs 3:5',
      reflection:
          'This verse reminds us to depend on God especially during uncertain moments.',
      application: 'Today, offer one worry to God in prayer.',
    ),
    BibleVerse(
      id: '2',
      text: 'Be still, and know that I am God.',
      reference: 'Psalm 46:10',
      reflection:
          'In a busy world, God invites us to quiet our hearts and rest in His presence.',
      application: 'Spend five minutes in silence before God today.',
    ),
    BibleVerse(
      id: '3',
      text: 'I can do all things through Christ who strengthens me.',
      reference: 'Philippians 4:13',
      reflection:
          'Our strength does not come from ourselves alone, but from union with Christ.',
      application: 'When you face a challenge today, pray before you act.',
    ),
    BibleVerse(
      id: '4',
      text: 'The Lord is my shepherd; I shall not want.',
      reference: 'Psalm 23:1',
      reflection:
          'God guides, protects, and provides for those who belong to Him.',
      application: 'Thank God for one way He has cared for you this week.',
    ),
    BibleVerse(
      id: '5',
      text: 'Love one another as I have loved you.',
      reference: 'John 15:12',
      reflection:
          'Christ calls us to self-giving love, especially toward those who are difficult to love.',
      application: 'Perform one kind act for someone without expecting return.',
    ),
    BibleVerse(
      id: '6',
      text: 'Ask, and it will be given to you; seek, and you will find.',
      reference: 'Matthew 7:7',
      reflection:
          'God welcomes our prayers and desires a relationship of trust with us.',
      application: 'Bring one deep intention to God in prayer tonight.',
    ),
    BibleVerse(
      id: '7',
      text: 'Come to me, all you who are weary and burdened, and I will give you rest.',
      reference: 'Matthew 11:28',
      reflection:
          'Jesus offers peace not as escape from life, but as strength within it.',
      application: 'When stressed today, pause and whisper a short prayer to Jesus.',
    ),
    BibleVerse(
      id: '8',
      text: 'Rejoice in the Lord always. I will say it again: Rejoice!',
      reference: 'Philippians 4:4',
      reflection:
          'Christian joy is rooted in God\'s faithfulness, not in perfect circumstances.',
      application: 'Name three blessings aloud and thank God for them.',
    ),
    BibleVerse(
      id: '9',
      text: 'Let your light shine before others, that they may see your good deeds.',
      reference: 'Matthew 5:16',
      reflection:
          'Faith is meant to be lived visibly through humble acts of love.',
      application: 'Look for one way to serve or encourage someone today.',
    ),
    BibleVerse(
      id: '10',
      text: 'For God so loved the world that he gave his only Son.',
      reference: 'John 3:16',
      reflection:
          'God\'s love is generous, sacrificial, and offered to every person.',
      application: 'Reflect on the cross for a moment and thank Jesus for His love.',
    ),
    BibleVerse(
      id: '11',
      text: 'Do not be afraid, for I am with you.',
      reference: 'Isaiah 41:10',
      reflection:
          'Fear loses power when we remember that God remains near.',
      application: 'When fear arises today, repeat this verse slowly as a prayer.',
    ),
    BibleVerse(
      id: '12',
      text: 'Blessed are the peacemakers, for they will be called children of God.',
      reference: 'Matthew 5:9',
      reflection:
          'Peacemaking is a holy work that heals relationships and communities.',
      application: 'Choose reconciliation or gentleness in one conversation today.',
    ),
  ];

  static BibleVerse get dailyVerse {
    final dayIndex = DateTime.now().day % verses.length;
    return verses[dayIndex];
  }
}
