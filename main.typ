#import "lib/guap-template.typ": *

#show: presentation.with(
  title: [Каталог маршрутов\ городского транспорта],
  subtitle: [Панков Василий Дмитриевич, группа М412],
  author: ("Панков Василий Дмитриевич", ),
)

#slide(title: "Постановка задачи")[
  Разработать программный продукт для ведения каталога маршрутов городского транспорта.
  
  *Основные требования:*
  - Хранение данных: Однонаправленный линейный список.
  - Персистентность: Сохранение данных между запусками (SQLite).
  - Функционал:
    - Добавление и удаление маршрутов.
    - Просмотр списка и детальной информации.
    - Поиск маршрута по номеру.
    - Сортировка списка.
    - Импорт/Экспорт данных (CSV).
]

#slide(title: "Анализ предметной области")[
  *Нумерация маршрутов* (диапазон 1-999):
  - *1-199* — Основной городской маршрут
  - *200-299* — Смешанный маршрут (город + пригороды)
  - *300-399* — Пригородный маршрут
  - *400-999* — Областной маршрут

  #v(1em)

  *Категории маршрутов:*
  - *К* — Коммерческий маршрут
  - *С* — Скоростной маршрут
  - *М* — Ночной маршрут
]

#slide(title: "Технологии")[
  #grid(
    columns: (1fr, 1fr),
    rows: (1fr, 1fr),
    gutter: 40pt,
    align(center + horizon)[
      #image("images/java-logo.png", height: 120pt)
      #v(0.5em)
      #text(size: 18pt, weight: "bold")[Java 17]
    ],
    align(center + horizon)[
      #box(width: 180pt, height: 120pt, fill: rgb("#007396"), radius: 10pt)[
        #align(center + horizon)[
          #text(size: 32pt, weight: "bold", fill: white)[JavaFX]
        ]
      ]
      #v(0.5em)
      #text(size: 18pt, weight: "bold")[JavaFX 21]
    ],
    align(center + horizon)[
      #box(width: 180pt, height: 120pt, fill: rgb("#003B57"), radius: 10pt)[
        #align(center + horizon)[
          #text(size: 28pt, weight: "bold", fill: white)[SQLite]
        ]
      ]
      #v(0.5em)
      #text(size: 18pt, weight: "bold")[SQLite]
    ],
    align(center + horizon)[
      #image("images/gradle-logo.png", height: 120pt)
      #v(0.5em)
      #text(size: 18pt, weight: "bold")[Gradle]
    ]
  )
]

#slide-text-image(
  title: "Архитектура приложения",
  [
    Использована *Clean Architecture* для разделения ответственности:
    
    - *Data Layer*: Работа с БД и моделями данных.
    - *Domain Layer*: Бизнес-логика, связный список, алгоритмы поиска и сортировки.
    - *UI Layer*: Графический интерфейс на JavaFX.
    
    Паттерн *MVVM* связывает интерфейс и логику.
  ],
  image("images/architecture.png", width: 90%),
  caption: "Слои чистой архитектуры"
)

#slide(title: "Структура проекта")[
  #align(center)[
    #image("images/components-diagram.png", height: 100%)
  ]
]

#slide(title: "База данных")[
  #align(center)[
    #image("images/db-diagram.png", height: 100%)
  ]
]

#slide(title: "Реализованные алгоритмы")[
  *Линейный поиск (Linear Search)*
  - Поиск маршрута по номеру.
  - Последовательный проход от головы списка до конца.
  - Сложность: $O(n)$.

  #v(1em)

  *Сортировка вставками (Insertion Sort)*
  - Упорядочивание маршрутов по номеру.
  - Простая реализация для однонаправленного связного списка.
  - Построение отсортированного списка путем вставки элементов на нужные позиции.
  - Сложность: $O(n^2)$, эффективна для малых объемов данных.
]

#slide(title: "Главное окно")[
  #align(center + horizon)[
    #image("images/main-screen.png", height: 100%)
  ]
]

#slide(title: "Добавление маршрута")[
  #align(center + horizon)[
    #image("images/add-route.png", height: 90%)
  ]
]

#slide(title: "Поиск маршрута")[
  #align(center + horizon)[
    #image("images/search-screen.png", height: 100%)
  ]
]

#slide(title: "Сортировка")[
  #align(center + horizon)[
    #image("images/sorted-screen.png", height: 100%)
  ]
]

#slide(title: "Управление депо")[
  #align(center + horizon)[
    #image("images/depots-screen.png", height: 100%)
  ]
]

#slide(title: "Экспорт данных")[
  #align(center + horizon)[
    #image("images/export-screen.png", height: 100%)
  ]
]

#slide(title: "Выводы")[
  *Текущее состояние:*
  - Локальное desktop-приложение, демонстрирующее минималистическую версию системы управления маршрутами.
  - Реализованы базовые структуры данных и алгоритмы в учебных целях.

  *Пути развития для глобального использования:*
  - *Разделение архитектуры*: Выделить фронтенд (web/mobile) и бэкенд (REST API).
  - *Замена БД*: Использовать PostgreSQL для лучшей производительности и масштабируемости.
  - *Усложнение структуры*: Добавить микросервисную архитектуру, кэширование, очереди сообщений.
  - *Новый функционал*: Мониторинг в реальном времени, интеграция с внешними сервисами, аналитика.
]

#final-slide(
  contacts: [
    Панков Василий Дмитриевич
    #v(0.5em)
    #text(size: 16pt, fill: gray)[
      Студент ГУАП \
      Группа М412
    ]
  ],
  qr-code: "https://github.com/pank-suai/course"
)
