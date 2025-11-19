import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

/// ------------------ ГОЛОВНИЙ ЗАСТОСУНОК ------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Меню лабораторних',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

/// ------------------ МЕНЮ ЛАБОРАТОРНИХ (6–10) ------------------
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Лабораторні роботи (6–10)'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (int i = 6; i <= 10; i++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: ElevatedButton(
                  onPressed: () {
                    if (i == 6) {
                      Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const Lab6()),
                      );
                    } else if (i == 7) {
                      Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const Lab7()),
                      );
                    } else if (i == 8) {
                      Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const Lab8()),
                      );
                    }  else if (i == 9) {
                      Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const MyLayout()),
                      );
                    } else if (i == 10) {
                      Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const PrincesListScreen()),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Лабораторна №$i ще не реалізована')),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.indigo,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Лабораторна робота №$i',
                    style: const TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              )
          ],
        ),
      ),
    );
  }
}


//Лабораторна робота 6
class Lab6 extends StatelessWidget {
  const Lab6({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Лабораторна робота№6")),
      body: Center(  // Головний контейнер
        child: Container(
          width: 400,  // g = 400  ширина всієї області фон
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20), // верхній відступ
              //  Верхній горизонтальний ряд жовтий + синій блок
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(width: 5), // n = 5 відступ зліва
                  // Жовтий блок лівий верхній
                  Container(
                    width: 150, // k = 150 ширина жовтого контейнера
                    padding: const EdgeInsets.all(8),
                    color: Colors.yellow, // фон жовтий
                    child: const Text(
                      "Ще не вмерла\nУкраїна, і\nслава, і воля,\nще нам, браття",
                      style: TextStyle(fontWeight: FontWeight.w200), // товщина шрифту = 200
                    ),
                  ),

                  const SizedBox(width: 5), // r = 3
                  //Синій блок правий верхній
                  Container(
                    width: 250, // b = 250  ширина синього контейнера
                    padding: const EdgeInsets.all(8), // фон синій
                    color: Colors.lightBlueAccent,
                    child: const Text(
                      "Згинуть наші вороженьки,\nяк роса на сонці,\nзапануєм і ми, браття, у\nсвоїй сторониі.",
                      style: TextStyle(fontWeight: FontWeight.w200), // товщина шрифту
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 200), // d = 200 вертикальна відстань між синім та нижнім білим блоками

              Row(  // Нижній білий блок у рамці
                children: [
                  const SizedBox(width: 5), // p = 5 відступ зліва
                  Container(
                    width: 250, // ширина нижнього контейнера
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black), // чорна рамка
                    ),
                    child: const Text(
                      "І покажем, що ми, браття,\нкозацького роду.",
                      style: TextStyle(fontWeight: FontWeight.w200),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20), // нижній відступ
            ],
          ),
        ),
      ),
    );
  }
}

//Лабораторна робота  7 STACK
class Lab7 extends StatelessWidget {
  const Lab7({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Лабораторна робота №7")),
      body: Center(
        child: Stack( // Stack дозволяє накладати елементи один на один
          children: [
            Container( // Жовтий фон найбільший прямокутник
              width: 300, // ширина зовнішнього шару висота зовнішнього шару
              height: 200,
              color: Colors.yellow,
            ),
            // Зелений блок
            Positioned(
              top: 22, // відступ згори a = 22 px
              left: 22,  // відступ зліва також 22 px
              child: Container(
                width: 260, // трохи менший за жовтий
                height: 160,
                color: Colors.green,
              ),
            ),
            // Синій блок
            Positioned(
              top: 22 + 32, // загальний відступ згори: як сума  a + b
              left: 22 + 32,
              child: Container(
                width: 220, // менший за зелений
                height: 125,
                color: Colors.blue,
              ),
            ),
            // Фіолетовий блкок
            Positioned(
              top: 22 + 32 + 42, // загальний вертикальний відступ + 42
              left: 22 + 32 + 42,
              child: Container(
                width: 180, // найменший
                height: 90,
                color: Colors.purple.shade200,
              ),
            ),
            // Текст зліва
            Positioned(
              left: 5, // відступ зліва
              top: 50, // вертикальна позиція
              child: RichText(
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 28,
                    color: Colors.teal,
                    fontWeight: FontWeight.bold,
                  ),
                  children: [
                    TextSpan(text: "L\n"),
                    TextSpan(text: "V\n"),
                    TextSpan(text: "I\n"),
                    TextSpan(text: "V\n"),
                  ], // перенос рядка \n
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}


//Лабораторна робота 8 CUSTOM WIDGET
class Lab8 extends StatelessWidget {
  const Lab8({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Лабораторна робота №8"),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          width: 400, // g = 400  загальна ширина
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Верхній ряд: Жовтий + Синій
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(width: 5), // n = 5 відступ зліва
                  // Жовтий блок
                  MyTextBlock(
                    width: 150, // k = 150
                    color: Colors.yellow,
                    text:
                    "Ще не вмерла\nУкраїна, і\nслава, і воля,\nще нам, браття",
                  ),

                  const SizedBox(width: 5), //r = 5 відстань між блоками
                  // Синій блок
                  MyTextBlock(
                    width: 250,
                    color: Colors.lightBlueAccent,
                    text:
                    "Згинуть наші вороженьки,\nяк роса на сонці,\nзапануєм і ми, браття, у\nсвоїй стороні.",
                  ),
                ],
              ),

              const SizedBox(height: 200), // d = 200 вертикальний відступ між рядами
              //  Нижній блок з рамкою
              Row(
                children: [
                  const SizedBox(width: 5), // p = 5 відступ зліва

                  MyTextBlock(
                    width: 250,
                    color: Colors.white,
                    text:
                    "І покажем, що ми, браття,\nкозацького роду.",
                    bordered: true,
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
// Віджет StatelessWidget
class MyTextBlock extends StatelessWidget {
  final String text; // Текст, який буде відображено
  final Color color;  // Колір фону контейнера
  final double width; // Ширина контейнера
  final bool bordered; // Наявність рамки

  const MyTextBlock({
    super.key,
    required this.text,
    required this.color,
    required this.width,
    this.bordered = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,  // Застосування ширини
      padding: const EdgeInsets.all(8), // Внутрішні відступи
      decoration: BoxDecoration(
        color: color,   // Фоновий колір
        border: bordered ? Border.all(color: Colors.black) : null,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.w200, // товщина шрифту = 200
          fontSize: 16,
        ),
      ),
    );
  }
}
//Лабораторна робота 9 StatefulWidget
class MyLayout extends StatelessWidget {
  const MyLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Лабораторна робота №9 – StatefulWidget"),
          centerTitle: true,
        ),
        body: Center(
          child: Container(
            width: 400, // g = 400 ширина всього макета
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),  // відступ зверху

                //  Верхній ряд: жовтий + синій
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(width: 5), // n = 5 відступ зліва

                    //Жовтий блок (Stateful widget)
                    MyStatefulBlock(
                      width: 150,          // k = 150
                      color: Colors.yellow, // початковий колір
                      text:
                      "Ще не вмерла\nУкраїна, і\nслава, і воля,\nще нам, браття",
                      bordered: false,
                    ),

                    const SizedBox(width: 5), // r = 5 проміжок між блоками

                    // Синій блок (Stateful widget)
                    MyStatefulBlock(
                      width: 250,          // b = 250
                      color: Colors.lightBlue.shade200,
                      text:
                      "Згинуть наші вороженьки,\nяк роса на сонці,\nзапануєм і ми, браття, у\nсвоїй сторониі.",
                      bordered: false,
                    ),
                  ],
                ),

                const SizedBox(height: 200), // d = 200  вертикальний проміжок

                // Нижній блок з рамкою
                Row(
                  children: [
                    const SizedBox(width: 5), // p = 5

                    MyStatefulBlock(
                      width: 250,
                      color: Colors.white,
                      text:
                      "І покажем, що ми, браття,\nкозацького роду.",
                      bordered: true, // рамка ввімкнена
                    ),
                  ],
                ),

                const SizedBox(height: 20), // нижній відступ
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//Віджет StatefulWidget
class MyStatefulBlock extends StatefulWidget {
  final String text; // текст, що відображається
  final Color color; // початковий колір фону
  final double width;  // ширина блоку
  final bool bordered; //  показ рамк

  const MyStatefulBlock({
    super.key,
    required this.text,
    required this.color,
    required this.width,
    this.bordered = false,
  });

  @override
  State<MyStatefulBlock> createState() => _MyStatefulBlockState();
}

class _MyStatefulBlockState extends State<MyStatefulBlock> {
  late Color currentColor; // поточний колір

  @override
  void initState() {
    super.initState();
    currentColor = widget.color; // зберігаємо початковий колір
  }

  // Метод, який змінює колір при натисканні
  void toggleColor() {
    setState(() {
      currentColor =
      currentColor == widget.color ? Colors.orange : widget.color; // Якщо вже помаранчевий  повертаємо назад
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: toggleColor, // реагує на натискання запуск зміни кольору
      child: Container(
        width: widget.width, // ширина передається через параметри
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: currentColor,  // колір, який змінюється
          border: widget.bordered
              ? Border.all(color: Colors.black, width: 2)
              : null,
        ),
        child: Text(
          widget.text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w200, // товщина шрифту = 200
          ),
        ),
      ),
    );
  }
}

//Лабораторна робота 10 LISTVIEW
// Клас, що представляє екран зі списком князів.
class PrincesListScreen extends StatelessWidget {
  const PrincesListScreen({super.key});
// Список князів
  final List<Map<String, String>> princes = const [
    {
      'name': 'Князь Олег',
      'image': 'assets/oleg.jpg',
      'info': 'Олег Віщий – один із найзагадковіших правителів Русі-України. Він очолив державу після смерті Рюрика та керував нею приблизно з 882 по 912 рік. Хоча більшість відомостей про нього походять із літописних джерел, особливо «Повісті временних літ», сучасні дослідники намагаються розділити міфи та історичну правду.'
    },
    {
      'name': 'Ігор Рюрикович',
      'image': 'assets/ihor.jpg',
      'info': 'Князь Ігор Рюрикович, відомий також як Ігор Старий, був великим київським князем, який правив з 912 по 945 роки. Його правління відзначалося як військовими походами.Під час свого правління Ігор активно встановлював дипломатичні та військові контакти з кочовими народами, зокрема з печенігами. Він організовував військові кампанії, що мали на меті забезпечення безпеки південних кордонів Русі-України.'
    },
    {
      'name': 'Княгиня Ольга',
      'image': 'assets/olha.jpg',
      'info': 'Княгиня Ольга (близько 893–969) — одна з найвідоміших постатей Київської Русі. Вона була дружиною князя Ігоря та правителькою Русі після його смерті. Ольга стала першою жінкою-правителькою, яка зуміла не лише утримати владу, але й реформувати державу, забезпечивши стабільність. Її правління стало періодом значних змін і нововведень, які вплинули на майбутнє державності Русі.'
    },
    {
      'name': 'Святослав Ігорович',
      'image': 'assets/sviatoslav.jpg',
      'info': 'Святослав Хоробрий (Святослав  Ігорович; 935–972) — Великий князь Київський (964–972). Значно розширив територію Київської Русі, провадив активну завойовницьку політику. Підкорив волзьких булгар, аланів, радимичів, вятичів, спричинив занепад Хазарського каганату та Першого Болгарського царства.'
    },
    {
      'name': 'Володимир Великий',
      'image': 'assets/volodymyr.jpg',
      'info': 'Князь Володимир Великий по праву вважається одним з найвидатніших правителів Київської Русі.За часів його князювання були проведені кардинальні реформи у всіх сферах життя держави, він зміг не лише побудувати сильну монархію, а й нарешті поставити крапку в «цивілізаційному виборі» країни, впровадивши християнство.'
    },
    {
      'name': 'Ярослав Мудрий',
      'image': 'assets/yaroslav.jpg',
      'info': 'Ярослав Мудрий — видатний правитель Київської Русі, відомий тим, що заснував перший збірник законів "Руська Правда", сприяв розвитку освіти та культури, а також побудував Софійський собор та Золоті ворота в Києві.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Князі Київської Русі'),// Заголовок панелі
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: princes.length,
        itemBuilder: (context, index) {// Функція яка будує кожен окремий елемент списку
          final prince = princes[index]; // Отримання даних про поточного князя
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: Image.asset(prince['image']!, width: 60, fit: BoxFit.cover),
              title: Text(
                prince['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              onTap: () { // При натисканні на елемент нове вікно
                Navigator.push( // Navigator.push виконує перехід на новий екран
                  context,
                  MaterialPageRoute(
                    builder: (_) => PrinceDetailScreen(prince: prince),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
// Клас, що представляє екран із детальною інформацією про князя
class PrinceDetailScreen extends StatelessWidget {
  final Map<String, String> prince;

  const PrinceDetailScreen({super.key, required this.prince});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(prince['name']!)),//Використання імені князя для заголовка
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.asset(prince['image']!, height: 220, fit: BoxFit.cover),// Відображення основного зображення князя
            const SizedBox(height: 20),
            Text( // Повний текст опису повний опис князя
              prince['info']!,
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}
