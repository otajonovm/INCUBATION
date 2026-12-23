// Local fallback used when Supabase tables are missing or empty.
// Shapes mirror supabase/migrations/001_department_schema.sql.

export const departmentInfo = {
  name: {
    uz: 'Ilmiy-tadqiqotlar, innovatsiyalar va ilmiy-pedagogik kadrlar tayyorlash boʻlimi',
    ru: 'Отдел научных исследований, инноваций и подготовки научно-педагогических кадров',
    en: 'Department of Research, Innovation and Academic Staff Training',
  },
  about: {
    uz: 'Boʻlim Muhammad al-Xorazmiy nomidagi Toshkent axborot texnologiyalari universitetida ilmiy-tadqiqot ishlarini muvofiqlashtiradi, laboratoriyalar va startaplarni qoʻllab-quvvatlaydi hamda ilmiy ishlanmalarni tijoratlashtirishga koʻmaklashadi.',
    ru: 'Отдел координирует научно-исследовательскую работу в Ташкентском университете информационных технологий имени Мухаммада аль-Хорезми, поддерживает лаборатории и стартапы и содействует коммерциализации научных разработок.',
    en: 'The department coordinates research at Tashkent University of Information Technologies named after Muhammad al-Khwarizmi, supports laboratories and startups, and helps commercialize scientific results.',
  },
  mission: {
    uz: 'Axborot-kommunikatsiya texnologiyalari sohasidagi ilmiy natijalarni iqtisodiyot va jamiyat uchun amaliy yechimlarga aylantirish.',
    ru: 'Превращать научные результаты в сфере ИКТ в практические решения для экономики и общества.',
    en: 'Turn ICT research results into practical solutions for the economy and society.',
  },
  vision: {
    uz: 'Markaziy Osiyodagi yetakchi universitet innovatsiya ekotizimiga aylanish.',
    ru: 'Стать ведущей университетской инновационной экосистемой в Центральной Азии.',
    en: 'Become the leading university innovation ecosystem in Central Asia.',
  },
  leadership: [
    {
      full_name: 'Abdullayev Rustam Karimovich',
      position: { uz: 'Boʻlim boshligʻi', ru: 'Начальник отдела', en: 'Head of Department' },
      photo_url: null,
      phone: '+998 71 238 65 15',
      email: 'research@tuit.uz',
      reception_hours: { uz: 'Seshanba, payshanba 14:00–16:00', ru: 'Вторник, четверг 14:00–16:00', en: 'Tue, Thu 14:00–16:00' },
    },
    {
      full_name: 'Yusupova Gulnora Baxtiyorovna',
      position: { uz: 'Boʻlim boshligʻi oʻrinbosari', ru: 'Заместитель начальника отдела', en: 'Deputy Head of Department' },
      photo_url: null,
      phone: '+998 71 238 65 16',
      email: 'innovation@tuit.uz',
      reception_hours: { uz: 'Dushanba, chorshanba 10:00–12:00', ru: 'Понедельник, среда 10:00–12:00', en: 'Mon, Wed 10:00–12:00' },
    },
  ],
  contacts: {
    phone: '+998 71 238 65 15',
    email: 'info@tuit.uz',
    address: {
      uz: 'Toshkent 100084, Amir Temur shoh koʻchasi, 108-uy',
      ru: 'Ташкент 100084, проспект Амира Темура, 108',
      en: '108 Amir Temur Avenue, Tashkent 100084',
    },
    working_hours: {
      uz: 'Dushanba–Juma, 9:00–18:00',
      ru: 'Понедельник–пятница, 9:00–18:00',
      en: 'Monday–Friday, 9:00–18:00',
    },
    map_url: 'https://maps.google.com/?q=TUIT+Tashkent',
    socials: { website: 'https://tuit.uz' },
  },
}

export const staff = [
  {
    id: 'staff-1',
    unit: { uz: 'Rahbariyat', ru: 'Руководство', en: 'Management' },
    position: { uz: 'Boʻlim boshligʻi', ru: 'Начальник отдела', en: 'Head of Department' },
    full_name: 'Abdullayev Rustam Karimovich',
    email: 'research@tuit.uz',
  },
  {
    id: 'staff-2',
    unit: { uz: 'Rahbariyat', ru: 'Руководство', en: 'Management' },
    position: { uz: 'Boʻlim boshligʻi oʻrinbosari', ru: 'Заместитель начальника отдела', en: 'Deputy Head' },
    full_name: 'Yusupova Gulnora Baxtiyorovna',
    email: 'innovation@tuit.uz',
  },
  {
    id: 'staff-3',
    unit: { uz: 'Inkubatsiya markazi', ru: 'Инкубационный центр', en: 'Incubation Center' },
    position: { uz: 'Markaz rahbari', ru: 'Руководитель центра', en: 'Center Manager' },
    full_name: 'Qodirov Akmal Sherzodovich',
    email: 'incubator@tuit.uz',
  },
  {
    id: 'staff-4',
    unit: { uz: 'Inkubatsiya markazi', ru: 'Инкубационный центр', en: 'Incubation Center' },
    position: { uz: 'Loyihalar menejeri', ru: 'Менеджер проектов', en: 'Project Manager' },
    full_name: 'Eshonkulova F.M.',
  },
  {
    id: 'staff-5',
    unit: { uz: 'Intellektual mulk sektori', ru: 'Сектор интеллектуальной собственности', en: 'Intellectual Property Unit' },
    position: { uz: 'Yetakchi mutaxassis', ru: 'Ведущий специалист', en: 'Lead Specialist' },
    full_name: 'Allanyazov R.B.',
  },
  {
    id: 'staff-6',
    unit: { uz: 'Hujjatlar aylanishi sektori', ru: 'Сектор документооборота', en: 'Document Management Unit' },
    position: { uz: 'Yetakchi mutaxassis', ru: 'Ведущий специалист', en: 'Lead Specialist' },
    full_name: 'Xayrullayev A.F.',
  },
]

export const activityAreas = [
  {
    id: 'area-1',
    slug: 'research-coordination',
    icon: 'flask',
    title: { uz: 'Ilmiy-tadqiqotlarni muvofiqlashtirish', ru: 'Координация научных исследований', en: 'Research coordination' },
    description: {
      uz: 'Fundamental, amaliy va innovatsion loyihalarni rejalashtirish, monitoring qilish va hisobotlarini tayyorlash.',
      ru: 'Планирование, мониторинг и отчётность по фундаментальным, прикладным и инновационным проектам.',
      en: 'Planning, monitoring and reporting of fundamental, applied and innovation projects.',
    },
  },
  {
    id: 'area-2',
    slug: 'startup-incubation',
    icon: 'rocket',
    title: { uz: 'Startaplarni inkubatsiya qilish', ru: 'Инкубация стартапов', en: 'Startup incubation' },
    description: {
      uz: 'Talaba va yosh olimlarning gʻoyalarini mentorlik, ish joyi va investorlar bilan uchrashuvlar orqali qoʻllab-quvvatlash.',
      ru: 'Поддержка идей студентов и молодых учёных через менторство, рабочие места и встречи с инвесторами.',
      en: 'Supporting student and young researcher ideas with mentoring, workspace and investor meetings.',
    },
  },
  {
    id: 'area-3',
    slug: 'commercialization',
    icon: 'briefcase',
    title: { uz: 'Ishlanmalarni tijoratlashtirish', ru: 'Коммерциализация разработок', en: 'Technology commercialization' },
    description: {
      uz: 'Ilmiy natijalarni sanoat hamkorlari bilan joriy etish va litsenziyalash.',
      ru: 'Внедрение и лицензирование научных результатов совместно с индустриальными партнёрами.',
      en: 'Deploying and licensing research results together with industry partners.',
    },
  },
  {
    id: 'area-4',
    slug: 'academic-staff',
    icon: 'graduation-cap',
    title: { uz: 'Ilmiy-pedagogik kadrlar tayyorlash', ru: 'Подготовка научно-педагогических кадров', en: 'Academic staff training' },
    description: {
      uz: 'Tayanch doktorantura (PhD) va doktorantura (DSc) jarayonlarini tashkil etish.',
      ru: 'Организация базовой докторантуры (PhD) и докторантуры (DSc).',
      en: 'Organizing PhD and DSc doctoral programs.',
    },
  },
]

export const services = [
  {
    id: 'service-1',
    slug: 'ip-protection',
    icon: 'shield-check',
    title: { uz: 'Intellektual mulkni himoya qilish', ru: 'Защита интеллектуальной собственности', en: 'Intellectual property protection' },
    description: {
      uz: 'Patent, dasturiy taʼminot va maʼlumotlar bazalari uchun guvohnomalar olishda texnik yordam.',
      ru: 'Помощь в получении патентов и свидетельств на программы и базы данных.',
      en: 'Help obtaining patents and software or database registration certificates.',
    },
  },
  {
    id: 'service-2',
    slug: 'grant-support',
    icon: 'file-text',
    title: { uz: 'Grant arizalarini tayyorlash', ru: 'Подготовка грантовых заявок', en: 'Grant application support' },
    description: {
      uz: 'Davlat va xalqaro grant dasturlari uchun hujjatlarni tayyorlash boʻyicha maslahat.',
      ru: 'Консультации по подготовке документов для государственных и международных грантов.',
      en: 'Advice on preparing documents for national and international grant programs.',
    },
  },
  {
    id: 'service-3',
    slug: 'lab-access',
    icon: 'cpu',
    title: { uz: 'Laboratoriya jihozlaridan foydalanish', ru: 'Доступ к лабораторному оборудованию', en: 'Laboratory equipment access' },
    description: {
      uz: 'Hamkor tashkilotlar uchun GPU-serverlar, IoT stendlari va tarmoq poligonidan foydalanish.',
      ru: 'Доступ партнёров к GPU-серверам, IoT-стендам и сетевому полигону.',
      en: 'Partner access to GPU servers, IoT test benches and the network range.',
    },
  },
  {
    id: 'service-4',
    slug: 'industry-contracts',
    icon: 'handshake',
    title: { uz: 'Buyurtma asosidagi tadqiqotlar', ru: 'Заказные исследования', en: 'Contract research' },
    description: {
      uz: 'Korxonalar buyurtmasi asosida tadqiqot, ekspertiza va prototip ishlab chiqish.',
      ru: 'Исследования, экспертиза и прототипирование по заказу предприятий.',
      en: 'Research, expert review and prototyping commissioned by companies.',
    },
  },
  {
    id: 'service-5',
    slug: 'journal-publishing',
    icon: 'book-open',
    title: { uz: 'Ilmiy jurnallarda nashr', ru: 'Публикация в научных журналах', en: 'Journal publishing' },
    description: {
      uz: 'Universitet ilmiy jurnallariga maqolalarni qabul qilish va taqrizdan oʻtkazish.',
      ru: 'Приём и рецензирование статей в научных журналах университета.',
      en: 'Accepting and peer-reviewing articles for the university journals.',
    },
  },
]
