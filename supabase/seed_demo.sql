-- Official department content and remaining catalog demo rows.
-- Requires migrations/001_department_schema.sql.
-- Department, staff, activity areas and services are updated to the official record.
-- Labs, professors and projects stay illustrative until replaced separately.

begin;

-- ---------------------------------------------------------------------------
-- Department info
-- ---------------------------------------------------------------------------

insert into public.department_info (id, name, about, mission, vision, leadership, contacts)
values (
  1,
  '{"uz":"Sunʼiy intellekt va innovatsion ekotizimni rivojlantirish boʻlimi","ru":"Департамент искусственного интеллекта и развития инновационной экосистемы","en":"Department of Artificial Intelligence and Innovation Ecosystem Development"}',
  '{"uz":"Boʻlim Innovatsion rivojlanish agentligi tomonidan davlat ilmiy-texnika dasturlari doirasida hamda boshqa vazirliklarning buyurtmalari asosida oʻtkaziladigan tanlovlarga ilmiy va startap loyihalarni taqdim etishni tashkil etadi. Davlat dasturlari boʻyicha loyiha hujjatlari, smetalar, mablagʻlar taqsimoti va hisobotlar monitoringi yuritiladi. Iqtidorli yoshlar oʻrtasida startap va innovatsion loyihalar tanlovlari oʻtkaziladi, talabalarning kichik innovatsion loyihalari qoʻllab-quvvatlanadi. Universitet ilmiy ishlari va tadqiqot natijalari tijoratlashtiriladi, respublika miqyosidagi ilmiy-amaliy anjumanlar tashkil etiladi.","ru":"Департамент организует представление научных и стартап-проектов на конкурсы Агентства инновационного развития в рамках государственных научно-технических программ и по заказам других министерств. Ведётся оформление документов, смет, контроль распределения средств и мониторинг отчётов по проектам государственных программ. Проводятся конкурсы стартапов и инновационных проектов среди талантливой молодёжи, поддерживаются малые инновационные проекты студентов. Научные работы и результаты исследований университета коммерциализируются, организуются научно-практические конференции республиканского уровня.","en":"The department organizes submission of research and startup projects to contests held by the Agency for Innovative Development under state science and technology programs and on behalf of other ministries. It prepares project documents and budgets, oversees the allocation of funds, and monitors project reports. Startup and innovation contests are held for talented young people, and students’ small innovation projects are supported. University research results are commercialized, and national scientific-practical conferences are organized."}',
  '{"uz":"Ilmiy va startap loyihalarni tanlovlarga tayyorlash, loyihalarni yuritish, yoshlar innovatsiyalarini qoʻllab-quvvatlash, tadqiqot natijalarini tijoratlashtirish va ilmiy-amaliy anjumanlarni tashkil etish.","ru":"Готовить научные и стартап-проекты к конкурсам, сопровождать проекты, поддерживать молодёжные инновации, коммерциализировать результаты исследований и организовывать научно-практические конференции.","en":"Prepare research and startup projects for contests, administer those projects, support youth innovation, commercialize research results, and organize scientific-practical conferences."}',
  '{"uz":"Ilmiy-innovatsion faoliyat natijalarini ishlab chiqarishga joriy etish, universitet olimlari salohiyatidan samarali foydalanish va yuqori malakali ilmiy-pedagogik kadrlar tayyorlashga xizmat qilish.","ru":"Внедрять результаты научно-инновационной деятельности в производство, эффективно использовать потенциал учёных университета и готовить высококвалифицированные научно-педагогические кадры.","en":"Put scientific and innovation results into practice, use the university’s research capacity effectively, and support the training of highly qualified academic staff."}',
  '[{"full_name":"Maxmudjanov Sarvar Ulugʻbekovich","position":{"uz":"Boʻlim boshligʻi","ru":"Начальник департамента","en":"Head of Department"},"photo_url":"https://static.tuit.uz/uploads/1/8Ag66Rm6YP3BKPxOn4MgBlD8EbyVMYCI.png","phone":"(+998 71) 238-64-55","email":"s.makhmudjanov@gmail.com","reception_hours":{"uz":"Dushanba–Juma, 9:00–18:00","ru":"Понедельник–пятница, 9:00–18:00","en":"Monday–Friday, 9:00–18:00"}}]',
  '{"phone":"(+998 71) 238-64-55","phone_secondary":"(71) 238-64-39","email":"itttm@tuit.uz","email_secondary":"s.makhmudjanov@gmail.com","website":"https://science.tuit.uz","address":{"uz":"Toshkent shahri, Yunusobod tumani, Amir Temur koʻchasi, 108. TATU (E blok)","ru":"г. Ташкент, Юнусабадский район, улица Амира Темура, 108. ТУИТ (блок E)","en":"108 Amir Temur Street, Yunusobod District, Tashkent. TUIT, Block E"},"working_hours":{"uz":"Dushanba–Juma, 9:00–18:00","ru":"Понедельник–пятница, 9:00–18:00","en":"Monday–Friday, 9:00–18:00"},"map_url":"https://maps.google.com/?q=TUIT+Amir+Temur+108","socials":{"website":"https://science.tuit.uz"},"patents":[{"number":"FAP 2577","kind":{"uz":"Foydali model","ru":"Полезная модель","en":"Utility model"},"title":{"uz":"Past kuchlanishli havo elektr uzatish liniyalari holatini masofadan monitoring qilish qurilmasi","ru":"Устройство дистанционного мониторинга состояния воздушных линий электропередачи низкого напряжения","en":"Device for remote monitoring of low-voltage overhead power lines"},"authors":"Davronbekov Dilmurod Abdullajalilovich, Xayrullayev Alisher Fayzulla oʻgʻli, Xujamatov Xalimjon Ergashevich, Norkobilov Salim Abduxamidovich","registered_on":"10.09.2024","image_url":"https://static.tuit.uz/uploads/1/2EG0t-T9CSvr6H-d1aA06RHK1K5JL4SB.png"},{"number":"FAP 2600","kind":{"uz":"Foydali model","ru":"Полезная модель","en":"Utility model"},"title":{"uz":"Paxta gʻaramlarining namligi va haroratini oʻlchash qurilmasi","ru":"Устройство для измерения влажности и температуры хлопковых буртов","en":"Device for measuring moisture and temperature of cotton stacks"},"authors":"Davronbekov Dilmurod Abdullajalilovich, Norkobilov Salim Abduxamidovich, Xujamatov Xalimjon Ergashevich, Xayrullayev Alisher Fayzulla oʻgʻli","registered_on":"19.10.2024","image_url":"https://static.tuit.uz/uploads/1/w7vr6th9ZDexhCktMep7exhD267pNevF.png"},{"number":"IAP 7853","kind":{"uz":"Ixtiro","ru":"Изобретение","en":"Invention"},"title":{"uz":"Suv sathini ultratovushli aniqlash usuli","ru":"Способ ультразвукового определения уровня воды","en":"Ultrasonic method for detecting water level"},"authors":"Rajabov Farxat Farmanovich, Djumanov Jamoljon Xudaykulovich","registered_on":"25.10.2024","image_url":"https://static.tuit.uz/uploads/1/0tAnw7xMAtsf_kGC6s3Yy9Kof0t07LXI.png"}],"resources":[{"label":{"uz":"Ilmiy portal","ru":"Научный портал","en":"Science portal"},"url":"https://science.tuit.uz"},{"label":{"uz":"Tijoratlashtirish","ru":"Коммерциализация","en":"Commercialization"},"url":"https://science.tuit.uz/site/tijoratlashtirish"},{"label":{"uz":"Ilmiy tadqiqot loyihalari","ru":"Научно-исследовательские проекты","en":"Research projects"},"url":"https://science.tuit.uz/site/ilmiy_tadqiqot"},{"label":{"uz":"Konferensiyalar","ru":"Конференции","en":"Conferences"},"url":"https://conference.tuit.uz"},{"label":{"uz":"Innovatsion loyihalar tanlovi","ru":"Конкурс инновационных проектов","en":"Innovation project contest"},"url":"https://innovation.gov.uz/contest"},{"label":{"uz":"Ilmiy faoliyat reytingi","ru":"Рейтинг научной деятельности","en":"Research activity rating"},"url":"https://e-rating.tuit.uz"},{"label":{"uz":"ITK nizomi","ru":"Устав НТС","en":"Scientific and Technical Council regulations"},"url":"https://static.tuit.uz/uploads/1/PgphUnu9NF451auAGM522qekhgz-MZk0.pdf"},{"label":{"uz":"Vazirlar Mahkamasining 1030-son qarori","ru":"Постановление Кабинета Министров № 1030","en":"Cabinet of Ministers Resolution No. 1030"},"url":"https://lex.uz/docs/4662181"}],"notes":{"incubation":{"uz":"Boʻlim qoshida “TUIT Incubation Center” inkubatsiya markazi tashkil etilgan. Markaz talabalar uchun 7/24 rejimida ochiq va startap loyihalarni amalga oshirishga yordam beradi.","ru":"При департаменте создан инкубационный центр «TUIT Incubation Center». Центр открыт для студентов в режиме 7/24 и помогает реализовывать стартап-проекты.","en":"The TUIT Incubation Center operates under the department. It is open to students 24/7 and helps them carry out startup projects."},"council":{"uz":"Universitetda Ilmiy-texnik kengash tashkil etilgan. Uning maqsadi ilmiy-innovatsion faoliyat yoʻnalishlarini belgilash, natijalarni ishlab chiqarishga joriy etish, olimlar salohiyatidan samarali foydalanish va yuqori malakali ilmiy-pedagogik kadrlar tayyorlashdir.","ru":"В университете создан научно-технический совет. Его цель — определять направления научной и инновационной деятельности, внедрять результаты в производство, эффективно использовать потенциал учёных и готовить высококвалифицированные научно-педагогические кадры.","en":"The university has a Scientific and Technical Council. Its purpose is to set directions for scientific and innovation activity, put results into practice, use researchers’ capacity effectively, and train highly qualified academic staff."},"monitoring":{"uz":"Oʻzbekiston Respublikasi Vazirlar Mahkamasining 2019-yil 24-dekabrdagi 1030-son qarori ijrosi yuzasidan professor-oʻqituvchilarning ilmiy faoliyat natijalarini monitoring qilish tizimi ishga tushirilgan.","ru":"Во исполнение постановления Кабинета Министров Республики Узбекистан № 1030 от 24 декабря 2019 года запущена система мониторинга результатов научной деятельности профессорско-преподавательского состава.","en":"In line with Cabinet of Ministers Resolution No. 1030 of 24 December 2019, a system monitors the research results of faculty members."}},"gallery":["https://static.tuit.uz/uploads/1/z64w76KPvv6lStxNsOVEaZ4ybMNHpdLi.png","https://static.tuit.uz/uploads/1/9xO6h7eZWdFsc2-sGGojM1DUUqy-Y8gg.png","https://static.tuit.uz/uploads/1/bnP8p_dPeJVud-KKK3y_kIQZXEONNbLU.png","https://static.tuit.uz/uploads/1/Yd5NyLjwq7ENXVFGMQX40tmR0XZWYFsV.png","https://static.tuit.uz/uploads/1/RFTW3jJrvSpOwy0F48VnAUexfFU-zWLo.png"]}'
)
on conflict (id) do update set
  name = excluded.name,
  about = excluded.about,
  mission = excluded.mission,
  vision = excluded.vision,
  leadership = excluded.leadership,
  contacts = excluded.contacts,
  updated_at = now();

-- ---------------------------------------------------------------------------
-- Staff
-- ---------------------------------------------------------------------------

delete from public.staff
where full_name in (
  'Abdullayev Rustam Karimovich',
  'Yusupova Gulnora Baxtiyorovna',
  'Qodirov Akmal Sherzodovich',
  'Eshonkulova F.M.',
  'Allanyazov R.B.',
  'Xayrullayev A.F.'
);

insert into public.staff (unit, position, full_name, photo_url, phone, email, sort_order)
select '{"uz":"Rahbariyat","ru":"Руководство","en":"Management"}', '{"uz":"Boʻlim boshligʻi","ru":"Начальник департамента","en":"Head of Department"}', 'Maxmudjanov Sarvar Ulugʻbekovich', 'https://static.tuit.uz/uploads/1/8Ag66Rm6YP3BKPxOn4MgBlD8EbyVMYCI.png', '(+998 71) 238-64-55', 's.makhmudjanov@gmail.com', 10
where not exists (select 1 from public.staff s where s.full_name = 'Maxmudjanov Sarvar Ulugʻbekovich');

-- ---------------------------------------------------------------------------
-- Activity areas & services
-- ---------------------------------------------------------------------------

delete from public.activity_areas
where slug in ('research-coordination', 'startup-incubation', 'academic-staff');

insert into public.activity_areas (slug, title, description, icon, sort_order) values
  ('project-contests',
   '{"uz":"Ilmiy va startap loyihalar tanlovi","ru":"Конкурсы научных и стартап-проектов","en":"Research and startup project contests"}',
   '{"uz":"Innovatsion rivojlanish agentligi va vazirliklar tanlovlariga ilmiy hamda startap loyihalarni taqdim etish boʻyicha tashkiliy ishlar: professor-oʻqituvchilarni xabardor qilish va tashabbuskor loyihalarni tanlash.","ru":"Организационная работа по представлению научных и стартап-проектов на конкурсы Агентства инновационного развития и министерств: информирование преподавателей и отбор инициативных проектов.","en":"Organizational work for submitting research and startup projects to contests of the Agency for Innovative Development and ministries, including informing faculty and selecting initiative-based projects."}',
   'file-text', 10),
  ('project-administration',
   '{"uz":"Loyihalarni yuritish","ru":"Сопровождение проектов","en":"Project administration"}',
   '{"uz":"Davlat dasturlari loyihalari uchun tashkiliy hujjatlar, smetalar, mablagʻlarning toʻgʻri taqsimlanishi va hisobotlar monitoringi.","ru":"Организационные документы, сметы, контроль правильного распределения средств и мониторинг отчётов по проектам государственных программ.","en":"Organizational documents, budgets, oversight of fund allocation, and report monitoring for projects under state programs."}',
   'briefcase', 20),
  ('youth-innovation',
   '{"uz":"Yoshlar startap va innovatsiyalari","ru":"Молодёжные стартапы и инновации","en":"Youth startups and innovation"}',
   '{"uz":"Iqtidorli yoshlar oʻrtasida startap va innovatsion loyihalar tanlovini tashkil etish, talabalarning kichik innovatsion loyihalari uchun qulay sharoit yaratish.","ru":"Организация конкурсов стартапов и инновационных проектов среди талантливой молодёжи и создание условий для малых инновационных проектов студентов.","en":"Organizing startup and innovation contests for talented young people and creating conditions for students’ small innovation projects."}',
   'rocket', 30),
  ('commercialization',
   '{"uz":"Tijoratlashtirish","ru":"Коммерциализация","en":"Commercialization"}',
   '{"uz":"Universitetning ilmiy ishlari va tadqiqot natijalarini tijoratlashtirish. Tijoratlashtiriladigan loyihalar haqida maʼlumot science.tuit.uz saytida.","ru":"Коммерциализация научных работ и результатов исследований университета. Сведения о коммерциализируемых проектах размещены на science.tuit.uz.","en":"Commercialization of university research and results. Information on projects available for commercialization is published at science.tuit.uz."}',
   'handshake', 40),
  ('conferences',
   '{"uz":"Ilmiy-amaliy anjumanlar","ru":"Научно-практические конференции","en":"Scientific-practical conferences"}',
   '{"uz":"Respublika miqyosida oʻtkaziladigan ilmiy-amaliy anjumanlarni tashkil etish. Tadbirlar haqida batafsil maʼlumot conference.tuit.uz saytida.","ru":"Организация научно-практических конференций республиканского уровня. Подробности о мероприятиях — на conference.tuit.uz.","en":"Organizing national scientific-practical conferences. Event details are published at conference.tuit.uz."}',
   'calendar', 50)
on conflict (slug) do update set
  title = excluded.title,
  description = excluded.description,
  icon = excluded.icon,
  sort_order = excluded.sort_order,
  updated_at = now();

delete from public.services
where slug in ('ip-protection', 'grant-support', 'lab-access', 'industry-contracts', 'journal-publishing');

insert into public.services (slug, title, description, icon, sort_order) values
  ('contest-support',
   '{"uz":"Tanlovlarga loyiha taqdim etish","ru":"Подача проектов на конкурсы","en":"Contest project submission"}',
   '{"uz":"Davlat ilmiy-texnika dasturlari va vazirlik buyurtmalari boʻyicha tanlovlarga ilmiy va startap loyihalarni tayyorlashda tashkiliy yordam.","ru":"Организационная помощь в подготовке научных и стартап-проектов к конкурсам государственных научно-технических программ и заказам министерств.","en":"Organizational help preparing research and startup projects for state science and technology contests and ministry calls."}',
   'file-text', 10),
  ('project-documents',
   '{"uz":"Loyiha hujjatlari va hisobotlar","ru":"Документы и отчёты проектов","en":"Project documents and reports"}',
   '{"uz":"Safar, vaqtinchalik ijodiy guruhlar, smeta, mablagʻlar taqsimoti va loyiha hisobotlari boʻyicha hujjatlarni rasmiylashtirish.","ru":"Оформление документов по командировкам, временным творческим коллективам, сметам, распределению средств и отчётам проектов.","en":"Preparing documents for travel, temporary creative teams, budgets, fund allocation, and project reports."}',
   'briefcase', 20),
  ('patent-support',
   '{"uz":"Patent olish","ru":"Получение патента","en":"Patent support"}',
   '{"uz":"Universitet olimlari, tadqiqotchilari va talabalari yaratgan ixtiro yoki foydali modelga patent olish imkoniyati.","ru":"Возможность получить патент на изобретение или полезную модель, созданные учёными, исследователями и студентами университета.","en":"Support for obtaining a patent on an invention or utility model created by university researchers, scientists, and students."}',
   'shield-check', 30),
  ('incubation-access',
   '{"uz":"Inkubatsiya markazi","ru":"Инкубационный центр","en":"Incubation center"}',
   '{"uz":"TUIT Incubation Center talabalar uchun 7/24 rejimida ochiq va startap loyihalarni amalga oshirishga yordam beradi.","ru":"TUIT Incubation Center открыт для студентов в режиме 7/24 и помогает реализовывать стартап-проекты.","en":"TUIT Incubation Center is open to students 24/7 and helps them carry out startup projects."}',
   'rocket', 40),
  ('research-monitoring',
   '{"uz":"Ilmiy faoliyat monitoringi","ru":"Мониторинг научной деятельности","en":"Research activity monitoring"}',
   '{"uz":"Professor-oʻqituvchilarning ilmiy faoliyat natijalari 1030-son qaror ijrosi doirasida monitoring qilinadi. Batafsil: e-rating.tuit.uz.","ru":"Результаты научной деятельности преподавателей мониторятся во исполнение постановления № 1030. Подробнее: e-rating.tuit.uz.","en":"Faculty research results are monitored under Resolution No. 1030. Details: e-rating.tuit.uz."}',
   'graduation-cap', 50)
on conflict (slug) do update set
  title = excluded.title,
  description = excluded.description,
  icon = excluded.icon,
  sort_order = excluded.sort_order,
  updated_at = now();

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
