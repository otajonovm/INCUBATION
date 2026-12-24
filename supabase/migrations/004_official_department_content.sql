-- Replace the earlier demo department rows with the official content from
-- https://tuit.uz/ilmiy-tadqiqot-bolimi (updated 06.11.2026).
-- Safe to re-run. Does not touch labs, professors, projects, or submissions.

begin;

update public.department_info
set
  name = '{"uz":"Sunʼiy intellekt va innovatsion ekotizimni rivojlantirish boʻlimi","ru":"Департамент искусственного интеллекта и развития инновационной экосистемы","en":"Department of Artificial Intelligence and Innovation Ecosystem Development"}'::jsonb,
  about = '{"uz":"Boʻlim Innovatsion rivojlanish agentligi tomonidan davlat ilmiy-texnika dasturlari doirasida hamda boshqa vazirliklarning buyurtmalari asosida oʻtkaziladigan tanlovlarga ilmiy va startap loyihalarni taqdim etishni tashkil etadi. Davlat dasturlari boʻyicha loyiha hujjatlari, smetalar, mablagʻlar taqsimoti va hisobotlar monitoringi yuritiladi. Iqtidorli yoshlar oʻrtasida startap va innovatsion loyihalar tanlovlari oʻtkaziladi, talabalarning kichik innovatsion loyihalari qoʻllab-quvvatlanadi. Universitet ilmiy ishlari va tadqiqot natijalari tijoratlashtiriladi, respublika miqyosidagi ilmiy-amaliy anjumanlar tashkil etiladi.","ru":"Департамент организует представление научных и стартап-проектов на конкурсы Агентства инновационного развития в рамках государственных научно-технических программ и по заказам других министерств. Ведётся оформление документов, смет, контроль распределения средств и мониторинг отчётов по проектам государственных программ. Проводятся конкурсы стартапов и инновационных проектов среди талантливой молодёжи, поддерживаются малые инновационные проекты студентов. Научные работы и результаты исследований университета коммерциализируются, организуются научно-практические конференции республиканского уровня.","en":"The department organizes submission of research and startup projects to contests held by the Agency for Innovative Development under state science and technology programs and on behalf of other ministries. It prepares project documents and budgets, oversees the allocation of funds, and monitors project reports. Startup and innovation contests are held for talented young people, and students’ small innovation projects are supported. University research results are commercialized, and national scientific-practical conferences are organized."}'::jsonb,
  mission = '{"uz":"Ilmiy va startap loyihalarni tanlovlarga tayyorlash, loyihalarni yuritish, yoshlar innovatsiyalarini qoʻllab-quvvatlash, tadqiqot natijalarini tijoratlashtirish va ilmiy-amaliy anjumanlarni tashkil etish.","ru":"Готовить научные и стартап-проекты к конкурсам, сопровождать проекты, поддерживать молодёжные инновации, коммерциализировать результаты исследований и организовывать научно-практические конференции.","en":"Prepare research and startup projects for contests, administer those projects, support youth innovation, commercialize research results, and organize scientific-practical conferences."}'::jsonb,
  vision = '{"uz":"Ilmiy-innovatsion faoliyat natijalarini ishlab chiqarishga joriy etish, universitet olimlari salohiyatidan samarali foydalanish va yuqori malakali ilmiy-pedagogik kadrlar tayyorlashga xizmat qilish.","ru":"Внедрять результаты научно-инновационной деятельности в производство, эффективно использовать потенциал учёных университета и готовить высококвалифицированные научно-педагогические кадры.","en":"Put scientific and innovation results into practice, use the university’s research capacity effectively, and support the training of highly qualified academic staff."}'::jsonb,
  leadership = '[{"full_name":"Maxmudjanov Sarvar Ulugʻbekovich","position":{"uz":"Boʻlim boshligʻi","ru":"Начальник департамента","en":"Head of Department"},"photo_url":"https://static.tuit.uz/uploads/1/8Ag66Rm6YP3BKPxOn4MgBlD8EbyVMYCI.png","phone":"(+998 71) 238-64-55","email":"s.makhmudjanov@gmail.com","reception_hours":{"uz":"Dushanba–Juma, 9:00–18:00","ru":"Понедельник–пятница, 9:00–18:00","en":"Monday–Friday, 9:00–18:00"}}]'::jsonb,
  contacts = '{"phone":"(+998 71) 238-64-55","phone_secondary":"(71) 238-64-39","email":"itttm@tuit.uz","email_secondary":"s.makhmudjanov@gmail.com","website":"https://science.tuit.uz","address":{"uz":"Toshkent shahri, Yunusobod tumani, Amir Temur koʻchasi, 108. TATU (E blok)","ru":"г. Ташкент, Юнусабадский район, улица Амира Темура, 108. ТУИТ (блок E)","en":"108 Amir Temur Street, Yunusobod District, Tashkent. TUIT, Block E"},"working_hours":{"uz":"Dushanba–Juma, 9:00–18:00","ru":"Понедельник–пятница, 9:00–18:00","en":"Monday–Friday, 9:00–18:00"},"map_url":"https://maps.google.com/?q=TUIT+Amir+Temur+108","socials":{"website":"https://science.tuit.uz"},"patents":[{"number":"FAP 2577","kind":{"uz":"Foydali model","ru":"Полезная модель","en":"Utility model"},"title":{"uz":"Past kuchlanishli havo elektr uzatish liniyalari holatini masofadan monitoring qilish qurilmasi","ru":"Устройство дистанционного мониторинга состояния воздушных линий электропередачи низкого напряжения","en":"Device for remote monitoring of low-voltage overhead power lines"},"authors":"Davronbekov Dilmurod Abdullajalilovich, Xayrullayev Alisher Fayzulla oʻgʻli, Xujamatov Xalimjon Ergashevich, Norkobilov Salim Abduxamidovich","registered_on":"10.09.2024","image_url":"https://static.tuit.uz/uploads/1/2EG0t-T9CSvr6H-d1aA06RHK1K5JL4SB.png"},{"number":"FAP 2600","kind":{"uz":"Foydali model","ru":"Полезная модель","en":"Utility model"},"title":{"uz":"Paxta gʻaramlarining namligi va haroratini oʻlchash qurilmasi","ru":"Устройство для измерения влажности и температуры хлопковых буртов","en":"Device for measuring moisture and temperature of cotton stacks"},"authors":"Davronbekov Dilmurod Abdullajalilovich, Norkobilov Salim Abduxamidovich, Xujamatov Xalimjon Ergashevich, Xayrullayev Alisher Fayzulla oʻgʻli","registered_on":"19.10.2024","image_url":"https://static.tuit.uz/uploads/1/w7vr6th9ZDexhCktMep7exhD267pNevF.png"},{"number":"IAP 7853","kind":{"uz":"Ixtiro","ru":"Изобретение","en":"Invention"},"title":{"uz":"Suv sathini ultratovushli aniqlash usuli","ru":"Способ ультразвукового определения уровня воды","en":"Ultrasonic method for detecting water level"},"authors":"Rajabov Farxat Farmanovich, Djumanov Jamoljon Xudaykulovich","registered_on":"25.10.2024","image_url":"https://static.tuit.uz/uploads/1/0tAnw7xMAtsf_kGC6s3Yy9Kof0t07LXI.png"}],"resources":[{"label":{"uz":"Ilmiy portal","ru":"Научный портал","en":"Science portal"},"url":"https://science.tuit.uz"},{"label":{"uz":"Tijoratlashtirish","ru":"Коммерциализация","en":"Commercialization"},"url":"https://science.tuit.uz/site/tijoratlashtirish"},{"label":{"uz":"Ilmiy tadqiqot loyihalari","ru":"Научно-исследовательские проекты","en":"Research projects"},"url":"https://science.tuit.uz/site/ilmiy_tadqiqot"},{"label":{"uz":"Konferensiyalar","ru":"Конференции","en":"Conferences"},"url":"https://conference.tuit.uz"},{"label":{"uz":"Innovatsion loyihalar tanlovi","ru":"Конкурс инновационных проектов","en":"Innovation project contest"},"url":"https://innovation.gov.uz/contest"},{"label":{"uz":"Ilmiy faoliyat reytingi","ru":"Рейтинг научной деятельности","en":"Research activity rating"},"url":"https://e-rating.tuit.uz"},{"label":{"uz":"ITK nizomi","ru":"Устав НТС","en":"Scientific and Technical Council regulations"},"url":"https://static.tuit.uz/uploads/1/PgphUnu9NF451auAGM522qekhgz-MZk0.pdf"},{"label":{"uz":"Vazirlar Mahkamasining 1030-son qarori","ru":"Постановление Кабинета Министров № 1030","en":"Cabinet of Ministers Resolution No. 1030"},"url":"https://lex.uz/docs/4662181"}],"notes":{"incubation":{"uz":"Boʻlim qoshida “TUIT Incubation Center” inkubatsiya markazi tashkil etilgan. Markaz talabalar uchun 7/24 rejimida ochiq va startap loyihalarni amalga oshirishga yordam beradi.","ru":"При департаменте создан инкубационный центр «TUIT Incubation Center». Центр открыт для студентов в режиме 7/24 и помогает реализовывать стартап-проекты.","en":"The TUIT Incubation Center operates under the department. It is open to students 24/7 and helps them carry out startup projects."},"council":{"uz":"Universitetda Ilmiy-texnik kengash tashkil etilgan. Uning maqsadi ilmiy-innovatsion faoliyat yoʻnalishlarini belgilash, natijalarni ishlab chiqarishga joriy etish, olimlar salohiyatidan samarali foydalanish va yuqori malakali ilmiy-pedagogik kadrlar tayyorlashdir.","ru":"В университете создан научно-технический совет. Его цель — определять направления научной и инновационной деятельности, внедрять результаты в производство, эффективно использовать потенциал учёных и готовить высококвалифицированные научно-педагогические кадры.","en":"The university has a Scientific and Technical Council. Its purpose is to set directions for scientific and innovation activity, put results into practice, use researchers’ capacity effectively, and train highly qualified academic staff."},"monitoring":{"uz":"Oʻzbekiston Respublikasi Vazirlar Mahkamasining 2019-yil 24-dekabrdagi 1030-son qarori ijrosi yuzasidan professor-oʻqituvchilarning ilmiy faoliyat natijalarini monitoring qilish tizimi ishga tushirilgan.","ru":"Во исполнение постановления Кабинета Министров Республики Узбекистан № 1030 от 24 декабря 2019 года запущена система мониторинга результатов научной деятельности профессорско-преподавательского состава.","en":"In line with Cabinet of Ministers Resolution No. 1030 of 24 December 2019, a system monitors the research results of faculty members."}},"gallery":["https://static.tuit.uz/uploads/1/z64w76KPvv6lStxNsOVEaZ4ybMNHpdLi.png","https://static.tuit.uz/uploads/1/9xO6h7eZWdFsc2-sGGojM1DUUqy-Y8gg.png","https://static.tuit.uz/uploads/1/bnP8p_dPeJVud-KKK3y_kIQZXEONNbLU.png","https://static.tuit.uz/uploads/1/Yd5NyLjwq7ENXVFGMQX40tmR0XZWYFsV.png","https://static.tuit.uz/uploads/1/RFTW3jJrvSpOwy0F48VnAUexfFU-zWLo.png"]}'::jsonb,
  updated_at = now()
where id = 1;

-- Insert the official row only when the singleton does not exist yet.
insert into public.department_info (id, name, about, mission, vision, leadership, contacts)
values (
  1,
  '{"uz":"Sunʼiy intellekt va innovatsion ekotizimni rivojlantirish boʻlimi","ru":"Департамент искусственного интеллекта и развития инновационной экосистемы","en":"Department of Artificial Intelligence and Innovation Ecosystem Development"}'::jsonb,
  '{"uz":"Boʻlim Innovatsion rivojlanish agentligi va vazirliklar tanlovlariga ilmiy hamda startap loyihalarni taqdim etishni tashkil etadi.","ru":"Департамент организует представление научных и стартап-проектов на конкурсы.","en":"The department organizes submission of research and startup projects to contests."}'::jsonb,
  '{"uz":"Ilmiy va startap loyihalarni tanlovlarga tayyorlash.","ru":"Готовить научные и стартап-проекты к конкурсам.","en":"Prepare research and startup projects for contests."}'::jsonb,
  '{"uz":"Ilmiy natijalarni amaliyotga joriy etish.","ru":"Внедрять научные результаты в практику.","en":"Put research results into practice."}'::jsonb,
  '[{"full_name":"Maxmudjanov Sarvar Ulugʻbekovich","position":{"uz":"Boʻlim boshligʻi","ru":"Начальник департамента","en":"Head of Department"},"photo_url":"https://static.tuit.uz/uploads/1/8Ag66Rm6YP3BKPxOn4MgBlD8EbyVMYCI.png","phone":"(+998 71) 238-64-55","email":"s.makhmudjanov@gmail.com","reception_hours":{"uz":"Dushanba–Juma, 9:00–18:00","ru":"Понедельник–пятница, 9:00–18:00","en":"Monday–Friday, 9:00–18:00"}}]'::jsonb,
  '{"phone":"(+998 71) 238-64-55","phone_secondary":"(71) 238-64-39","email":"itttm@tuit.uz","email_secondary":"s.makhmudjanov@gmail.com","website":"https://science.tuit.uz"}'::jsonb
)
on conflict (id) do nothing;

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
select
  '{"uz":"Rahbariyat","ru":"Руководство","en":"Management"}'::jsonb,
  '{"uz":"Boʻlim boshligʻi","ru":"Начальник департамента","en":"Head of Department"}'::jsonb,
  'Maxmudjanov Sarvar Ulugʻbekovich',
  'https://static.tuit.uz/uploads/1/8Ag66Rm6YP3BKPxOn4MgBlD8EbyVMYCI.png',
  '(+998 71) 238-64-55',
  's.makhmudjanov@gmail.com',
  10
where not exists (
  select 1 from public.staff where full_name = 'Maxmudjanov Sarvar Ulugʻbekovich'
);

delete from public.activity_areas
where slug in ('research-coordination', 'startup-incubation', 'academic-staff');

insert into public.activity_areas (slug, title, description, icon, sort_order) values
  ('project-contests',
   '{"uz":"Ilmiy va startap loyihalar tanlovi","ru":"Конкурсы научных и стартап-проектов","en":"Research and startup project contests"}',
   '{"uz":"Innovatsion rivojlanish agentligi va vazirliklar tanlovlariga ilmiy hamda startap loyihalarni taqdim etish boʻyicha tashkiliy ishlar.","ru":"Организационная работа по представлению научных и стартап-проектов на конкурсы.","en":"Organizational work for submitting research and startup projects to contests."}',
   'file-text', 10),
  ('project-administration',
   '{"uz":"Loyihalarni yuritish","ru":"Сопровождение проектов","en":"Project administration"}',
   '{"uz":"Davlat dasturlari loyihalari uchun hujjatlar, smetalar, mablagʻlar taqsimoti va hisobotlar monitoringi.","ru":"Документы, сметы, контроль средств и мониторинг отчётов по проектам государственных программ.","en":"Documents, budgets, fund oversight, and report monitoring for state-program projects."}',
   'briefcase', 20),
  ('youth-innovation',
   '{"uz":"Yoshlar startap va innovatsiyalari","ru":"Молодёжные стартапы и инновации","en":"Youth startups and innovation"}',
   '{"uz":"Iqtidorli yoshlar oʻrtasida startap va innovatsion loyihalar tanlovi hamda talabalarning kichik innovatsion loyihalari.","ru":"Конкурсы стартапов среди молодёжи и малые инновационные проекты студентов.","en":"Youth startup contests and students’ small innovation projects."}',
   'rocket', 30),
  ('commercialization',
   '{"uz":"Tijoratlashtirish","ru":"Коммерциализация","en":"Commercialization"}',
   '{"uz":"Universitet ilmiy ishlari va tadqiqot natijalarini tijoratlashtirish.","ru":"Коммерциализация научных работ и результатов исследований университета.","en":"Commercialization of university research results."}',
   'handshake', 40),
  ('conferences',
   '{"uz":"Ilmiy-amaliy anjumanlar","ru":"Научно-практические конференции","en":"Scientific-practical conferences"}',
   '{"uz":"Respublika miqyosidagi ilmiy-amaliy anjumanlarni tashkil etish.","ru":"Организация научно-практических конференций республиканского уровня.","en":"Organizing national scientific-practical conferences."}',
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
   '{"uz":"Tanlovlarga ilmiy va startap loyihalarni tayyorlashda tashkiliy yordam.","ru":"Организационная помощь в подготовке проектов к конкурсам.","en":"Organizational help preparing projects for contests."}',
   'file-text', 10),
  ('project-documents',
   '{"uz":"Loyiha hujjatlari va hisobotlar","ru":"Документы и отчёты проектов","en":"Project documents and reports"}',
   '{"uz":"Loyiha hujjatlari, smeta va hisobotlarni rasmiylashtirish.","ru":"Оформление документов, смет и отчётов проектов.","en":"Preparing project documents, budgets, and reports."}',
   'briefcase', 20),
  ('patent-support',
   '{"uz":"Patent olish","ru":"Получение патента","en":"Patent support"}',
   '{"uz":"Ixtiro yoki foydali modelga patent olish imkoniyati.","ru":"Возможность получить патент на изобретение или полезную модель.","en":"Support for obtaining a patent on an invention or utility model."}',
   'shield-check', 30),
  ('incubation-access',
   '{"uz":"Inkubatsiya markazi","ru":"Инкубационный центр","en":"Incubation center"}',
   '{"uz":"TUIT Incubation Center talabalar uchun 7/24 rejimida ochiq.","ru":"TUIT Incubation Center открыт для студентов в режиме 7/24.","en":"TUIT Incubation Center is open to students 24/7."}',
   'rocket', 40),
  ('research-monitoring',
   '{"uz":"Ilmiy faoliyat monitoringi","ru":"Мониторинг научной деятельности","en":"Research activity monitoring"}',
   '{"uz":"Professor-oʻqituvchilarning ilmiy faoliyati 1030-son qaror ijrosi doirasida monitoring qilinadi.","ru":"Научная деятельность преподавателей мониторится во исполнение постановления № 1030.","en":"Faculty research activity is monitored under Resolution No. 1030."}',
   'graduation-cap', 50)
on conflict (slug) do update set
  title = excluded.title,
  description = excluded.description,
  icon = excluded.icon,
  sort_order = excluded.sort_order,
  updated_at = now();

update public.site_content
set
  value = '{"startups":"42","itProjects":"27","investments":"25.3 mlrd","students":"3"}'::jsonb,
  updated_at = now()
where key = 'site_stats'
  and (
    value ->> 'startups' in ('8+', '8')
    or value ->> 'students' in ('150+', '150')
    or coalesce(value ->> 'investments', '') like '%2.5M%'
    or value ->> 'itProjects' = '45+'
  );

insert into public.site_content (key, value, updated_at)
select
  'site_stats',
  '{"startups":"42","itProjects":"27","investments":"25.3 mlrd","students":"3"}'::jsonb,
  now()
where not exists (select 1 from public.site_content where key = 'site_stats');

commit;
