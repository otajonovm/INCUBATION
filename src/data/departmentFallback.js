// Official department content used when Supabase tables are missing, empty,
// or still contain the earlier demo rows. Shapes mirror department_info.

const loc = (uz, ru, en) => ({ uz, ru, en })

export const departmentInfo = {
  name: loc(
    'Sunʼiy intellekt va innovatsion ekotizimni rivojlantirish boʻlimi',
    'Департамент искусственного интеллекта и развития инновационной экосистемы',
    'Department of Artificial Intelligence and Innovation Ecosystem Development',
  ),
  about: loc(
    'Boʻlim Innovatsion rivojlanish agentligi tomonidan davlat ilmiy-texnika dasturlari doirasida hamda boshqa vazirliklarning buyurtmalari asosida oʻtkaziladigan tanlovlarga ilmiy va startap loyihalarni taqdim etishni tashkil etadi. Davlat dasturlari boʻyicha loyiha hujjatlari, smetalar, mablagʻlar taqsimoti va hisobotlar monitoringi yuritiladi. Iqtidorli yoshlar oʻrtasida startap va innovatsion loyihalar tanlovlari oʻtkaziladi, talabalarning kichik innovatsion loyihalari qoʻllab-quvvatlanadi. Universitet ilmiy ishlari va tadqiqot natijalari tijoratlashtiriladi, respublika miqyosidagi ilmiy-amaliy anjumanlar tashkil etiladi.',
    'Департамент организует представление научных и стартап-проектов на конкурсы Агентства инновационного развития в рамках государственных научно-технических программ и по заказам других министерств. Ведётся оформление документов, смет, контроль распределения средств и мониторинг отчётов по проектам государственных программ. Проводятся конкурсы стартапов и инновационных проектов среди талантливой молодёжи, поддерживаются малые инновационные проекты студентов. Научные работы и результаты исследований университета коммерциализируются, организуются научно-практические конференции республиканского уровня.',
    'The department organizes submission of research and startup projects to contests held by the Agency for Innovative Development under state science and technology programs and on behalf of other ministries. It prepares project documents and budgets, oversees the allocation of funds, and monitors project reports. Startup and innovation contests are held for talented young people, and students’ small innovation projects are supported. University research results are commercialized, and national scientific-practical conferences are organized.',
  ),
  mission: loc(
    'Ilmiy va startap loyihalarni tanlovlarga tayyorlash, loyihalarni yuritish, yoshlar innovatsiyalarini qoʻllab-quvvatlash, tadqiqot natijalarini tijoratlashtirish va ilmiy-amaliy anjumanlarni tashkil etish.',
    'Готовить научные и стартап-проекты к конкурсам, сопровождать проекты, поддерживать молодёжные инновации, коммерциализировать результаты исследований и организовывать научно-практические конференции.',
    'Prepare research and startup projects for contests, administer those projects, support youth innovation, commercialize research results, and organize scientific-practical conferences.',
  ),
  vision: loc(
    'Ilmiy-innovatsion faoliyat natijalarini ishlab chiqarishga joriy etish, universitet olimlari salohiyatidan samarali foydalanish va yuqori malakali ilmiy-pedagogik kadrlar tayyorlashga xizmat qilish.',
    'Внедрять результаты научно-инновационной деятельности в производство, эффективно использовать потенциал учёных университета и готовить высококвалифицированные научно-педагогические кадры.',
    'Put scientific and innovation results into practice, use the university’s research capacity effectively, and support the training of highly qualified academic staff.',
  ),
  leadership: [
    {
      full_name: 'Maxmudjanov Sarvar Ulugʻbekovich',
      position: loc('Boʻlim boshligʻi', 'Начальник департамента', 'Head of Department'),
      photo_url: 'https://static.tuit.uz/uploads/1/8Ag66Rm6YP3BKPxOn4MgBlD8EbyVMYCI.png',
      phone: '(+998 71) 238-64-55',
      email: 's.makhmudjanov@gmail.com',
      reception_hours: loc(
        'Dushanba–Juma, 9:00–18:00',
        'Понедельник–пятница, 9:00–18:00',
        'Monday–Friday, 9:00–18:00',
      ),
    },
  ],
  contacts: {
    phone: '(+998 71) 238-64-55',
    phone_secondary: '(71) 238-64-39',
    email: 'itttm@tuit.uz',
    email_secondary: 's.makhmudjanov@gmail.com',
    website: 'https://science.tuit.uz',
    address: loc(
      'Toshkent shahri, Yunusobod tumani, Amir Temur koʻchasi, 108. TATU (E blok)',
      'г. Ташкент, Юнусабадский район, улица Амира Темура, 108. ТУИТ (блок E)',
      '108 Amir Temur Street, Yunusobod District, Tashkent. TUIT, Block E',
    ),
    working_hours: loc(
      'Dushanba–Juma, 9:00–18:00',
      'Понедельник–пятница, 9:00–18:00',
      'Monday–Friday, 9:00–18:00',
    ),
    map_url: 'https://maps.google.com/?q=TUIT+Amir+Temur+108',
    socials: { website: 'https://science.tuit.uz' },
    patents: [
      {
        number: 'FAP 2577',
        kind: loc('Foydali model', 'Полезная модель', 'Utility model'),
        title: loc(
          'Past kuchlanishli havo elektr uzatish liniyalari holatini masofadan monitoring qilish qurilmasi',
          'Устройство дистанционного мониторинга состояния воздушных линий электропередачи низкого напряжения',
          'Device for remote monitoring of low-voltage overhead power lines',
        ),
        authors: 'Davronbekov Dilmurod Abdullajalilovich, Xayrullayev Alisher Fayzulla oʻgʻli, Xujamatov Xalimjon Ergashevich, Norkobilov Salim Abduxamidovich',
        registered_on: '10.09.2024',
        image_url: 'https://static.tuit.uz/uploads/1/2EG0t-T9CSvr6H-d1aA06RHK1K5JL4SB.png',
      },
      {
        number: 'FAP 2600',
        kind: loc('Foydali model', 'Полезная модель', 'Utility model'),
        title: loc(
          'Paxta gʻaramlarining namligi va haroratini oʻlchash qurilmasi',
          'Устройство для измерения влажности и температуры хлопковых буртов',
          'Device for measuring moisture and temperature of cotton stacks',
        ),
        authors: 'Davronbekov Dilmurod Abdullajalilovich, Norkobilov Salim Abduxamidovich, Xujamatov Xalimjon Ergashevich, Xayrullayev Alisher Fayzulla oʻgʻli',
        registered_on: '19.10.2024',
        image_url: 'https://static.tuit.uz/uploads/1/w7vr6th9ZDexhCktMep7exhD267pNevF.png',
      },
      {
        number: 'IAP 7853',
        kind: loc('Ixtiro', 'Изобретение', 'Invention'),
        title: loc(
          'Suv sathini ultratovushli aniqlash usuli',
          'Способ ультразвукового определения уровня воды',
          'Ultrasonic method for detecting water level',
        ),
        authors: 'Rajabov Farxat Farmanovich, Djumanov Jamoljon Xudaykulovich',
        registered_on: '25.10.2024',
        image_url: 'https://static.tuit.uz/uploads/1/0tAnw7xMAtsf_kGC6s3Yy9Kof0t07LXI.png',
      },
    ],
    resources: [
      { label: loc('Ilmiy portal', 'Научный портал', 'Science portal'), url: 'https://science.tuit.uz' },
      { label: loc('Tijoratlashtirish', 'Коммерциализация', 'Commercialization'), url: 'https://science.tuit.uz/site/tijoratlashtirish' },
      { label: loc('Ilmiy tadqiqot loyihalari', 'Научно-исследовательские проекты', 'Research projects'), url: 'https://science.tuit.uz/site/ilmiy_tadqiqot' },
      { label: loc('Konferensiyalar', 'Конференции', 'Conferences'), url: 'https://conference.tuit.uz' },
      { label: loc('Innovatsion loyihalar tanlovi', 'Конкурс инновационных проектов', 'Innovation project contest'), url: 'https://innovation.gov.uz/contest' },
      { label: loc('Ilmiy faoliyat reytingi', 'Рейтинг научной деятельности', 'Research activity rating'), url: 'https://e-rating.tuit.uz' },
      { label: loc('ITK nizomi', 'Устав НТС', 'Scientific and Technical Council regulations'), url: 'https://static.tuit.uz/uploads/1/PgphUnu9NF451auAGM522qekhgz-MZk0.pdf' },
      { label: loc('Vazirlar Mahkamasining 1030-son qarori', 'Постановление Кабинета Министров № 1030', 'Cabinet of Ministers Resolution No. 1030'), url: 'https://lex.uz/docs/4662181' },
    ],
    notes: {
      incubation: loc(
        'Boʻlim qoshida “TUIT Incubation Center” inkubatsiya markazi tashkil etilgan. Markaz talabalar uchun 7/24 rejimida ochiq va startap loyihalarni amalga oshirishga yordam beradi.',
        'При департаменте создан инкубационный центр «TUIT Incubation Center». Центр открыт для студентов в режиме 7/24 и помогает реализовывать стартап-проекты.',
        'The TUIT Incubation Center operates under the department. It is open to students 24/7 and helps them carry out startup projects.',
      ),
      council: loc(
        'Universitetda Ilmiy-texnik kengash tashkil etilgan. Uning maqsadi ilmiy-innovatsion faoliyat yoʻnalishlarini belgilash, natijalarni ishlab chiqarishga joriy etish, olimlar salohiyatidan samarali foydalanish va yuqori malakali ilmiy-pedagogik kadrlar tayyorlashdir.',
        'В университете создан научно-технический совет. Его цель — определять направления научной и инновационной деятельности, внедрять результаты в производство, эффективно использовать потенциал учёных и готовить высококвалифицированные научно-педагогические кадры.',
        'The university has a Scientific and Technical Council. Its purpose is to set directions for scientific and innovation activity, put results into practice, use researchers’ capacity effectively, and train highly qualified academic staff.',
      ),
      monitoring: loc(
        'Oʻzbekiston Respublikasi Vazirlar Mahkamasining 2019-yil 24-dekabrdagi 1030-son qarori ijrosi yuzasidan professor-oʻqituvchilarning ilmiy faoliyat natijalarini monitoring qilish tizimi ishga tushirilgan.',
        'Во исполнение постановления Кабинета Министров Республики Узбекистан № 1030 от 24 декабря 2019 года запущена система мониторинга результатов научной деятельности профессорско-преподавательского состава.',
        'In line with Cabinet of Ministers Resolution No. 1030 of 24 December 2019, a system monitors the research results of faculty members.',
      ),
    },
    gallery: [
      'https://static.tuit.uz/uploads/1/z64w76KPvv6lStxNsOVEaZ4ybMNHpdLi.png',
      'https://static.tuit.uz/uploads/1/9xO6h7eZWdFsc2-sGGojM1DUUqy-Y8gg.png',
      'https://static.tuit.uz/uploads/1/bnP8p_dPeJVud-KKK3y_kIQZXEONNbLU.png',
      'https://static.tuit.uz/uploads/1/Yd5NyLjwq7ENXVFGMQX40tmR0XZWYFsV.png',
      'https://static.tuit.uz/uploads/1/RFTW3jJrvSpOwy0F48VnAUexfFU-zWLo.png',
    ],
  },
}

export const staff = [
  {
    id: 'staff-head',
    unit: loc('Rahbariyat', 'Руководство', 'Management'),
    position: loc('Boʻlim boshligʻi', 'Начальник департамента', 'Head of Department'),
    full_name: 'Maxmudjanov Sarvar Ulugʻbekovich',
    photo_url: 'https://static.tuit.uz/uploads/1/8Ag66Rm6YP3BKPxOn4MgBlD8EbyVMYCI.png',
    phone: '(+998 71) 238-64-55',
    email: 's.makhmudjanov@gmail.com',
    sort_order: 10,
  },
]

export const activityAreas = [
  {
    id: 'area-contests',
    slug: 'project-contests',
    icon: 'file-text',
    title: loc('Ilmiy va startap loyihalar tanlovi', 'Конкурсы научных и стартап-проектов', 'Research and startup project contests'),
    description: loc(
      'Innovatsion rivojlanish agentligi va vazirliklar tanlovlariga ilmiy hamda startap loyihalarni taqdim etish boʻyicha tashkiliy ishlar: professor-oʻqituvchilarni xabardor qilish va tashabbuskor loyihalarni tanlash.',
      'Организационная работа по представлению научных и стартап-проектов на конкурсы Агентства инновационного развития и министерств: информирование преподавателей и отбор инициативных проектов.',
      'Organizational work for submitting research and startup projects to contests of the Agency for Innovative Development and ministries, including informing faculty and selecting initiative-based projects.',
    ),
  },
  {
    id: 'area-admin',
    slug: 'project-administration',
    icon: 'briefcase',
    title: loc('Loyihalarni yuritish', 'Сопровождение проектов', 'Project administration'),
    description: loc(
      'Davlat dasturlari loyihalari uchun tashkiliy hujjatlar, smetalar, mablagʻlarning toʻgʻri taqsimlanishi va hisobotlar monitoringi.',
      'Организационные документы, сметы, контроль правильного распределения средств и мониторинг отчётов по проектам государственных программ.',
      'Organizational documents, budgets, oversight of fund allocation, and report monitoring for projects under state programs.',
    ),
  },
  {
    id: 'area-youth',
    slug: 'youth-innovation',
    icon: 'rocket',
    title: loc('Yoshlar startap va innovatsiyalari', 'Молодёжные стартапы и инновации', 'Youth startups and innovation'),
    description: loc(
      'Iqtidorli yoshlar oʻrtasida startap va innovatsion loyihalar tanlovini tashkil etish, talabalarning kichik innovatsion loyihalari uchun qulay sharoit yaratish.',
      'Организация конкурсов стартапов и инновационных проектов среди талантливой молодёжи и создание условий для малых инновационных проектов студентов.',
      'Organizing startup and innovation contests for talented young people and creating conditions for students’ small innovation projects.',
    ),
  },
  {
    id: 'area-commercialization',
    slug: 'commercialization',
    icon: 'handshake',
    title: loc('Tijoratlashtirish', 'Коммерциализация', 'Commercialization'),
    description: loc(
      'Universitetning ilmiy ishlari va tadqiqot natijalarini tijoratlashtirish. Tijoratlashtiriladigan loyihalar haqida maʼlumot science.tuit.uz saytida.',
      'Коммерциализация научных работ и результатов исследований университета. Сведения о коммерциализируемых проектах размещены на science.tuit.uz.',
      'Commercialization of university research and results. Information on projects available for commercialization is published at science.tuit.uz.',
    ),
  },
  {
    id: 'area-conferences',
    slug: 'conferences',
    icon: 'calendar',
    title: loc('Ilmiy-amaliy anjumanlar', 'Научно-практические конференции', 'Scientific-practical conferences'),
    description: loc(
      'Respublika miqyosida oʻtkaziladigan ilmiy-amaliy anjumanlarni tashkil etish. Tadbirlar haqida batafsil maʼlumot conference.tuit.uz saytida.',
      'Организация научно-практических конференций республиканского уровня. Подробности о мероприятиях — на conference.tuit.uz.',
      'Organizing national scientific-practical conferences. Event details are published at conference.tuit.uz.',
    ),
  },
]

export const services = [
  {
    id: 'service-contests',
    slug: 'contest-support',
    icon: 'file-text',
    title: loc('Tanlovlarga loyiha taqdim etish', 'Подача проектов на конкурсы', 'Contest project submission'),
    description: loc(
      'Davlat ilmiy-texnika dasturlari va vazirlik buyurtmalari boʻyicha tanlovlarga ilmiy va startap loyihalarni tayyorlashda tashkiliy yordam.',
      'Организационная помощь в подготовке научных и стартап-проектов к конкурсам государственных научно-технических программ и заказам министерств.',
      'Organizational help preparing research and startup projects for state science and technology contests and ministry calls.',
    ),
  },
  {
    id: 'service-docs',
    slug: 'project-documents',
    icon: 'briefcase',
    title: loc('Loyiha hujjatlari va hisobotlar', 'Документы и отчёты проектов', 'Project documents and reports'),
    description: loc(
      'Safar, vaqtinchalik ijodiy guruhlar, smeta, mablagʻlar taqsimoti va loyiha hisobotlari boʻyicha hujjatlarni rasmiylashtirish.',
      'Оформление документов по командировкам, временным творческим коллективам, сметам, распределению средств и отчётам проектов.',
      'Preparing documents for travel, temporary creative teams, budgets, fund allocation, and project reports.',
    ),
  },
  {
    id: 'service-patent',
    slug: 'patent-support',
    icon: 'shield-check',
    title: loc('Patent olish', 'Получение патента', 'Patent support'),
    description: loc(
      'Universitet olimlari, tadqiqotchilari va talabalari yaratgan ixtiro yoki foydali modelga patent olish imkoniyati.',
      'Возможность получить патент на изобретение или полезную модель, созданные учёными, исследователями и студентами университета.',
      'Support for obtaining a patent on an invention or utility model created by university researchers, scientists, and students.',
    ),
  },
  {
    id: 'service-incubation',
    slug: 'incubation-access',
    icon: 'rocket',
    title: loc('Inkubatsiya markazi', 'Инкубационный центр', 'Incubation center'),
    description: loc(
      'TUIT Incubation Center talabalar uchun 7/24 rejimida ochiq va startap loyihalarni amalga oshirishga yordam beradi.',
      'TUIT Incubation Center открыт для студентов в режиме 7/24 и помогает реализовывать стартап-проекты.',
      'TUIT Incubation Center is open to students 24/7 and helps them carry out startup projects.',
    ),
  },
  {
    id: 'service-rating',
    slug: 'research-monitoring',
    icon: 'graduation-cap',
    title: loc('Ilmiy faoliyat monitoringi', 'Мониторинг научной деятельности', 'Research activity monitoring'),
    description: loc(
      'Professor-oʻqituvchilarning ilmiy faoliyat natijalari 1030-son qaror ijrosi doirasida monitoring qilinadi. Batafsil: e-rating.tuit.uz.',
      'Результаты научной деятельности преподавателей мониторятся во исполнение постановления № 1030. Подробнее: e-rating.tuit.uz.',
      'Faculty research results are monitored under Resolution No. 1030. Details: e-rating.tuit.uz.',
    ),
  },
]

export const officialStats = {
  startups: '42',
  itProjects: '27',
  investments: '25.3 mlrd',
  students: '3',
}

const textOf = (value) => (typeof value === 'string' ? value : value?.uz ?? '')

export const isLegacyDepartmentInfo = (row) => {
  const name = textOf(row?.name)
  const leaders = Array.isArray(row?.leadership) ? row.leadership : []
  return name.includes('ilmiy-pedagogik kadrlar')
    || name.includes('Research, Innovation and Academic Staff')
    || name.includes('подготовки научно-педагогических')
    || leaders.some((leader) => String(leader?.full_name ?? '').includes('Abdullayev Rustam'))
}

export const isLegacyStaff = (rows) =>
  (rows ?? []).some((row) => ['Abdullayev Rustam Karimovich', 'Yusupova Gulnora Baxtiyorovna', 'Qodirov Akmal Sherzodovich'].includes(row?.full_name))

export const isLegacyAreas = (rows) =>
  (rows ?? []).some((row) => row?.slug === 'academic-staff' || row?.slug === 'research-coordination')

export const isLegacyServices = (rows) =>
  (rows ?? []).some((row) => row?.slug === 'lab-access' || row?.slug === 'journal-publishing')

export const isLegacyStats = (stats) => {
  if (!stats || typeof stats !== 'object') return true
  const values = [stats.startups, stats.itProjects, stats.investments, stats.students].map((value) => String(value ?? ''))
  return values.includes('8+') || values.includes('150+') || values.some((value) => value.includes('2.5M')) || values.includes('45+')
}

export const cloneOfficialDepartment = () => JSON.parse(JSON.stringify({
  departmentInfo,
  staff,
  activityAreas,
  services,
  stats: officialStats,
}))
