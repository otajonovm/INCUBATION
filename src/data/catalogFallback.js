// Local mirror of supabase/seed_demo.sql, used when the catalog tables are missing or empty.
// `localCatalog` returns the same shapes as src/services/departmentApi.js.

const L = (uz, ru, en) => ({ uz, ru, en })

const tags = [
  { id: 'ai', slug: 'ai', name: L('Sunʼiy intellekt', 'Искусственный интеллект', 'Artificial intelligence') },
  { id: 'machine-learning', slug: 'machine-learning', name: L('Mashinali oʻqitish', 'Машинное обучение', 'Machine learning') },
  { id: 'computer-vision', slug: 'computer-vision', name: L('Kompyuter koʻrishi', 'Компьютерное зрение', 'Computer vision') },
  { id: 'nlp', slug: 'nlp', name: L('Tabiiy tilni qayta ishlash', 'Обработка естественного языка', 'Natural language processing') },
  { id: 'cybersecurity', slug: 'cybersecurity', name: L('Kiberxavfsizlik', 'Кибербезопасность', 'Cybersecurity') },
  { id: 'cryptography', slug: 'cryptography', name: L('Kriptografiya', 'Криптография', 'Cryptography') },
  { id: 'iot', slug: 'iot', name: L('Narsalar interneti', 'Интернет вещей', 'Internet of Things') },
  { id: 'agritech', slug: 'agritech', name: L('Agrotexnologiyalar', 'Агротехнологии', 'Agritech') },
  { id: 'data-science', slug: 'data-science', name: L('Maʼlumotlar tahlili', 'Наука о данных', 'Data science') },
  { id: 'big-data', slug: 'big-data', name: L('Katta maʼlumotlar', 'Большие данные', 'Big data') },
  { id: 'healthtech', slug: 'healthtech', name: L('Tibbiyot texnologiyalari', 'Медицинские технологии', 'Healthtech') },
  { id: 'smart-city', slug: 'smart-city', name: L('Aqlli shahar', 'Умный город', 'Smart city') },
  { id: 'telecom', slug: 'telecom', name: L('Telekommunikatsiyalar', 'Телекоммуникации', 'Telecommunications') },
]

const labs = [
  {
    id: 'ai-lab',
    slug: 'ai-lab',
    name: L('Sunʼiy intellekt laboratoriyasi', 'Лаборатория искусственного интеллекта', 'Artificial Intelligence Lab'),
    description: L(
      'Kompyuter koʻrishi, oʻzbek tili uchun tabiiy tilni qayta ishlash va mashinali oʻqitish modellari ustida tadqiqotlar.',
      'Исследования в области компьютерного зрения, обработки узбекского языка и моделей машинного обучения.',
      'Research in computer vision, Uzbek natural language processing and machine learning models.',
    ),
    equipment: {
      uz: ['4×NVIDIA A100 GPU-server', 'Maʼlumotlarni belgilash stansiyalari', 'Stereo kameralar toʻplami'],
      ru: ['GPU-сервер 4×NVIDIA A100', 'Станции разметки данных', 'Комплект стереокамер'],
      en: ['4×NVIDIA A100 GPU server', 'Data labeling workstations', 'Stereo camera kit'],
    },
    open_for_partnership: true,
    image_url: 'https://images.unsplash.com/photo-1485827404703-89b55fcc595e?auto=format&fit=crop&w=1200&q=70',
    contact_email: 'ai-lab@tuit.uz',
    head_professor_id: 'aliyev-bahodir',
    tag_ids: ['ai', 'machine-learning', 'computer-vision', 'nlp'],
  },
  {
    id: 'cybersecurity-lab',
    slug: 'cybersecurity-lab',
    name: L('Kiberxavfsizlik laboratoriyasi', 'Лаборатория кибербезопасности', 'Cybersecurity Lab'),
    description: L(
      'Tarmoq hujumlarini aniqlash, kriptografik protokollar va axborot tizimlari xavfsizligini audit qilish.',
      'Обнаружение сетевых атак, криптографические протоколы и аудит безопасности информационных систем.',
      'Network intrusion detection, cryptographic protocols and security auditing of information systems.',
    ),
    equipment: {
      uz: ['Kiberpoligon (cyber range)', 'SIEM tizimi', 'Apparat xavfsizlik modullari (HSM)'],
      ru: ['Киберполигон (cyber range)', 'SIEM-система', 'Аппаратные модули безопасности (HSM)'],
      en: ['Cyber range', 'SIEM platform', 'Hardware security modules (HSM)'],
    },
    open_for_partnership: true,
    image_url: 'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?auto=format&fit=crop&w=1200&q=70',
    contact_email: 'cyberlab@tuit.uz',
    head_professor_id: 'tursunov-jasur',
    tag_ids: ['cybersecurity', 'cryptography'],
  },
  {
    id: 'iot-lab',
    slug: 'iot-lab',
    name: L('Narsalar interneti (IoT) laboratoriyasi', 'Лаборатория Интернета вещей (IoT)', 'Internet of Things (IoT) Lab'),
    description: L(
      'Aqlli qishloq xoʻjaligi, aqlli shahar va sanoat monitoringi uchun sensor tarmoqlari va qurilmalar.',
      'Сенсорные сети и устройства для умного сельского хозяйства, умного города и промышленного мониторинга.',
      'Sensor networks and devices for smart agriculture, smart cities and industrial monitoring.',
    ),
    equipment: {
      uz: ['LoRaWAN shlyuzlari', 'ESP32 va STM32 ishlab chiqish platalari', '3D printer'],
      ru: ['Шлюзы LoRaWAN', 'Отладочные платы ESP32 и STM32', '3D-принтер'],
      en: ['LoRaWAN gateways', 'ESP32 and STM32 dev boards', '3D printer'],
    },
    open_for_partnership: true,
    image_url: 'https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&w=1200&q=70',
    contact_email: 'iot-lab@tuit.uz',
    head_professor_id: 'rahimov-otabek',
    tag_ids: ['iot', 'agritech', 'smart-city', 'telecom'],
  },
  {
    id: 'data-science-lab',
    slug: 'data-science-lab',
    name: L('Maʼlumotlar tahlili (Data Science) laboratoriyasi', 'Лаборатория анализа данных (Data Science)', 'Data Science Lab'),
    description: L(
      'Katta hajmdagi maʼlumotlarni tahlil qilish, prognozlash va qaror qabul qilishni qoʻllab-quvvatlash tizimlari.',
      'Анализ больших данных, прогнозирование и системы поддержки принятия решений.',
      'Big data analytics, forecasting and decision support systems.',
    ),
    equipment: {
      uz: ['Hadoop/Spark klasteri', 'BI vizualizatsiya stansiyalari'],
      ru: ['Кластер Hadoop/Spark', 'Станции BI-визуализации'],
      en: ['Hadoop/Spark cluster', 'BI visualization stations'],
    },
    open_for_partnership: false,
    image_url: 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&w=1200&q=70',
    contact_email: 'datalab@tuit.uz',
    head_professor_id: 'ergashev-sardor',
    tag_ids: ['data-science', 'big-data', 'machine-learning'],
  },
]

const DSC_PROFESSOR = L('Texnika fanlari doktori (DSc), professor', 'Доктор технических наук (DSc), профессор', 'Doctor of Technical Sciences (DSc), Professor')
const PHD_DOCENT = L('Falsafa doktori (PhD), dotsent', 'Доктор философии (PhD), доцент', 'PhD, Associate Professor')
const LAB_HEAD = L('Laboratoriya mudiri', 'Заведующий лабораторией', 'Head of Laboratory')

const professors = [
  {
    id: 'aliyev-bahodir',
    slug: 'aliyev-bahodir',
    full_name: 'Aliyev Bahodir Toʻlqinovich',
    academic_degree: DSC_PROFESSOR,
    position: LAB_HEAD,
    research_interests: {
      uz: ['Chuqur oʻqitish', 'Kompyuter koʻrishi', 'Tibbiy tasvirlarni tahlil qilish'],
      ru: ['Глубокое обучение', 'Компьютерное зрение', 'Анализ медицинских изображений'],
      en: ['Deep learning', 'Computer vision', 'Medical image analysis'],
    },
    bio: L('Sunʼiy intellekt sohasida 80 dan ortiq ilmiy maqola muallifi.', 'Автор более 80 научных статей в области искусственного интеллекта.', 'Author of more than 80 papers on artificial intelligence.'),
    lab_id: 'ai-lab',
    email: 'b.aliyev@tuit.uz',
    phone: null,
    photo_url: null,
    tag_ids: ['ai', 'computer-vision', 'healthtech'],
  },
  {
    id: 'karimova-dilnoza',
    slug: 'karimova-dilnoza',
    full_name: 'Karimova Dilnoza Rustamovna',
    academic_degree: PHD_DOCENT,
    position: L('Yetakchi ilmiy xodim', 'Ведущий научный сотрудник', 'Lead Researcher'),
    research_interests: {
      uz: ['Tabiiy tilni qayta ishlash', 'Oʻzbek tili korpusi', 'Nutqni tanish'],
      ru: ['Обработка естественного языка', 'Корпус узбекского языка', 'Распознавание речи'],
      en: ['Natural language processing', 'Uzbek language corpus', 'Speech recognition'],
    },
    bio: L('Oʻzbek tili uchun ochiq NLP vositalarini ishlab chiquvchi guruh rahbari.', 'Руководитель группы по разработке открытых NLP-инструментов для узбекского языка.', 'Leads a team building open NLP tools for the Uzbek language.'),
    lab_id: 'ai-lab',
    email: 'd.karimova@tuit.uz',
    phone: null,
    photo_url: null,
    tag_ids: ['ai', 'nlp'],
  },
  {
    id: 'tursunov-jasur',
    slug: 'tursunov-jasur',
    full_name: 'Tursunov Jasur Akramovich',
    academic_degree: DSC_PROFESSOR,
    position: LAB_HEAD,
    research_interests: {
      uz: ['Kriptografiya', 'Tarmoq xavfsizligi', 'Hujumlarni aniqlash tizimlari'],
      ru: ['Криптография', 'Сетевая безопасность', 'Системы обнаружения вторжений'],
      en: ['Cryptography', 'Network security', 'Intrusion detection systems'],
    },
    bio: L('Milliy kriptografik standartlarni ishlab chiqishda ishtirok etgan.', 'Участвовал в разработке национальных криптографических стандартов.', 'Contributed to national cryptographic standards.'),
    lab_id: 'cybersecurity-lab',
    email: 'j.tursunov@tuit.uz',
    phone: null,
    photo_url: null,
    tag_ids: ['cybersecurity', 'cryptography'],
  },
  {
    id: 'nazarova-malika',
    slug: 'nazarova-malika',
    full_name: 'Nazarova Malika Shuhratovna',
    academic_degree: L('Falsafa doktori (PhD)', 'Доктор философии (PhD)', 'PhD'),
    position: L('Katta ilmiy xodim', 'Старший научный сотрудник', 'Senior Researcher'),
    research_interests: {
      uz: ['Zararli dasturlarni tahlil qilish', 'Mashinali oʻqitish xavfsizlikda', 'Raqamli kriminalistika'],
      ru: ['Анализ вредоносного ПО', 'Машинное обучение в безопасности', 'Цифровая криминалистика'],
      en: ['Malware analysis', 'Machine learning for security', 'Digital forensics'],
    },
    bio: L('CTF musobaqalarida talabalar jamoasining murabbiyi.', 'Тренер студенческой команды по CTF.', 'Coaches the university CTF team.'),
    lab_id: 'cybersecurity-lab',
    email: 'm.nazarova@tuit.uz',
    phone: null,
    photo_url: null,
    tag_ids: ['cybersecurity', 'machine-learning'],
  },
  {
    id: 'rahimov-otabek',
    slug: 'rahimov-otabek',
    full_name: 'Rahimov Otabek Ilhomovich',
    academic_degree: PHD_DOCENT,
    position: LAB_HEAD,
    research_interests: {
      uz: ['Simsiz sensor tarmoqlari', 'Aqlli qishloq xoʻjaligi', 'Chekka hisoblash (edge computing)'],
      ru: ['Беспроводные сенсорные сети', 'Умное сельское хозяйство', 'Граничные вычисления'],
      en: ['Wireless sensor networks', 'Smart agriculture', 'Edge computing'],
    },
    bio: L('Fargʻona vodiysida aqlli sugʻorish tizimlarini joriy etish loyihalari rahbari.', 'Руководитель проектов по внедрению умного орошения в Ферганской долине.', 'Leads smart irrigation deployments in the Fergana Valley.'),
    lab_id: 'iot-lab',
    email: 'o.rahimov@tuit.uz',
    phone: null,
    photo_url: null,
    tag_ids: ['iot', 'agritech', 'telecom'],
  },
  {
    id: 'ergashev-sardor',
    slug: 'ergashev-sardor',
    full_name: 'Ergashev Sardor Baxromovich',
    academic_degree: PHD_DOCENT,
    position: LAB_HEAD,
    research_interests: {
      uz: ['Katta maʼlumotlar', 'Vaqt qatorlarini prognozlash', 'Biznes-analitika'],
      ru: ['Большие данные', 'Прогнозирование временных рядов', 'Бизнес-аналитика'],
      en: ['Big data', 'Time series forecasting', 'Business analytics'],
    },
    bio: L('Davlat idoralari uchun analitik panellar ishlab chiqish tajribasiga ega.', 'Имеет опыт разработки аналитических панелей для госорганов.', 'Experienced in building analytics dashboards for government agencies.'),
    lab_id: 'data-science-lab',
    email: 's.ergashev@tuit.uz',
    phone: null,
    photo_url: null,
    tag_ids: ['data-science', 'big-data', 'smart-city'],
  },
]

const projects = [
  {
    id: 'agro-yield-analytics',
    slug: 'agro-yield-analytics',
    title: L('AgroData — hosildorlikni bashorat qilish platformasi', 'AgroData — платформа прогнозирования урожайности', 'AgroData — crop yield prediction platform'),
    description: L('Sunʼiy yoʻldosh tasvirlari va IoT sensorlari maʼlumotlarini birlashtiruvchi startap.', 'Стартап, объединяющий спутниковые снимки и данные IoT-датчиков.', 'Startup combining satellite imagery with IoT sensor data.'),
    status: 'ongoing',
    kind: 'startup',
    year: 2026,
    results: { uz: ['Prototip tayyor', 'Grant tanlovi finalisti'], ru: ['Готов прототип', 'Финалист грантового конкурса'], en: ['Prototype ready', 'Grant competition finalist'] },
    lab_id: 'data-science-lab',
    lead_professor_id: 'ergashev-sardor',
    image_url: null,
    tag_ids: ['data-science', 'iot', 'agritech'],
  },
  {
    id: 'medscan-ai',
    slug: 'medscan-ai',
    title: L('MedScan AI — rentgen tasvirlarini tahlil qilish', 'MedScan AI — анализ рентгеновских снимков', 'MedScan AI — X-ray image analysis'),
    description: L('Koʻkrak qafasi rentgen tasvirlarida patologiyalarni aniqlashda shifokorlarga yordam beruvchi startap.', 'Стартап, помогающий врачам выявлять патологии на рентгенограммах грудной клетки.', 'Startup helping radiologists detect pathologies on chest X-rays.'),
    status: 'ongoing',
    kind: 'startup',
    year: 2026,
    results: { uz: ['2 ta klinikada pilot sinov', 'IT Park rezidentligi olindi'], ru: ['Пилот в 2 клиниках', 'Получен статус резидента IT Park'], en: ['Pilot in 2 clinics', 'Became an IT Park resident'] },
    lab_id: 'ai-lab',
    lead_professor_id: 'aliyev-bahodir',
    image_url: null,
    tag_ids: ['ai', 'computer-vision', 'healthtech'],
  },
  {
    id: 'uzbek-speech-recognition',
    slug: 'uzbek-speech-recognition',
    title: L('Oʻzbek nutqini avtomatik tanish tizimi', 'Система автоматического распознавания узбекской речи', 'Uzbek automatic speech recognition'),
    description: L('Davlat xizmatlari call-markazlari uchun oʻzbek tilidagi nutqni matnga aylantiruvchi model.', 'Модель преобразования узбекской речи в текст для колл-центров госуслуг.', 'Speech-to-text model for Uzbek, built for public service call centers.'),
    status: 'ongoing',
    kind: 'research',
    year: 2025,
    results: { uz: ['1200 soatlik nutq korpusi yigʻildi', 'WER 14% ga tushirildi'], ru: ['Собран речевой корпус на 1200 часов', 'WER снижен до 14%'], en: ['Collected a 1,200-hour speech corpus', 'Reduced WER to 14%'] },
    lab_id: 'ai-lab',
    lead_professor_id: 'karimova-dilnoza',
    image_url: null,
    tag_ids: ['ai', 'nlp'],
  },
  {
    id: 'smart-irrigation',
    slug: 'smart-irrigation',
    title: L('Aqlli tomchilatib sugʻorish tizimi', 'Умная система капельного орошения', 'Smart drip irrigation system'),
    description: L('Tuproq namligi sensorlari va LoRaWAN asosida suvni tejovchi sugʻorish tizimi.', 'Водосберегающая система орошения на основе датчиков влажности почвы и LoRaWAN.', 'Water-saving irrigation based on soil moisture sensors and LoRaWAN.'),
    status: 'ongoing',
    kind: 'commercialization',
    year: 2025,
    results: { uz: ['Suv sarfi 35% ga kamaydi', '3 ta fermer xoʻjaligi bilan shartnoma'], ru: ['Расход воды снижен на 35%', 'Контракты с 3 фермерскими хозяйствами'], en: ['35% less water use', 'Contracts with 3 farms'] },
    lab_id: 'iot-lab',
    lead_professor_id: 'rahimov-otabek',
    image_url: null,
    tag_ids: ['iot', 'agritech', 'telecom'],
  },
  {
    id: 'network-ids',
    slug: 'network-ids',
    title: L('Mashinali oʻqitishga asoslangan tarmoq hujumlarini aniqlash tizimi', 'Система обнаружения сетевых атак на основе машинного обучения', 'ML-based network intrusion detection system'),
    description: L('Bank tarmoqlarida anomal trafikni real vaqtda aniqlovchi tizim.', 'Система обнаружения аномального трафика в банковских сетях в реальном времени.', 'Real-time anomalous traffic detection for banking networks.'),
    status: 'completed',
    kind: 'research',
    year: 2024,
    results: { uz: ['Aniqlik 97,8%', '2 ta dasturiy taʼminot guvohnomasi', 'Scopus jurnalida 3 ta maqola'], ru: ['Точность 97,8%', '2 свидетельства на ПО', '3 статьи в журналах Scopus'], en: ['97.8% accuracy', '2 software registration certificates', '3 Scopus-indexed papers'] },
    lab_id: 'cybersecurity-lab',
    lead_professor_id: 'tursunov-jasur',
    image_url: null,
    tag_ids: ['cybersecurity', 'machine-learning', 'telecom'],
  },
  {
    id: 'traffic-forecast',
    slug: 'traffic-forecast',
    title: L('Toshkent shahri transport oqimini prognozlash', 'Прогнозирование транспортных потоков Ташкента', 'Tashkent traffic flow forecasting'),
    description: L('Svetofor va GPS maʼlumotlari asosida tirbandliklarni 30 daqiqa oldin bashorat qiluvchi model.', 'Модель прогнозирования пробок на 30 минут вперёд по данным светофоров и GPS.', 'Predicts congestion 30 minutes ahead from traffic light and GPS data.'),
    status: 'completed',
    kind: 'research',
    year: 2024,
    results: { uz: ['Prognoz xatoligi 11%', 'Shahar hokimligiga taqdim etildi'], ru: ['Ошибка прогноза 11%', 'Представлено хокимияту города'], en: ['11% forecast error', 'Presented to the city administration'] },
    lab_id: 'data-science-lab',
    lead_professor_id: 'ergashev-sardor',
    image_url: null,
    tag_ids: ['data-science', 'big-data', 'smart-city'],
  },
  {
    id: 'secure-edoc',
    slug: 'secure-edoc',
    title: L('Elektron hujjatlar uchun himoyalangan imzo moduli', 'Модуль защищённой подписи для электронных документов', 'Secure signature module for e-documents'),
    description: L('Universitet hujjat aylanish tizimiga integratsiya qilingan elektron raqamli imzo moduli.', 'Модуль электронной цифровой подписи, интегрированный в систему документооборота университета.', 'Digital signature module integrated into the university document workflow.'),
    status: 'completed',
    kind: 'commercialization',
    year: 2023,
    results: { uz: ['5 ta tashkilotga litsenziya berildi'], ru: ['Лицензия передана 5 организациям'], en: ['Licensed to 5 organizations'] },
    lab_id: 'cybersecurity-lab',
    lead_professor_id: 'nazarova-malika',
    image_url: null,
    tag_ids: ['cybersecurity', 'cryptography'],
  },
]

const conferences = [
  {
    id: 'ictc-2027',
    slug: 'ictc-2027',
    title: L('«Axborot-kommunikatsiya texnologiyalari va innovatsiyalar» xalqaro konferensiyasi', 'Международная конференция «Информационно-коммуникационные технологии и инновации»', 'International Conference on ICT and Innovation'),
    starts_on: '2027-04-22',
    ends_on: '2027-04-23',
    location: L('TATU, A-blok, majlislar zali', 'ТУИТ, блок A, актовый зал', 'TUIT, Block A, Assembly Hall'),
    description: L('Sunʼiy intellekt, kiberxavfsizlik va IoT yoʻnalishlari boʻyicha shoʻbalar.', 'Секции по искусственному интеллекту, кибербезопасности и IoT.', 'Tracks on AI, cybersecurity and IoT.'),
    registration_url: null,
    status: 'upcoming',
    image_url: null,
  },
  {
    id: 'young-scientists-2026',
    slug: 'young-scientists-2026',
    title: L('Yosh olimlar respublika ilmiy-amaliy konferensiyasi', 'Республиканская научно-практическая конференция молодых учёных', 'National Young Scientists Conference'),
    starts_on: '2026-05-15',
    ends_on: '2026-05-15',
    location: L('TATU, Toshkent', 'ТУИТ, Ташкент', 'TUIT, Tashkent'),
    description: L('Magistrant va doktorantlarning tadqiqot natijalari taqdimoti.', 'Презентация результатов исследований магистрантов и докторантов.', "Master's and doctoral students present their research."),
    registration_url: null,
    status: 'past',
    image_url: null,
  },
  {
    id: 'cyber-forum-2025',
    slug: 'cyber-forum-2025',
    title: L('Markaziy Osiyo kiberxavfsizlik forumi', 'Центральноазиатский форум по кибербезопасности', 'Central Asia Cybersecurity Forum'),
    starts_on: '2025-10-08',
    ends_on: '2025-10-09',
    location: L('Toshkent, «Uzbekistan» xalqaro kongress markazi', 'Ташкент, Международный конгресс-центр «Узбекистан»', 'Uzbekistan International Congress Center, Tashkent'),
    description: L('Davlat, bank va telekom sektorlari mutaxassislari ishtirokidagi forum.', 'Форум с участием специалистов госсектора, банков и телекома.', 'Forum for experts from government, banking and telecom.'),
    registration_url: null,
    status: 'past',
    image_url: null,
  },
]

const portfolio = [
  {
    id: 'bank-fraud-detection',
    slug: 'bank-fraud-detection',
    title: L('Bank tranzaksiyalarida firibgarlikni aniqlash', 'Выявление мошенничества в банковских транзакциях', 'Bank transaction fraud detection'),
    client: 'Tijorat banki (NDA)',
    problem: L('Karta firibgarligi holatlari qoʻlda kech aniqlanardi.', 'Случаи карточного мошенничества выявлялись вручную и с опозданием.', 'Card fraud was detected manually and too late.'),
    solution: L('Gradient boosting asosida real vaqt skoring modeli.', 'Модель скоринга в реальном времени на основе gradient boosting.', 'Real-time scoring model based on gradient boosting.'),
    result: L('Firibgarlik zarari 42% ga kamaydi.', 'Ущерб от мошенничества снизился на 42%.', 'Fraud losses fell by 42%.'),
    year: 2024,
    image_url: null,
  },
  {
    id: 'greenhouse-monitoring',
    slug: 'greenhouse-monitoring',
    title: L('Issiqxonalar uchun IoT monitoring', 'IoT-мониторинг теплиц', 'IoT greenhouse monitoring'),
    client: 'Toshkent viloyati agroklasteri',
    problem: L('Harorat va namlik nazorati yoʻqligi sababli hosil yoʻqotilardi.', 'Потери урожая из-за отсутствия контроля температуры и влажности.', 'Crop losses due to no temperature and humidity control.'),
    solution: L('Sensorlar, Telegram-bot ogohlantirishlari va veb-panel.', 'Датчики, оповещения в Telegram-боте и веб-панель.', 'Sensors, Telegram bot alerts and a web dashboard.'),
    result: L('Hosil yoʻqotilishi 25% ga kamaydi.', 'Потери урожая снизились на 25%.', 'Crop losses dropped by 25%.'),
    year: 2025,
    image_url: null,
  },
  {
    id: 'ministry-pentest',
    slug: 'ministry-pentest',
    title: L('Davlat portali xavfsizlik auditi', 'Аудит безопасности госпортала', 'Government portal security audit'),
    client: 'Davlat idorasi (NDA)',
    problem: L('Portal ishga tushirilishidan oldin mustaqil xavfsizlik baholash talab qilindi.', 'Перед запуском портала требовалась независимая оценка безопасности.', 'An independent security assessment was required before launch.'),
    solution: L('OWASP metodologiyasi boʻyicha penetratsion test va tavsiyalar.', 'Пентест по методологии OWASP и рекомендации.', 'OWASP-based penetration test with remediation guidance.'),
    result: L('27 ta zaiflik bartaraf etildi, portal muddatida ishga tushdi.', 'Устранено 27 уязвимостей, портал запущен в срок.', '27 vulnerabilities fixed; portal launched on time.'),
    year: 2025,
    image_url: null,
  },
  {
    id: 'telecom-churn',
    slug: 'telecom-churn',
    title: L('Telekom abonentlari ketishini prognozlash', 'Прогнозирование оттока абонентов телеком-оператора', 'Telecom churn prediction'),
    client: 'Mobil aloqa operatori',
    problem: L('Abonentlar ketishi sabablari nomaʼlum edi.', 'Причины оттока абонентов были неизвестны.', 'The causes of subscriber churn were unclear.'),
    solution: L('Abonent xatti-harakatlari tahlili va ketish ehtimoli modeli.', 'Анализ поведения абонентов и модель вероятности оттока.', 'Subscriber behavior analysis and a churn probability model.'),
    result: L('Ushlab qolish kampaniyalari samaradorligi 18% ga oshdi.', 'Эффективность удерживающих кампаний выросла на 18%.', 'Retention campaign efficiency rose by 18%.'),
    year: 2023,
    image_url: null,
  },
]

const findByKey = (list, key) => list.find((item) => item.id === key || item.slug === key) ?? null
const tagsFor = (ids) => ids.map((id) => tags.find((tag) => tag.id === id)).filter(Boolean)
const labRef = (id) => {
  const lab = findByKey(labs, id)
  return lab ? { id: lab.id, slug: lab.slug, name: lab.name, open_for_partnership: lab.open_for_partnership } : null
}
const professorRef = (id) => {
  const professor = findByKey(professors, id)
  return professor ? { id: professor.id, slug: professor.slug, full_name: professor.full_name } : null
}

const toLab = ({ tag_ids, head_professor_id, ...lab }) => ({ ...lab, head: professorRef(head_professor_id), tags: tagsFor(tag_ids) })
const toProfessor = ({ tag_ids, lab_id, ...professor }) => ({ ...professor, lab: labRef(lab_id), tags: tagsFor(tag_ids) })
const toProject = ({ tag_ids, lab_id, lead_professor_id, ...project }) => ({
  ...project,
  lab: labRef(lab_id),
  lead: professorRef(lead_professor_id),
  tags: tagsFor(tag_ids),
})

const byYearDesc = (a, b) => (b.year ?? 0) - (a.year ?? 0)

export const localCatalog = {
  tags: () => tags,
  labs: () => labs.map(toLab),
  lab: (key) => {
    const lab = findByKey(labs, key)
    if (!lab) return null
    return {
      ...toLab(lab),
      professors: professors.filter((professor) => professor.lab_id === lab.id).map(toProfessor),
      projects: projects.filter((project) => project.lab_id === lab.id).map(toProject).sort(byYearDesc),
    }
  },
  professors: () => professors.map(toProfessor),
  professor: (key) => {
    const professor = findByKey(professors, key)
    if (!professor) return null
    return {
      ...toProfessor(professor),
      projects: projects.filter((project) => project.lead_professor_id === professor.id).map(toProject).sort(byYearDesc),
    }
  },
  projects: () => projects.map(toProject).sort(byYearDesc),
  project: (key) => {
    const project = findByKey(projects, key)
    return project ? toProject(project) : null
  },
  conferences: () => [...conferences],
  portfolio: () => [...portfolio],
}
