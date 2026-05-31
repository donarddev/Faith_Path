import 'package:faith_path/data/models/saint_model.dart';

class SampleSaints {
  SampleSaints._();

  static const List<Saint> saints = [
    Saint(
      id: '1',
      name: 'St. Francis of Assisi',
      feastDay: 'October 4',
      biography:
          'Francis renounced wealth to follow Christ in poverty, joy, and love for all creation. He rebuilt the Church through humility and service to the poor.',
      virtue: 'Humility and joy',
      lifeLesson: 'True happiness is found in simplicity and love of God and neighbor.',
      prayer:
          'St. Francis, help me to live with a humble heart and to see Christ in every person I meet. Amen.',
    ),
    Saint(
      id: '2',
      name: 'St. Thérèse of Lisieux',
      feastDay: 'October 1',
      biography:
          'Known as the Little Flower, Thérèse offered her small daily acts with great love, teaching the "little way" of spiritual childhood.',
      virtue: 'Trust and simplicity',
      lifeLesson: 'Holiness is possible through small acts of love done with great faith.',
      prayer:
          'St. Thérèse, teach me to trust God in little things and to love without counting the cost. Amen.',
    ),
    Saint(
      id: '3',
      name: 'St. Augustine',
      feastDay: 'August 28',
      biography:
          'Once far from God, Augustine became a bishop and doctor of the Church. His writings express a restless heart finding rest in God.',
      virtue: 'Conversion and wisdom',
      lifeLesson: 'God can transform any life that sincerely seeks Him.',
      prayer:
          'St. Augustine, guide my mind and heart to seek God above all else. Amen.',
    ),
    Saint(
      id: '4',
      name: 'St. John Paul II',
      feastDay: 'October 22',
      biography:
          'Pope and saint who defended human dignity, encouraged youth, and proclaimed the Gospel with courage across the world.',
      virtue: 'Courage and hope',
      lifeLesson: 'Do not be afraid to open wide the doors to Christ.',
      prayer:
          'St. John Paul II, help me to live with hope and to witness to Christ with courage. Amen.',
    ),
    Saint(
      id: '5',
      name: 'St. Pedro Calungsod',
      feastDay: 'April 2',
      biography:
          'A young Filipino catechist martyred in Guam while sharing the faith with generosity and youthful zeal.',
      virtue: 'Zeal and fidelity',
      lifeLesson: 'Young people can be powerful witnesses of Christ.',
      prayer:
          'St. Pedro Calungsod, inspire me to share my faith with joy and courage. Amen.',
    ),
    Saint(
      id: '6',
      name: 'St. Lorenzo Ruiz',
      feastDay: 'September 28',
      biography:
          'The first Filipino saint, Lorenzo remained faithful to Christ even through great suffering and martyrdom in Japan.',
      virtue: 'Faithfulness under trial',
      lifeLesson: 'Stand firm in faith, even when it is costly.',
      prayer:
          'St. Lorenzo Ruiz, strengthen my faith and help me remain loyal to Christ. Amen.',
    ),
    Saint(
      id: '7',
      name: 'St. Teresa of Calcutta',
      feastDay: 'September 5',
      biography:
          'Mother Teresa served the poorest of the poor, seeing Christ in every person she met with tenderness and dedication.',
      virtue: 'Charity and service',
      lifeLesson: 'Do small things with great love.',
      prayer:
          'St. Teresa, open my eyes to see Christ in those who suffer and help me serve with love. Amen.',
    ),
  ];

  static Saint get saintOfTheDay {
    final dayIndex = DateTime.now().day % saints.length;
    return saints[dayIndex];
  }
}
