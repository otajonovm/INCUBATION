-- Demo data for the TUIT research & innovation department.
-- Requires migrations/001_department_schema.sql. Safe to re-run: existing rows (by slug) are kept.
-- People, phone numbers and e-mails below are illustrative placeholders.

begin;

-- ---------------------------------------------------------------------------
-- Department info
-- ---------------------------------------------------------------------------

insert into public.department_info (id, name, about, mission, vision, leadership, contacts)
values (
  1,
  '{"uz": "Ilmiy-tadqiqotlar, innovatsiyalar va ilmiy-pedagogik kadrlar tayyorlash boʻlimi", "ru": "Отдел научных исследований, инноваций и подготовки научно-педагогических кадров", "en": "Department of Research, Innovation and Academic Staff Training"}',
  '{"uz": "Boʻlim Muhammad al-Xorazmiy nomidagi Toshkent axborot texnologiyalari universitetida ilmiy-tadqiqot ishlarini muvofiqlashtiradi, laboratoriyalar va startaplarni qoʻllab-quvvatlaydi hamda ilmiy ishlanmalarni tijoratlashtirishga koʻmaklashadi.", "ru": "Отдел координирует научно-исследовательскую работу в Ташкентском университете информационных технологий имени Мухаммада аль-Хорезми, поддерживает лаборатории и стартапы и содействует коммерциализации научных разработок.", "en": "The department coordinates research at Tashkent University of Information Technologies named after Muhammad al-Khwarizmi, supports laboratories and startups, and helps commercialize scientific results."}',
  '{"uz": "Axborot-kommunikatsiya texnologiyalari sohasidagi ilmiy natijalarni iqtisodiyot va jamiyat uchun amaliy yechimlarga aylantirish.", "ru": "Превращать научные результаты в сфере ИКТ в практические решения для экономики и общества.", "en": "Turn ICT research results into practical solutions for the economy and society."}',
  '{"uz": "Markaziy Osiyodagi yetakchi universitet innovatsiya ekotizimiga aylanish.", "ru": "Стать ведущей университетской инновационной экосистемой в Центральной Азии.", "en": "Become the leading university innovation ecosystem in Central Asia."}',
  '[
    {"full_name": "Abdullayev Rustam Karimovich", "position": {"uz": "Boʻlim boshligʻi", "ru": "Начальник отдела", "en": "Head of Department"}, "photo_url": "leadership/abdullayev.jpg", "phone": "+998 71 238 65 15", "email": "research@tuit.uz", "reception_hours": {"uz": "Seshanba, payshanba 14:00–16:00", "ru": "Вторник, четверг 14:00–16:00", "en": "Tue, Thu 14:00–16:00"}},
    {"full_name": "Yusupova Gulnora Baxtiyorovna", "position": {"uz": "Boʻlim boshligʻi oʻrinbosari", "ru": "Заместитель начальника отдела", "en": "Deputy Head of Department"}, "photo_url": "leadership/yusupova.jpg", "phone": "+998 71 238 65 16", "email": "innovation@tuit.uz", "reception_hours": {"uz": "Dushanba, chorshanba 10:00–12:00", "ru": "Понедельник, среда 10:00–12:00", "en": "Mon, Wed 10:00–12:00"}}
  ]',
  '{
    "phone": "+998 71 238 65 15",
    "email": "info@tuit.uz",
    "address": {"uz": "Toshkent 100084, Amir Temur shoh koʻchasi, 108-uy", "ru": "Ташкент 100084, проспект Амира Темура, 108", "en": "108 Amir Temur Avenue, Tashkent 100084"},
    "working_hours": {"uz": "Dushanba–Juma, 9:00–18:00", "ru": "Понедельник–пятница, 9:00–18:00", "en": "Monday–Friday, 9:00–18:00"},
    "map_url": "https://maps.google.com/?q=TUIT+Tashkent",
    "socials": {"telegram": "https://t.me/tuit_uz"}
  }'
)
on conflict (id) do nothing;

-- ---------------------------------------------------------------------------
-- Staff
-- ---------------------------------------------------------------------------

insert into public.staff (unit, position, full_name, email, sort_order)
select v.unit::jsonb, v.position::jsonb, v.full_name, v.email, v.sort_order
from (values
  ('{"uz": "Rahbariyat", "ru": "Руководство", "en": "Management"}', '{"uz": "Boʻlim boshligʻi", "ru": "Начальник отдела", "en": "Head of Department"}', 'Abdullayev Rustam Karimovich', 'research@tuit.uz', 10),
  ('{"uz": "Rahbariyat", "ru": "Руководство", "en": "Management"}', '{"uz": "Boʻlim boshligʻi oʻrinbosari", "ru": "Заместитель начальника отдела", "en": "Deputy Head"}', 'Yusupova Gulnora Baxtiyorovna', 'innovation@tuit.uz', 20),
  ('{"uz": "Inkubatsiya markazi", "ru": "Инкубационный центр", "en": "Incubation Center"}', '{"uz": "Markaz rahbari", "ru": "Руководитель центра", "en": "Center Manager"}', 'Qodirov Akmal Sherzodovich', 'incubator@tuit.uz', 30),
  ('{"uz": "Inkubatsiya markazi", "ru": "Инкубационный центр", "en": "Incubation Center"}', '{"uz": "Loyihalar menejeri", "ru": "Менеджер проектов", "en": "Project Manager"}', 'Eshonkulova F.M.', null, 40),
  ('{"uz": "Intellektual mulk sektori", "ru": "Сектор интеллектуальной собственности", "en": "Intellectual Property Unit"}', '{"uz": "Yetakchi mutaxassis", "ru": "Ведущий специалист", "en": "Lead Specialist"}', 'Allanyazov R.B.', null, 50),
  ('{"uz": "Hujjatlar aylanishi sektori", "ru": "Сектор документооборота", "en": "Document Management Unit"}', '{"uz": "Yetakchi mutaxassis", "ru": "Ведущий специалист", "en": "Lead Specialist"}', 'Xayrullayev A.F.', null, 60)
) as v(unit, position, full_name, email, sort_order)
where not exists (select 1 from public.staff s where s.full_name = v.full_name);

-- ---------------------------------------------------------------------------
-- Activity areas & services
-- ---------------------------------------------------------------------------

insert into public.activity_areas (slug, title, description, icon, sort_order) values
  ('research-coordination',
   '{"uz": "Ilmiy-tadqiqotlarni muvofiqlashtirish", "ru": "Координация научных исследований", "en": "Research coordination"}',
   '{"uz": "Fundamental, amaliy va innovatsion loyihalarni rejalashtirish, monitoring qilish va hisobotlarini tayyorlash.", "ru": "Планирование, мониторинг и отчётность по фундаментальным, прикладным и инновационным проектам.", "en": "Planning, monitoring and reporting of fundamental, applied and innovation projects."}',
   'flask', 10),
  ('startup-incubation',
   '{"uz": "Startaplarni inkubatsiya qilish", "ru": "Инкубация стартапов", "en": "Startup incubation"}',
   '{"uz": "Talaba va yosh olimlarning gʻoyalarini mentorlik, ish joyi va investorlar bilan uchrashuvlar orqali qoʻllab-quvvatlash.", "ru": "Поддержка идей студентов и молодых учёных через менторство, рабочие места и встречи с инвесторами.", "en": "Supporting student and young researcher ideas with mentoring, workspace and investor meetings."}',
   'rocket', 20),
  ('commercialization',
   '{"uz": "Ishlanmalarni tijoratlashtirish", "ru": "Коммерциализация разработок", "en": "Technology commercialization"}',
   '{"uz": "Ilmiy natijalarni sanoat hamkorlari bilan joriy etish va litsenziyalash.", "ru": "Внедрение и лицензирование научных результатов совместно с индустриальными партнёрами.", "en": "Deploying and licensing research results together with industry partners."}',
   'briefcase', 30),
  ('academic-staff',
   '{"uz": "Ilmiy-pedagogik kadrlar tayyorlash", "ru": "Подготовка научно-педагогических кадров", "en": "Academic staff training"}',
   '{"uz": "Tayanch doktorantura (PhD) va doktorantura (DSc) jarayonlarini tashkil etish.", "ru": "Организация базовой докторантуры (PhD) и докторантуры (DSc).", "en": "Organizing PhD and DSc doctoral programs."}',
   'graduation-cap', 40)
on conflict (slug) do nothing;

insert into public.services (slug, title, description, icon, sort_order) values
  ('ip-protection',
   '{"uz": "Intellektual mulkni himoya qilish", "ru": "Защита интеллектуальной собственности", "en": "Intellectual property protection"}',
   '{"uz": "Patent, dasturiy taʼminot va maʼlumotlar bazalari uchun guvohnomalar olishda texnik yordam.", "ru": "Помощь в получении патентов и свидетельств на программы и базы данных.", "en": "Help obtaining patents and software or database registration certificates."}',
   'shield-check', 10),
  ('grant-support',
   '{"uz": "Grant arizalarini tayyorlash", "ru": "Подготовка грантовых заявок", "en": "Grant application support"}',
   '{"uz": "Davlat va xalqaro grant dasturlari uchun hujjatlarni tayyorlash boʻyicha maslahat.", "ru": "Консультации по подготовке документов для государственных и международных грантов.", "en": "Advice on preparing documents for national and international grant programs."}',
   'file-text', 20),
  ('lab-access',
   '{"uz": "Laboratoriya jihozlaridan foydalanish", "ru": "Доступ к лабораторному оборудованию", "en": "Laboratory equipment access"}',
   '{"uz": "Hamkor tashkilotlar uchun GPU-serverlar, IoT stendlari va tarmoq poligonidan foydalanish.", "ru": "Доступ партнёров к GPU-серверам, IoT-стендам и сетевому полигону.", "en": "Partner access to GPU servers, IoT test benches and the network range."}',
   'cpu', 30),
  ('industry-contracts',
   '{"uz": "Buyurtma asosidagi tadqiqotlar", "ru": "Заказные исследования", "en": "Contract research"}',
   '{"uz": "Korxonalar buyurtmasi asosida tadqiqot, ekspertiza va prototip ishlab chiqish.", "ru": "Исследования, экспертиза и прототипирование по заказу предприятий.", "en": "Research, expert review and prototyping commissioned by companies."}',
   'handshake', 40),
  ('journal-publishing',
   '{"uz": "Ilmiy jurnallarda nashr", "ru": "Публикация в научных журналах", "en": "Journal publishing"}',
   '{"uz": "Universitet ilmiy jurnallariga maqolalarni qabul qilish va taqrizdan oʻtkazish.", "ru": "Приём и рецензирование статей в научных журналах университета.", "en": "Accepting and peer-reviewing articles for the university journals."}',
   'book-open', 50)
on conflict (slug) do nothing;

-- ---------------------------------------------------------------------------
-- Labs
-- ---------------------------------------------------------------------------

insert into public.labs (slug, name, description, equipment, open_for_partnership, image_url, contact_email, sort_order) values
  ('ai-lab',
   '{"uz": "Sunʼiy intellekt laboratoriyasi", "ru": "Лаборатория искусственного интеллекта", "en": "Artificial Intelligence Lab"}',
   '{"uz": "Kompyuter koʻrishi, oʻzbek tili uchun tabiiy tilni qayta ishlash va mashinali oʻqitish modellari ustida tadqiqotlar.", "ru": "Исследования в области компьютерного зрения, обработки узбекского языка и моделей машинного обучения.", "en": "Research in computer vision, Uzbek natural language processing and machine learning models."}',
   '{"uz": ["4×NVIDIA A100 GPU-server", "Maʼlumotlarni belgilash stansiyalari", "Stereo kameralar toʻplami"], "ru": ["GPU-сервер 4×NVIDIA A100", "Станции разметки данных", "Комплект стереокамер"], "en": ["4×NVIDIA A100 GPU server", "Data labeling workstations", "Stereo camera kit"]}',
   true, 'labs/ai-lab.jpg', 'ai-lab@tuit.uz', 10),
  ('cybersecurity-lab',
   '{"uz": "Kiberxavfsizlik laboratoriyasi", "ru": "Лаборатория кибербезопасности", "en": "Cybersecurity Lab"}',
   '{"uz": "Tarmoq hujumlarini aniqlash, kriptografik protokollar va axborot tizimlari xavfsizligini audit qilish.", "ru": "Обнаружение сетевых атак, криптографические протоколы и аудит безопасности информационных систем.", "en": "Network intrusion detection, cryptographic protocols and security auditing of information systems."}',
   '{"uz": ["Kiberpoligon (cyber range)", "SIEM tizimi", "Apparat xavfsizlik modullari (HSM)"], "ru": ["Киберполигон (cyber range)", "SIEM-система", "Аппаратные модули безопасности (HSM)"], "en": ["Cyber range", "SIEM platform", "Hardware security modules (HSM)"]}',
   true, 'labs/cybersecurity-lab.jpg', 'cyberlab@tuit.uz', 20),
  ('iot-lab',
   '{"uz": "Narsalar interneti (IoT) laboratoriyasi", "ru": "Лаборатория Интернета вещей (IoT)", "en": "Internet of Things (IoT) Lab"}',
   '{"uz": "Aqlli qishloq xoʻjaligi, aqlli shahar va sanoat monitoringi uchun sensor tarmoqlari va qurilmalar.", "ru": "Сенсорные сети и устройства для умного сельского хозяйства, умного города и промышленного мониторинга.", "en": "Sensor networks and devices for smart agriculture, smart cities and industrial monitoring."}',
   '{"uz": ["LoRaWAN shlyuzlari", "ESP32 va STM32 ishlab chiqish platalari", "3D printer"], "ru": ["Шлюзы LoRaWAN", "Отладочные платы ESP32 и STM32", "3D-принтер"], "en": ["LoRaWAN gateways", "ESP32 and STM32 dev boards", "3D printer"]}',
   true, 'labs/iot-lab.jpg', 'iot-lab@tuit.uz', 30),
  ('data-science-lab',
   '{"uz": "Maʼlumotlar tahlili (Data Science) laboratoriyasi", "ru": "Лаборатория анализа данных (Data Science)", "en": "Data Science Lab"}',
   '{"uz": "Katta hajmdagi maʼlumotlarni tahlil qilish, prognozlash va qaror qabul qilishni qoʻllab-quvvatlash tizimlari.", "ru": "Анализ больших данных, прогнозирование и системы поддержки принятия решений.", "en": "Big data analytics, forecasting and decision support systems."}',
   '{"uz": ["Hadoop/Spark klasteri", "BI vizualizatsiya stansiyalari"], "ru": ["Кластер Hadoop/Spark", "Станции BI-визуализации"], "en": ["Hadoop/Spark cluster", "BI visualization stations"]}',
   false, 'labs/data-science-lab.jpg', 'datalab@tuit.uz', 40)
on conflict (slug) do nothing;

-- ---------------------------------------------------------------------------
-- Professors
-- ---------------------------------------------------------------------------

insert into public.professors (slug, full_name, academic_degree, position, research_interests, bio, lab_id, email, photo_url, sort_order) values
  ('aliyev-bahodir',
   'Aliyev Bahodir Toʻlqinovich',
   '{"uz": "Texnika fanlari doktori (DSc), professor", "ru": "Доктор технических наук (DSc), профессор", "en": "Doctor of Technical Sciences (DSc), Professor"}',
   '{"uz": "Laboratoriya mudiri", "ru": "Заведующий лабораторией", "en": "Head of Laboratory"}',
   '{"uz": ["Chuqur oʻqitish", "Kompyuter koʻrishi", "Tibbiy tasvirlarni tahlil qilish"], "ru": ["Глубокое обучение", "Компьютерное зрение", "Анализ медицинских изображений"], "en": ["Deep learning", "Computer vision", "Medical image analysis"]}',
   '{"uz": "Sunʼiy intellekt sohasida 80 dan ortiq ilmiy maqola muallifi.", "ru": "Автор более 80 научных статей в области искусственного интеллекта.", "en": "Author of more than 80 papers on artificial intelligence."}',
   (select id from public.labs where slug = 'ai-lab'), 'b.aliyev@tuit.uz', 'professors/aliyev.jpg', 10),
  ('karimova-dilnoza',
   'Karimova Dilnoza Rustamovna',
   '{"uz": "Falsafa doktori (PhD), dotsent", "ru": "Доктор философии (PhD), доцент", "en": "PhD, Associate Professor"}',
   '{"uz": "Yetakchi ilmiy xodim", "ru": "Ведущий научный сотрудник", "en": "Lead Researcher"}',
   '{"uz": ["Tabiiy tilni qayta ishlash", "Oʻzbek tili korpusi", "Nutqni tanish"], "ru": ["Обработка естественного языка", "Корпус узбекского языка", "Распознавание речи"], "en": ["Natural language processing", "Uzbek language corpus", "Speech recognition"]}',
   '{"uz": "Oʻzbek tili uchun ochiq NLP vositalarini ishlab chiquvchi guruh rahbari.", "ru": "Руководитель группы по разработке открытых NLP-инструментов для узбекского языка.", "en": "Leads a team building open NLP tools for the Uzbek language."}',
   (select id from public.labs where slug = 'ai-lab'), 'd.karimova@tuit.uz', 'professors/karimova.jpg', 20),
  ('tursunov-jasur',
   'Tursunov Jasur Akramovich',
   '{"uz": "Texnika fanlari doktori (DSc), professor", "ru": "Доктор технических наук (DSc), профессор", "en": "Doctor of Technical Sciences (DSc), Professor"}',
   '{"uz": "Laboratoriya mudiri", "ru": "Заведующий лабораторией", "en": "Head of Laboratory"}',
   '{"uz": ["Kriptografiya", "Tarmoq xavfsizligi", "Hujumlarni aniqlash tizimlari"], "ru": ["Криптография", "Сетевая безопасность", "Системы обнаружения вторжений"], "en": ["Cryptography", "Network security", "Intrusion detection systems"]}',
   '{"uz": "Milliy kriptografik standartlarni ishlab chiqishda ishtirok etgan.", "ru": "Участвовал в разработке национальных криптографических стандартов.", "en": "Contributed to national cryptographic standards."}',
   (select id from public.labs where slug = 'cybersecurity-lab'), 'j.tursunov@tuit.uz', 'professors/tursunov.jpg', 30),
  ('nazarova-malika',
   'Nazarova Malika Shuhratovna',
   '{"uz": "Falsafa doktori (PhD)", "ru": "Доктор философии (PhD)", "en": "PhD"}',
   '{"uz": "Katta ilmiy xodim", "ru": "Старший научный сотрудник", "en": "Senior Researcher"}',
   '{"uz": ["Zararli dasturlarni tahlil qilish", "Mashinali oʻqitish xavfsizlikda", "Raqamli kriminalistika"], "ru": ["Анализ вредоносного ПО", "Машинное обучение в безопасности", "Цифровая криминалистика"], "en": ["Malware analysis", "Machine learning for security", "Digital forensics"]}',
   '{"uz": "CTF musobaqalarida talabalar jamoasining murabbiyi.", "ru": "Тренер студенческой команды по CTF.", "en": "Coaches the university CTF team."}',
   (select id from public.labs where slug = 'cybersecurity-lab'), 'm.nazarova@tuit.uz', 'professors/nazarova.jpg', 40),
  ('rahimov-otabek',
   'Rahimov Otabek Ilhomovich',
   '{"uz": "Falsafa doktori (PhD), dotsent", "ru": "Доктор философии (PhD), доцент", "en": "PhD, Associate Professor"}',
   '{"uz": "Laboratoriya mudiri", "ru": "Заведующий лабораторией", "en": "Head of Laboratory"}',
   '{"uz": ["Simsiz sensor tarmoqlari", "Aqlli qishloq xoʻjaligi", "Chekka hisoblash (edge computing)"], "ru": ["Беспроводные сенсорные сети", "Умное сельское хозяйство", "Граничные вычисления"], "en": ["Wireless sensor networks", "Smart agriculture", "Edge computing"]}',
   '{"uz": "Fargʻona vodiysida aqlli sugʻorish tizimlarini joriy etish loyihalari rahbari.", "ru": "Руководитель проектов по внедрению умного орошения в Ферганской долине.", "en": "Leads smart irrigation deployments in the Fergana Valley."}',
   (select id from public.labs where slug = 'iot-lab'), 'o.rahimov@tuit.uz', 'professors/rahimov.jpg', 50),
  ('ergashev-sardor',
   'Ergashev Sardor Baxromovich',
   '{"uz": "Falsafa doktori (PhD), dotsent", "ru": "Доктор философии (PhD), доцент", "en": "PhD, Associate Professor"}',
   '{"uz": "Laboratoriya mudiri", "ru": "Заведующий лабораторией", "en": "Head of Laboratory"}',
   '{"uz": ["Katta maʼlumotlar", "Vaqt qatorlarini prognozlash", "Biznes-analitika"], "ru": ["Большие данные", "Прогнозирование временных рядов", "Бизнес-аналитика"], "en": ["Big data", "Time series forecasting", "Business analytics"]}',
   '{"uz": "Davlat idoralari uchun analitik panellar ishlab chiqish tajribasiga ega.", "ru": "Имеет опыт разработки аналитических панелей для госорганов.", "en": "Experienced in building analytics dashboards for government agencies."}',
   (select id from public.labs where slug = 'data-science-lab'), 's.ergashev@tuit.uz', 'professors/ergashev.jpg', 60)
on conflict (slug) do nothing;

update public.labs l
set head_professor_id = p.id
from (values
  ('ai-lab', 'aliyev-bahodir'),
  ('cybersecurity-lab', 'tursunov-jasur'),
  ('iot-lab', 'rahimov-otabek'),
  ('data-science-lab', 'ergashev-sardor')
) as v(lab_slug, professor_slug)
join public.professors p on p.slug = v.professor_slug
where l.slug = v.lab_slug and l.head_professor_id is null;

-- ---------------------------------------------------------------------------
-- Projects
-- ---------------------------------------------------------------------------

insert into public.projects (slug, title, description, status, kind, year, results, lab_id, lead_professor_id, image_url, sort_order) values
  ('uzbek-speech-recognition',
   '{"uz": "Oʻzbek nutqini avtomatik tanish tizimi", "ru": "Система автоматического распознавания узбекской речи", "en": "Uzbek automatic speech recognition"}',
   '{"uz": "Davlat xizmatlari call-markazlari uchun oʻzbek tilidagi nutqni matnga aylantiruvchi model.", "ru": "Модель преобразования узбекской речи в текст для колл-центров госуслуг.", "en": "Speech-to-text model for Uzbek, built for public service call centers."}',
   'ongoing', 'research', 2025,
   '{"uz": ["1200 soatlik nutq korpusi yigʻildi", "WER 14% ga tushirildi"], "ru": ["Собран речевой корпус на 1200 часов", "WER снижен до 14%"], "en": ["Collected a 1,200-hour speech corpus", "Reduced WER to 14%"]}',
   (select id from public.labs where slug = 'ai-lab'), (select id from public.professors where slug = 'karimova-dilnoza'), 'projects/uzbek-asr.jpg', 10),
  ('medscan-ai',
   '{"uz": "MedScan AI — rentgen tasvirlarini tahlil qilish", "ru": "MedScan AI — анализ рентгеновских снимков", "en": "MedScan AI — X-ray image analysis"}',
   '{"uz": "Koʻkrak qafasi rentgen tasvirlarida patologiyalarni aniqlashda shifokorlarga yordam beruvchi startap.", "ru": "Стартап, помогающий врачам выявлять патологии на рентгенограммах грудной клетки.", "en": "Startup helping radiologists detect pathologies on chest X-rays."}',
   'ongoing', 'startup', 2026,
   '{"uz": ["2 ta klinikada pilot sinov", "IT Park rezidentligi olindi"], "ru": ["Пилот в 2 клиниках", "Получен статус резидента IT Park"], "en": ["Pilot in 2 clinics", "Became an IT Park resident"]}',
   (select id from public.labs where slug = 'ai-lab'), (select id from public.professors where slug = 'aliyev-bahodir'), 'projects/medscan.jpg', 20),
  ('smart-irrigation',
   '{"uz": "Aqlli tomchilatib sugʻorish tizimi", "ru": "Умная система капельного орошения", "en": "Smart drip irrigation system"}',
   '{"uz": "Tuproq namligi sensorlari va LoRaWAN asosida suvni tejovchi sugʻorish tizimi.", "ru": "Водосберегающая система орошения на основе датчиков влажности почвы и LoRaWAN.", "en": "Water-saving irrigation based on soil moisture sensors and LoRaWAN."}',
   'ongoing', 'commercialization', 2025,
   '{"uz": ["Suv sarfi 35% ga kamaydi", "3 ta fermer xoʻjaligi bilan shartnoma"], "ru": ["Расход воды снижен на 35%", "Контракты с 3 фермерскими хозяйствами"], "en": ["35% less water use", "Contracts with 3 farms"]}',
   (select id from public.labs where slug = 'iot-lab'), (select id from public.professors where slug = 'rahimov-otabek'), 'projects/smart-irrigation.jpg', 30),
  ('network-ids',
   '{"uz": "Mashinali oʻqitishga asoslangan tarmoq hujumlarini aniqlash tizimi", "ru": "Система обнаружения сетевых атак на основе машинного обучения", "en": "ML-based network intrusion detection system"}',
   '{"uz": "Bank tarmoqlarida anomal trafikni real vaqtda aniqlovchi tizim.", "ru": "Система обнаружения аномального трафика в банковских сетях в реальном времени.", "en": "Real-time anomalous traffic detection for banking networks."}',
   'completed', 'research', 2024,
   '{"uz": ["Aniqlik 97,8%", "2 ta dasturiy taʼminot guvohnomasi", "Scopus jurnalida 3 ta maqola"], "ru": ["Точность 97,8%", "2 свидетельства на ПО", "3 статьи в журналах Scopus"], "en": ["97.8% accuracy", "2 software registration certificates", "3 Scopus-indexed papers"]}',
   (select id from public.labs where slug = 'cybersecurity-lab'), (select id from public.professors where slug = 'tursunov-jasur'), 'projects/network-ids.jpg', 40),
  ('secure-edoc',
   '{"uz": "Elektron hujjatlar uchun himoyalangan imzo moduli", "ru": "Модуль защищённой подписи для электронных документов", "en": "Secure signature module for e-documents"}',
   '{"uz": "Universitet hujjat aylanish tizimiga integratsiya qilingan elektron raqamli imzo moduli.", "ru": "Модуль электронной цифровой подписи, интегрированный в систему документооборота университета.", "en": "Digital signature module integrated into the university document workflow."}',
   'completed', 'commercialization', 2023,
   '{"uz": ["5 ta tashkilotga litsenziya berildi"], "ru": ["Лицензия передана 5 организациям"], "en": ["Licensed to 5 organizations"]}',
   (select id from public.labs where slug = 'cybersecurity-lab'), (select id from public.professors where slug = 'nazarova-malika'), 'projects/secure-edoc.jpg', 50),
  ('traffic-forecast',
   '{"uz": "Toshkent shahri transport oqimini prognozlash", "ru": "Прогнозирование транспортных потоков Ташкента", "en": "Tashkent traffic flow forecasting"}',
   '{"uz": "Svetofor va GPS maʼlumotlari asosida tirbandliklarni 30 daqiqa oldin bashorat qiluvchi model.", "ru": "Модель прогнозирования пробок на 30 минут вперёд по данным светофоров и GPS.", "en": "Predicts congestion 30 minutes ahead from traffic light and GPS data."}',
   'completed', 'research', 2024,
   '{"uz": ["Prognoz xatoligi 11%", "Shahar hokimligiga taqdim etildi"], "ru": ["Ошибка прогноза 11%", "Представлено хокимияту города"], "en": ["11% forecast error", "Presented to the city administration"]}',
   (select id from public.labs where slug = 'data-science-lab'), (select id from public.professors where slug = 'ergashev-sardor'), 'projects/traffic-forecast.jpg', 60),
  ('agro-yield-analytics',
   '{"uz": "AgroData — hosildorlikni bashorat qilish platformasi", "ru": "AgroData — платформа прогнозирования урожайности", "en": "AgroData — crop yield prediction platform"}',
   '{"uz": "Sunʼiy yoʻldosh tasvirlari va IoT sensorlari maʼlumotlarini birlashtiruvchi startap.", "ru": "Стартап, объединяющий спутниковые снимки и данные IoT-датчиков.", "en": "Startup combining satellite imagery with IoT sensor data."}',
   'ongoing', 'startup', 2026,
   '{"uz": ["Prototip tayyor", "Grant tanlovi finalisti"], "ru": ["Готов прототип", "Финалист грантового конкурса"], "en": ["Prototype ready", "Grant competition finalist"]}',
   (select id from public.labs where slug = 'data-science-lab'), (select id from public.professors where slug = 'ergashev-sardor'), 'projects/agrodata.jpg', 70)
on conflict (slug) do nothing;

-- ---------------------------------------------------------------------------
-- Conferences
-- ---------------------------------------------------------------------------

insert into public.conferences (slug, title, starts_on, ends_on, location, description, registration_url, status, image_url) values
  ('ictc-2027',
   '{"uz": "«Axborot-kommunikatsiya texnologiyalari va innovatsiyalar» xalqaro konferensiyasi", "ru": "Международная конференция «Информационно-коммуникационные технологии и инновации»", "en": "International Conference on ICT and Innovation"}',
   '2027-04-22', '2027-04-23',
   '{"uz": "TATU, A-blok, majlislar zali", "ru": "ТУИТ, блок A, актовый зал", "en": "TUIT, Block A, Assembly Hall"}',
   '{"uz": "Sunʼiy intellekt, kiberxavfsizlik va IoT yoʻnalishlari boʻyicha shoʻbalar.", "ru": "Секции по искусственному интеллекту, кибербезопасности и IoT.", "en": "Tracks on AI, cybersecurity and IoT."}',
   'https://science.tuit.uz/conferences/ictc-2027', 'upcoming', 'conferences/ictc-2027.jpg'),
  ('young-scientists-2026',
   '{"uz": "Yosh olimlar respublika ilmiy-amaliy konferensiyasi", "ru": "Республиканская научно-практическая конференция молодых учёных", "en": "National Young Scientists Conference"}',
   '2026-05-15', '2026-05-15',
   '{"uz": "TATU, Toshkent", "ru": "ТУИТ, Ташкент", "en": "TUIT, Tashkent"}',
   '{"uz": "Magistrant va doktorantlarning tadqiqot natijalari taqdimoti.", "ru": "Презентация результатов исследований магистрантов и докторантов.", "en": "Master''s and doctoral students present their research."}',
   null, 'past', 'conferences/young-scientists-2026.jpg'),
  ('cyber-forum-2025',
   '{"uz": "Markaziy Osiyo kiberxavfsizlik forumi", "ru": "Центральноазиатский форум по кибербезопасности", "en": "Central Asia Cybersecurity Forum"}',
   '2025-10-08', '2025-10-09',
   '{"uz": "Toshkent, «Uzbekistan» xalqaro kongress markazi", "ru": "Ташкент, Международный конгресс-центр «Узбекистан»", "en": "Uzbekistan International Congress Center, Tashkent"}',
   '{"uz": "Davlat, bank va telekom sektorlari mutaxassislari ishtirokidagi forum.", "ru": "Форум с участием специалистов госсектора, банков и телекома.", "en": "Forum for experts from government, banking and telecom."}',
   null, 'past', 'conferences/cyber-forum-2025.jpg')
on conflict (slug) do nothing;

-- ---------------------------------------------------------------------------
-- Portfolio
-- ---------------------------------------------------------------------------

insert into public.portfolio_items (slug, title, client, problem, solution, result, year, image_url, sort_order) values
  ('bank-fraud-detection',
   '{"uz": "Bank tranzaksiyalarida firibgarlikni aniqlash", "ru": "Выявление мошенничества в банковских транзакциях", "en": "Bank transaction fraud detection"}',
   'Tijorat banki (NDA)',
   '{"uz": "Karta firibgarligi holatlari qoʻlda kech aniqlanardi.", "ru": "Случаи карточного мошенничества выявлялись вручную и с опозданием.", "en": "Card fraud was detected manually and too late."}',
   '{"uz": "Gradient boosting asosida real vaqt skoring modeli.", "ru": "Модель скоринга в реальном времени на основе gradient boosting.", "en": "Real-time scoring model based on gradient boosting."}',
   '{"uz": "Firibgarlik zarari 42% ga kamaydi.", "ru": "Ущерб от мошенничества снизился на 42%.", "en": "Fraud losses fell by 42%."}',
   2024, 'portfolio/bank-fraud.jpg', 10),
  ('greenhouse-monitoring',
   '{"uz": "Issiqxonalar uchun IoT monitoring", "ru": "IoT-мониторинг теплиц", "en": "IoT greenhouse monitoring"}',
   'Toshkent viloyati agroklasteri',
   '{"uz": "Harorat va namlik nazorati yoʻqligi sababli hosil yoʻqotilardi.", "ru": "Потери урожая из-за отсутствия контроля температуры и влажности.", "en": "Crop losses due to no temperature and humidity control."}',
   '{"uz": "Sensorlar, Telegram-bot ogohlantirishlari va veb-panel.", "ru": "Датчики, оповещения в Telegram-боте и веб-панель.", "en": "Sensors, Telegram bot alerts and a web dashboard."}',
   '{"uz": "Hosil yoʻqotilishi 25% ga kamaydi.", "ru": "Потери урожая снизились на 25%.", "en": "Crop losses dropped by 25%."}',
   2025, 'portfolio/greenhouse.jpg', 20),
  ('ministry-pentest',
   '{"uz": "Davlat portali xavfsizlik auditi", "ru": "Аудит безопасности госпортала", "en": "Government portal security audit"}',
   'Davlat idorasi (NDA)',
   '{"uz": "Portal ishga tushirilishidan oldin mustaqil xavfsizlik baholash talab qilindi.", "ru": "Перед запуском портала требовалась независимая оценка безопасности.", "en": "An independent security assessment was required before launch."}',
   '{"uz": "OWASP metodologiyasi boʻyicha penetratsion test va tavsiyalar.", "ru": "Пентест по методологии OWASP и рекомендации.", "en": "OWASP-based penetration test with remediation guidance."}',
   '{"uz": "27 ta zaiflik bartaraf etildi, portal muddatida ishga tushdi.", "ru": "Устранено 27 уязвимостей, портал запущен в срок.", "en": "27 vulnerabilities fixed; portal launched on time."}',
   2025, 'portfolio/pentest.jpg', 30),
  ('telecom-churn',
   '{"uz": "Telekom abonentlari ketishini prognozlash", "ru": "Прогнозирование оттока абонентов телеком-оператора", "en": "Telecom churn prediction"}',
   'Mobil aloqa operatori',
   '{"uz": "Abonentlar ketishi sabablari nomaʼlum edi.", "ru": "Причины оттока абонентов были неизвестны.", "en": "The causes of subscriber churn were unclear."}',
   '{"uz": "Abonent xatti-harakatlari tahlili va ketish ehtimoli modeli.", "ru": "Анализ поведения абонентов и модель вероятности оттока.", "en": "Subscriber behavior analysis and a churn probability model."}',
   '{"uz": "Ushlab qolish kampaniyalari samaradorligi 18% ga oshdi.", "ru": "Эффективность удерживающих кампаний выросла на 18%.", "en": "Retention campaign efficiency rose by 18%."}',
   2023, 'portfolio/telecom-churn.jpg', 40)
on conflict (slug) do nothing;

-- ---------------------------------------------------------------------------
-- Tags
-- ---------------------------------------------------------------------------

insert into public.tags (slug, name) values
  ('ai', '{"uz": "Sunʼiy intellekt", "ru": "Искусственный интеллект", "en": "Artificial intelligence"}'),
  ('machine-learning', '{"uz": "Mashinali oʻqitish", "ru": "Машинное обучение", "en": "Machine learning"}'),
  ('computer-vision', '{"uz": "Kompyuter koʻrishi", "ru": "Компьютерное зрение", "en": "Computer vision"}'),
  ('nlp', '{"uz": "Tabiiy tilni qayta ishlash", "ru": "Обработка естественного языка", "en": "Natural language processing"}'),
  ('cybersecurity', '{"uz": "Kiberxavfsizlik", "ru": "Кибербезопасность", "en": "Cybersecurity"}'),
  ('cryptography', '{"uz": "Kriptografiya", "ru": "Криптография", "en": "Cryptography"}'),
  ('iot', '{"uz": "Narsalar interneti", "ru": "Интернет вещей", "en": "Internet of Things"}'),
  ('agritech', '{"uz": "Agrotexnologiyalar", "ru": "Агротехнологии", "en": "Agritech"}'),
  ('data-science', '{"uz": "Maʼlumotlar tahlili", "ru": "Наука о данных", "en": "Data science"}'),
  ('big-data', '{"uz": "Katta maʼlumotlar", "ru": "Большие данные", "en": "Big data"}'),
  ('healthtech', '{"uz": "Tibbiyot texnologiyalari", "ru": "Медицинские технологии", "en": "Healthtech"}'),
  ('smart-city', '{"uz": "Aqlli shahar", "ru": "Умный город", "en": "Smart city"}'),
  ('telecom', '{"uz": "Telekommunikatsiyalar", "ru": "Телекоммуникации", "en": "Telecommunications"}')
on conflict (slug) do nothing;

insert into public.lab_tags (lab_id, tag_id)
select l.id, t.id
from (values
  ('ai-lab', 'ai'), ('ai-lab', 'machine-learning'), ('ai-lab', 'computer-vision'), ('ai-lab', 'nlp'),
  ('cybersecurity-lab', 'cybersecurity'), ('cybersecurity-lab', 'cryptography'),
  ('iot-lab', 'iot'), ('iot-lab', 'agritech'), ('iot-lab', 'smart-city'), ('iot-lab', 'telecom'),
  ('data-science-lab', 'data-science'), ('data-science-lab', 'big-data'), ('data-science-lab', 'machine-learning')
) as v(lab_slug, tag_slug)
join public.labs l on l.slug = v.lab_slug
join public.tags t on t.slug = v.tag_slug
on conflict do nothing;

insert into public.professor_tags (professor_id, tag_id)
select p.id, t.id
from (values
  ('aliyev-bahodir', 'ai'), ('aliyev-bahodir', 'computer-vision'), ('aliyev-bahodir', 'healthtech'),
  ('karimova-dilnoza', 'ai'), ('karimova-dilnoza', 'nlp'),
  ('tursunov-jasur', 'cybersecurity'), ('tursunov-jasur', 'cryptography'),
  ('nazarova-malika', 'cybersecurity'), ('nazarova-malika', 'machine-learning'),
  ('rahimov-otabek', 'iot'), ('rahimov-otabek', 'agritech'), ('rahimov-otabek', 'telecom'),
  ('ergashev-sardor', 'data-science'), ('ergashev-sardor', 'big-data'), ('ergashev-sardor', 'smart-city')
) as v(professor_slug, tag_slug)
join public.professors p on p.slug = v.professor_slug
join public.tags t on t.slug = v.tag_slug
on conflict do nothing;

insert into public.project_tags (project_id, tag_id)
select p.id, t.id
from (values
  ('uzbek-speech-recognition', 'ai'), ('uzbek-speech-recognition', 'nlp'),
  ('medscan-ai', 'ai'), ('medscan-ai', 'computer-vision'), ('medscan-ai', 'healthtech'),
  ('smart-irrigation', 'iot'), ('smart-irrigation', 'agritech'), ('smart-irrigation', 'telecom'),
  ('network-ids', 'cybersecurity'), ('network-ids', 'machine-learning'), ('network-ids', 'telecom'),
  ('secure-edoc', 'cybersecurity'), ('secure-edoc', 'cryptography'),
  ('traffic-forecast', 'data-science'), ('traffic-forecast', 'big-data'), ('traffic-forecast', 'smart-city'),
  ('agro-yield-analytics', 'data-science'), ('agro-yield-analytics', 'iot'), ('agro-yield-analytics', 'agritech')
) as v(project_slug, tag_slug)
join public.projects p on p.slug = v.project_slug
join public.tags t on t.slug = v.tag_slug
on conflict do nothing;

-- ---------------------------------------------------------------------------
-- Search synonyms (all lowercase)
-- ---------------------------------------------------------------------------

insert into public.search_synonyms (canonical, synonyms, tag_id) values
  ('ai',
   array['ai', 'si', 'suniy intellekt', 'sun''iy intellekt', 'sunʼiy intellekt', 'ии', 'искусственный интеллект',
         'artificial intelligence', 'ml', 'machine learning', 'mashinali oqitish', 'mashinali oʻqitish',
         'машинное обучение', 'deep learning', 'neyron tarmoq', 'нейросеть'],
   (select id from public.tags where slug = 'ai')),
  ('cybersecurity',
   array['cybersecurity', 'cyber security', 'kiberxavfsizlik', 'kiber xavfsizlik', 'axborot xavfsizligi',
         'кибербезопасность', 'информационная безопасность', 'иб', 'infosec', 'security', 'pentest',
         'kriptografiya', 'криптография', 'cryptography'],
   (select id from public.tags where slug = 'cybersecurity')),
  ('iot',
   array['iot', 'internet of things', 'narsalar interneti', 'buyumlar interneti', 'интернет вещей', 'иот',
         'sensor', 'sensorlar', 'датчики', 'smart home', 'aqlli uy', 'умный дом', 'lorawan', 'arduino', 'esp32'],
   (select id from public.tags where slug = 'iot')),
  ('data-science',
   array['data science', 'datascience', 'data analytics', 'maʼlumotlar tahlili', 'ma''lumotlar tahlili',
         'malumotlar tahlili', 'наука о данных', 'анализ данных', 'big data', 'katta maʼlumotlar',
         'katta malumotlar', 'большие данные', 'analytics', 'analitika', 'аналитика'],
   (select id from public.tags where slug = 'data-science')),
  ('telecom',
   array['telecom', 'telecommunications', 'telekommunikatsiya', 'telekommunikatsiyalar', 'telekom', 'aloqa',
         'телекоммуникации', 'телеком', 'связь', 'networking', 'tarmoq', 'tarmoqlar', 'сети', '5g', 'lte', 'lorawan'],
   (select id from public.tags where slug = 'telecom'))
on conflict (canonical) do nothing;

commit;
