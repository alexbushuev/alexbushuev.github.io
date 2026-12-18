// Texts for both languages. The page ships with Russian; English is swapped in by setLang().
const translations = {
  "ru": {
    "meta.title": "Александр Бушуев — продуктовый аналитик",
    "meta.desc": "Продуктовый аналитик: финтех и e-commerce. SQL, Python, Power BI, DataLens.",
    "brand.name": "Александр Бушуев",
    "hero.lead": "Продуктовый аналитик. Считаю, окупается ли продукт, и показываю, где он теряет клиентов.",
    "hero.text": "Пять лет в аналитике финтеха и e-commerce: сначала Lamoda, теперь Точка, где веду аналитику платного сервиса «Бюджеты» и «Фондов». Строю воронки и когорты, собираю пайплайны данных и отчётность на SQL, Python, Power BI и DataLens. Мои дашборды в Lamoda каждый день открывали 2 000+ сотрудников, а отчёт Defect Rate помог вдвое снизить долю дефектных заказов — это около 100 млн ₽ чистой прибыли в месяц.",
    "hero.status": "Ищу работу продуктовым или дата-аналитиком: удалённо, в любом часовом поясе, или с переездом. Сейчас живу в Далате, Вьетнам.",
    "hero.cvProduct": "Резюме продуктового аналитика",
    "hero.cvData": "Резюме дата-аналитика",
    "contact.telegram": "Telegram",
    "contact.email": "Почта",
    "contact.phone": "Телефон",
    "sec.exp": "Опыт работы",
    "sec.skills": "Навыки",
    "sec.edu": "Образование",
    "sec.courses": "Курсы",
    "sec.lang": "Языки",
    "sec.contacts": "Контакты",
    "date.now": "сейчас",
    "job0.org": "Точка",
    "job0.note": "Финтех: онлайн-банк и 60+ сервисов для бизнеса, 700 000+ клиентов",
    "job0.r1.title": "Продуктовый аналитик, команда монетизации",
    "job0.r1.b1": "Построил сквозную воронку конверсии «Бюджетов» с когортной разбивкой (Oracle SQL, Power BI). Воронкой пользуются продуктовая команда, маркетинг и клиентские исследователи.",
    "job0.r1.b2": "Вместе с командой сформулировал и собрал метрику активации клиентов «Бюджетов»: она показывает, начал ли клиент после подключения реально пользоваться сервисом.",
    "job0.r1.b3": "Перенёс историю логов сайта из ClickHouse в Oracle на Python и написал процедуру, которая каждый день обновляет витрину для аналитики «Бюджетов» из данных Oracle.",
    "job0.r1.b4": "Посчитал юнит-экономику и окупаемость связки «карта + фонд» на одного клиента — для тех, у кого нет ни карты, ни фонда: когорты и средневзвешенные остатки по фондам. Экономика оказалась слабой; команда проверила гипотезу голосовым исследованием, и низкий отклик подтвердился.",
    "job1.org": "Lamoda",
    "job1.note": "Fashion e-commerce, топ-5 онлайн-ретейлеров СНГ, около 30 млн пользователей",
    "job1.r2.title": "Senior Data Analyst",
    "job1.r2.b1": "Заметил системный рост доли дефектных заказов и с нуля сделал отчёт Defect Rate (SQL, Power BI). Доля брака снизилась на 50%, экономия — около 100 млн ₽ чистой прибыли в месяц.",
    "job1.r2.b2": "Вывел в production 30+ регулярных дашбордов (Power BI, DataLens) для кросс-функциональных команд, ежедневная аудитория — 2 000+ сотрудников. Защищал перед C-level аналитику по KPI склада, логистики и качества заказов.",
    "job1.r2.b3": "Инициировал и провёл переход отчётности на DataLens: унифицировал слои трансформации данных, и новые дашборды стали делаться быстрее.",
    "job1.r2.b4": "Автоматизировал отчётность по KPI логистики на Python и SQL и убрал около 15 часов ручной работы в неделю.",
    "job1.r2.b5": "Руководил командой из 2–3 аналитиков (стандарты data modeling, code review, бэклог) и был ментором 5 аналитиков: трое за два года выросли до Senior.",
    "job1.r3.title": "Middle Data Analyst",
    "job1.r3.b1": "Писал SQL для операционной отчётности: витрины на 100+ млн строк, оконные функции, CTE.",
    "job1.r3.b2": "Сделал первые шаблоны отчётов Power BI по качеству заказов, на них потом масштабировали аналитику на весь операционный блок.",
    "job2.note": "Екатеринбург",
    "job2.r1.title": "Инженер-конструктор",
    "job2.r1.b1": "Анализировал данные испытаний и автоматизировал их обработку в Excel и Python.",
    "sk.product.k": "Продуктовая аналитика",
    "sk.product.v": "Воронки, когортный анализ, окупаемость, сегментация клиентов, A/B-тесты, проверка гипотез",
    "sk.sql.k": "SQL",
    "sk.sql.v": "Oracle (процедуры), ClickHouse, Greenplum; оконные функции, CTE, оптимизация запросов",
    "sk.py.k": "Python",
    "sk.py.v": "Pandas, NumPy, Matplotlib, Seaborn; анализ данных, автоматизация, загрузка данных между базами",
    "sk.bi.k": "BI",
    "sk.bi.v": "Power BI (DAX, Power Query, модели данных), DataLens, Excel",
    "sk.team.k": "Работа с командой",
    "sk.team.v": "Stakeholder management, менторство, code review",
    "sec.projects": "Проекты по A/B-тестам",
    "proj.note": "Учебные проекты на открытых данных, не рабочий опыт. Выводы и код в ноутбуках на GitHub.",
    "proj.link": "Ноутбук на GitHub",
    "p1.t": "Email-рассылка: тест из трёх групп",
    "p1.m": "Открытые данные, 64 тыс. клиентов",
    "p1.b": "Письмо для мужчин, для женщин и без письма. Проверил SRM и баланс групп, учёл множественные сравнения, выручку считал через bootstrap. Письмо для мужчин подняло конверсию с 0,57% до 1,25%.",
    "p2.t": "Тест ворот в мобильной игре",
    "p2.m": "Открытые данные, 90 тыс. игроков",
    "p2.b": "Нашёл SRM в группах. Ретеншен 7-го дня при переносе ворот на 40-й уровень упал на 0,8 п.п. (19,0% → 18,2%). Рекомендация: оставить ворота на 30-м уровне.",
    "p3.t": "Реклама против заглушки (PSA)",
    "p3.m": "Открытые данные, 588 тыс. пользователей",
    "p3.b": "Реклама дала +0,77 п.п. конверсии (+43%). Показал, чего стоит сплит 96/4 для мощности, перекос групп по дням недели и ловушку «больше показов — больше покупок».",
    "p4.t": "99 реальных экспериментов ASOS",
    "p4.m": "Открытые данные ASOS",
    "p4.b": "27,6% результатов значимы, после поправки на FDR остаётся 68 из 105. Половина «побед по ходу теста» в конце теста уже не значима: так выглядит подглядывание.",
    "p5.t": "Какие заголовки повышают клики",
    "p5.m": "Открытые данные Upworthy, 27 тыс. тестов",
    "p5.b": "Признаки искал на одной выборке и проверил на другой: подтвердились 10 из 10, часть эффектов уменьшилась на 30–40%. Лучший вариант в тесте выигрывает меньше, чем кажется.",
    "p6.t": "Дизайн теста paywall для подписки",
    "p6.m": "Симуляция, данные синтетические",
    "p6.b": "Размер выборки и длительность, A/A-тест, CUPED (дисперсия ниже на 35%). Ежедневное подглядывание даёт 25% ложных побед вместо 5%.",
    "edu.name": "Уральский федеральный университет, Институт математики и компьютерных наук",
    "edu.degree": "Бакалавриат и магистратура, математическое моделирование",
    "c1": "Аналитика данных, Яндекс Практикум",
    "c2": "Симулятор аналитика, Karpov.Courses",
    "c3": "Power BI Data Analyst (подготовка к PL-300), Microsoft Learn",
    "c4": "DataLens: обучение и практика, Yandex Cloud",
    "c5": "Python для анализа данных, Stepik",
    "c6": "Практика SQL-запросов, SQL-EX.RU",
    "c7": "Дизайн отчётов в Power BI, Power BI Design",
    "lang.ru.k": "Русский",
    "lang.ru.v": "родной",
    "lang.en.k": "Английский",
    "lang.en.v": "B2 (Upper-Intermediate): читаю техническую документацию, веду деловую переписку",
    "footer": "© 2026 Александр Бушуев",
    "job0.r1.b5": "Написал скрипт сегментации клиентов и настроил на нём триггерные пуши и другие автоматические коммуникации.",
    "job0.r1.note": "Кросс-функциональная команда монетизации (PM, разработка, дизайн, QA, аналитика, исследования) ведёт пять продуктов. Моя зона — «Бюджеты», новый платный сервис по подписке для планирования доходов и расходов по статьям с лимитами, и «Фонды», бесплатный сервис автопополняемых счетов с аудиторией 100 000+.",
    "job1.r2.note": "Команда операционной эффективности доставки, затем команда качества сервиса. Заказчики — менеджеры доставки, от управляющих ПВЗ до директора по операциям, и менеджеры качества сервиса.",
    "job1.r3.note": "Команда операционной эффективности доставки."
  },
  "en": {
    "meta.title": "Aleksandr Bushuev — Product Analyst",
    "meta.desc": "Product analyst in fintech and e-commerce. SQL, Python, Power BI, DataLens.",
    "brand.name": "Aleksandr Bushuev",
    "hero.lead": "Product analyst. I work out whether a product pays off and show where it loses customers.",
    "hero.text": "Five years of analytics in fintech and e-commerce: first Lamoda, now Tochka Bank, where I run analytics for Budgets, a paid service, and Funds. I build funnels and cohorts and set up data pipelines and reporting with SQL, Python, Power BI and DataLens. At Lamoda, my dashboards were opened by 2,000+ employees every day, and my Defect Rate report helped cut the share of defective orders in half — about 100M RUB (~$1M+) in net profit per month.",
    "hero.status": "Looking for a product or data analyst role: remote in any time zone, or with relocation. Currently based in Dalat, Vietnam.",
    "hero.cvProduct": "Product Analyst CV",
    "hero.cvData": "Data Analyst CV",
    "contact.telegram": "Telegram",
    "contact.email": "Email",
    "contact.phone": "Phone",
    "sec.exp": "Experience",
    "sec.skills": "Skills",
    "sec.edu": "Education",
    "sec.courses": "Courses",
    "sec.lang": "Languages",
    "sec.contacts": "Contacts",
    "date.now": "present",
    "job0.org": "Tochka Bank",
    "job0.note": "Fintech: online bank and 60+ services for businesses, 700,000+ clients",
    "job0.r1.title": "Product Analyst, Monetization team",
    "job0.r1.b1": "Built an end-to-end conversion funnel for Budgets with cohort breakdown (Oracle SQL, Power BI). The funnel is used by the product team, marketing and customer researchers.",
    "job0.r1.b2": "Together with the team, defined and built the client activation metric for Budgets, showing whether a new subscriber actually starts using the service.",
    "job0.r1.b3": "Moved the history of website logs from ClickHouse (columnar DB) to Oracle with Python and wrote a stored procedure that refreshes the Budgets analytics table from Oracle data every day.",
    "job0.r1.b4": "Calculated per-client unit economics and payback for a card + fund bundle aimed at clients with neither product, using cohorts and time-weighted average fund balances. The economics turned out weak; the team tested the hypothesis with customer phone interviews, which confirmed low demand.",
    "job1.org": "Lamoda",
    "job1.note": "Fashion e-commerce, top-5 online retailer in the CIS (comparable to ASOS or Zalando), about 30M users",
    "job1.r2.title": "Senior Data Analyst",
    "job1.r2.b1": "Spotted a systemic rise in defective orders and built the Defect Rate report from scratch (SQL, Power BI). The defect share dropped by 50%, saving about 100M RUB (~$1M+) in net profit per month.",
    "job1.r2.b2": "Shipped 30+ production dashboards in Power BI and DataLens (BI tool, similar to Looker Studio) for cross-functional teams, used daily by 2,000+ employees. Presented analytics on warehouse, logistics and order quality KPIs to C-level.",
    "job1.r2.b3": "Initiated and delivered the move of core reporting to DataLens: unified the data transformation layers, so new dashboards got built faster.",
    "job1.r2.b4": "Automated logistics KPI reporting with Python and SQL, removing about 15 hours of manual work per week.",
    "job1.r2.b5": "Led a team of 2–3 analysts (data modeling standards, code review, backlog) and mentored 5 analysts, three of whom were promoted to Senior within two years.",
    "job1.r3.title": "Middle Data Analyst",
    "job1.r3.b1": "Wrote SQL for operational reporting: data marts with 100M+ rows, window functions, CTEs.",
    "job1.r3.b2": "Built the first Power BI templates for order quality, which later became the base for analytics across the whole operations division.",
    "job2.note": "Yekaterinburg",
    "job2.r1.title": "Design Engineer",
    "job2.r1.b1": "Analyzed test data and automated its processing in Excel and Python.",
    "sk.product.k": "Product analytics",
    "sk.product.v": "Funnels, cohort analysis, payback, customer segmentation, A/B tests, hypothesis testing",
    "sk.sql.k": "SQL",
    "sk.sql.v": "relational and columnar / MPP data warehouses (Oracle, ClickHouse, Greenplum); stored procedures, window functions, CTEs, query optimization",
    "sk.py.k": "Python",
    "sk.py.v": "Pandas, NumPy, Matplotlib, Seaborn; data analysis, automation, moving data between databases",
    "sk.bi.k": "BI",
    "sk.bi.v": "Power BI (DAX, Power Query, data modeling), DataLens, Excel",
    "sk.team.k": "Teamwork",
    "sk.team.v": "Stakeholder management, mentoring, code review",
    "sec.projects": "A/B testing projects",
    "proj.note": "Educational projects on public data, not work experience. Conclusions and code are in the notebooks on GitHub.",
    "proj.link": "Notebook on GitHub",
    "p1.t": "Email campaign: a three-arm test",
    "p1.m": "Public data, 64k customers",
    "p1.b": "Men's email, women's email, no email. I checked SRM and group balance, corrected for multiple comparisons and used bootstrap for revenue. The men's email lifted conversion from 0.57% to 1.25%.",
    "p2.t": "Mobile game gate test",
    "p2.m": "Public data, 90k players",
    "p2.b": "Found a sample ratio mismatch. Moving the gate to level 40 cut 7-day retention by 0.8 pp (19.0% to 18.2%). Recommendation: keep the gate at level 30.",
    "p3.t": "Ad vs PSA control",
    "p3.m": "Public data, 588k users",
    "p3.b": "The ad added 0.77 pp of conversion (+43%). I showed what a 96/4 split costs in power, the group imbalance across weekdays, and the trap of reading “more ads, more purchases” as an effect.",
    "p4.t": "99 real experiments from ASOS",
    "p4.m": "Public ASOS dataset",
    "p4.b": "27.6% of results are significant, and 68 of 105 survive FDR control. Half of the “wins” seen along the way are not significant at the end: that is what peeking looks like.",
    "p5.t": "Which headlines get more clicks",
    "p5.m": "Public Upworthy data, 27k tests",
    "p5.b": "I looked for features on one sample and checked them on another: 10 of 10 replicated, and some effects shrank by 30–40%. The best variant in a test wins by less than it seems.",
    "p6.t": "Designing a subscription paywall test",
    "p6.m": "Simulation, synthetic data",
    "p6.b": "Sample size and duration, an A/A test, CUPED (35% lower variance). Daily peeking gives 25% false wins instead of 5%.",
    "edu.name": "Ural Federal University, Institute of Mathematics and Computer Science",
    "edu.degree": "Bachelor’s and Master’s degrees, Mathematical Modeling",
    "c1": "Data Analytics, Yandex Practicum",
    "c2": "Data Analyst Simulator, Karpov.Courses",
    "c3": "Power BI Data Analyst (PL-300 preparation), Microsoft Learn",
    "c4": "DataLens Training & Practice, Yandex Cloud",
    "c5": "Python for Data Analysis, Stepik",
    "c6": "SQL Practice, SQL-EX.RU",
    "c7": "Report Design in Power BI, Power BI Design",
    "lang.ru.k": "Russian",
    "lang.ru.v": "native",
    "lang.en.k": "English",
    "lang.en.v": "B2 (Upper-Intermediate): technical documentation and business correspondence",
    "footer": "© 2026 Aleksandr Bushuev",
    "job0.r1.b5": "Wrote a customer segmentation script and built trigger-based push notifications and other automated communications on top of it.",
    "job0.r1.note": "A cross-functional Monetization team (PM, engineering, design, QA, analytics, research) running five products. I cover Budgets, a new paid subscription service for planning income and expenses by category with limits, and Funds, a free service of auto-replenished accounts with 100,000+ clients.",
    "job1.r2.note": "Delivery Operational Efficiency team, then Service Quality team. Stakeholders: delivery managers, from pickup point managers to the Director of Operations, and service quality managers. Worked with Greenplum (MPP warehouse, PostgreSQL-based).",
    "job1.r3.note": "Delivery Operational Efficiency team."
  }
};

const LANGS = ['ru', 'en'];
const CHOICE_KEY = 'langChoice';   // set only when the visitor clicks RU/EN
const AUTO_KEY = 'langAuto';       // IP result, cached for the current tab session only

function storageGet(store, key) {
  try { return store.getItem(key); } catch (e) { return null; }
}
function storageSet(store, key, value) {
  try { store.setItem(key, value); } catch (e) { /* storage unavailable */ }
}

// ?lang=en or ?lang=ru in the link forces the language (not remembered).
function langFromURL() {
  try {
    const lang = new URLSearchParams(location.search).get('lang');
    return LANGS.includes(lang) ? lang : null;
  } catch (e) { return null; }
}

function setLang(lang) {
  const dict = translations[lang] || translations.ru;
  document.querySelectorAll('[data-i18n]').forEach(el => {
    const value = dict[el.dataset.i18n];
    if (value !== undefined) el.textContent = value;
  });
  document.documentElement.lang = lang;
  document.title = dict['meta.title'];
  const desc = document.querySelector('meta[name="description"]');
  if (desc) desc.setAttribute('content', dict['meta.desc']);

  document.querySelectorAll('.lang-btn').forEach(btn =>
    btn.setAttribute('aria-pressed', String(btn.dataset.lang === lang))
  );

  document.querySelectorAll('[data-cv]').forEach(a => {
    const file = `BushuevA_${a.dataset.cv}_${lang.toUpperCase()}.pdf`;
    a.href = file;
    a.setAttribute('download', file);
  });
  document.documentElement.classList.remove('i18n-wait');
}

// Country lookup services, tried in order until one answers.
const GEO_SERVICES = [
  { url: 'https://api.country.is/', read: r => r.json().then(d => d.country) },
  { url: 'https://get.geojs.io/v1/ip/country.json', read: r => r.json().then(d => d.country) },
  { url: 'https://ipapi.co/country/', read: r => r.text() },
];

async function fetchCountry(service, ms) {
  const ctrl = typeof AbortController === 'function' ? new AbortController() : null;
  const timer = setTimeout(() => ctrl && ctrl.abort(), ms);
  try {
    const res = await fetch(service.url, ctrl ? { signal: ctrl.signal } : {});
    if (!res.ok) throw new Error('HTTP ' + res.status);
    const code = String(await service.read(res)).trim().toUpperCase();
    if (!/^[A-Z]{2}$/.test(code)) throw new Error('bad answer');
    return code;
  } finally {
    clearTimeout(timer);
  }
}

// If every service is down or blocked, fall back to the browser's language.
function langFromBrowser() {
  const list = navigator.languages || [navigator.language || ''];
  return list.some(l => /^ru\b/i.test(l)) ? 'ru' : 'en';
}

// Russian for visitors with a Russian IP, English for everyone else.
async function detectLangByIP() {
  for (const service of GEO_SERVICES) {
    try {
      const country = await fetchCountry(service, 1500);
      return country === 'RU' ? 'ru' : 'en';
    } catch (e) { /* try the next service */ }
  }
  return langFromBrowser();
}

document.addEventListener('DOMContentLoaded', async () => {
  document.querySelectorAll('.lang-btn').forEach(btn =>
    btn.addEventListener('click', () => {
      storageSet(localStorage, CHOICE_KEY, btn.dataset.lang);
      setLang(btn.dataset.lang);
    })
  );
  // The old version saved the auto-detected language for good; drop it.
  try { localStorage.removeItem('lang'); } catch (e) { /* storage unavailable */ }

  const forced = langFromURL() || storageGet(localStorage, CHOICE_KEY)
    || storageGet(sessionStorage, AUTO_KEY);
  if (LANGS.includes(forced)) {
    setLang(forced);
    return;
  }
  const lang = await detectLangByIP();
  storageSet(sessionStorage, AUTO_KEY, lang);
  setLang(lang);
});
