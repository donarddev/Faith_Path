import 'package:faith_path/data/models/rosary_mystery_model.dart';

class SampleRosaryMysteries {
  SampleRosaryMysteries._();

  static const List<RosaryMystery> mysteries = [
    RosaryMystery(
      id: 'joyful',
      name: 'Joyful Mysteries',
      dayPrayed: 'Monday & Saturday',
      decades: [
        RosaryDecade(
          title: 'The Annunciation',
          reflection: 'Mary says yes to God\'s plan with trust and humility.',
        ),
        RosaryDecade(
          title: 'The Visitation',
          reflection: 'Mary brings Christ to Elizabeth in loving service.',
        ),
        RosaryDecade(
          title: 'The Nativity',
          reflection: 'Jesus is born in poverty; heaven meets earth in humility.',
        ),
        RosaryDecade(
          title: 'The Presentation',
          reflection: 'The Holy Family offers Jesus to the Father in the Temple.',
        ),
        RosaryDecade(
          title: 'Finding Jesus in the Temple',
          reflection: 'Jesus is found after anxious searching; God\'s ways are sure.',
        ),
      ],
    ),
    RosaryMystery(
      id: 'sorrowful',
      name: 'Sorrowful Mysteries',
      dayPrayed: 'Tuesday & Friday',
      decades: [
        RosaryDecade(
          title: 'The Agony in the Garden',
          reflection: 'Jesus accepts the Father\'s will in deep prayer and suffering.',
        ),
        RosaryDecade(
          title: 'The Scourging at the Pillar',
          reflection: 'Christ suffers bodily for our healing and redemption.',
        ),
        RosaryDecade(
          title: 'The Crowning with Thorns',
          reflection: 'Jesus is mocked, yet remains King of love and truth.',
        ),
        RosaryDecade(
          title: 'The Carrying of the Cross',
          reflection: 'Jesus walks the way of the cross with us in our burdens.',
        ),
        RosaryDecade(
          title: 'The Crucifixion',
          reflection: 'On the cross, Christ offers His life for the salvation of the world.',
        ),
      ],
    ),
    RosaryMystery(
      id: 'glorious',
      name: 'Glorious Mysteries',
      dayPrayed: 'Wednesday & Sunday',
      decades: [
        RosaryDecade(
          title: 'The Resurrection',
          reflection: 'Christ rises; death is conquered and hope is born.',
        ),
        RosaryDecade(
          title: 'The Ascension',
          reflection: 'Jesus returns to the Father and prepares a place for us.',
        ),
        RosaryDecade(
          title: 'The Descent of the Holy Spirit',
          reflection: 'The Spirit strengthens the Church to proclaim the Gospel.',
        ),
        RosaryDecade(
          title: 'The Assumption of Mary',
          reflection: 'Mary is taken body and soul into heaven, sign of our hope.',
        ),
        RosaryDecade(
          title: 'The Coronation of Mary',
          reflection: 'Mary is crowned Queen; she leads us to her Son.',
        ),
      ],
    ),
    RosaryMystery(
      id: 'luminous',
      name: 'Luminous Mysteries',
      dayPrayed: 'Thursday',
      decades: [
        RosaryDecade(
          title: 'The Baptism of Jesus',
          reflection: 'The Father declares Jesus His beloved Son.',
        ),
        RosaryDecade(
          title: 'The Wedding at Cana',
          reflection: 'Mary intercedes; Jesus reveals His glory in a humble feast.',
        ),
        RosaryDecade(
          title: 'The Proclamation of the Kingdom',
          reflection: 'Jesus calls us to repentance and trust in the Gospel.',
        ),
        RosaryDecade(
          title: 'The Transfiguration',
          reflection: 'Christ\'s divinity shines forth; listen to Him.',
        ),
        RosaryDecade(
          title: 'The Institution of the Eucharist',
          reflection: 'Jesus gives Himself in the Eucharist, food for our journey.',
        ),
      ],
    ),
  ];

  static List<String> get rosarySteps => [
        'Sign of the Cross',
        'Apostles\' Creed',
        'Our Father',
        'Three Hail Marys',
        'Glory Be',
        'First Mystery — Announce the mystery, then pray Our Father',
        'Ten Hail Marys',
        'Glory Be',
        'Fatima Prayer: O my Jesus, forgive us our sins...',
        'Second Mystery — Our Father, Ten Hail Marys, Glory Be, Fatima Prayer',
        'Third Mystery — Our Father, Ten Hail Marys, Glory Be, Fatima Prayer',
        'Fourth Mystery — Our Father, Ten Hail Marys, Glory Be, Fatima Prayer',
        'Fifth Mystery — Our Father, Ten Hail Marys, Glory Be, Fatima Prayer',
        'Hail Holy Queen',
        'Sign of the Cross',
      ];
}
