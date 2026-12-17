// Texts for both languages. The page ships with Russian; English is swapped in by setLang().
const translations = {
  "ru": {
    "meta.title": "Александр Бушуев — продуктовый аналитик",
    "meta.desc": "Продуктовый аналитик: финтех и e-commerce. SQL, Python, Power BI, DataLens.",
    "brand.name": "Александр Бушуев",
    "hero.lead": "Продуктовый аналитик. Считаю, окупается ли продукт, и показываю, где он теряет клиентов.",
    "hero.text": "Пять лет в аналитике финтеха и e-commerce: сначала Lamoda, теперь Точка, где веду аналитику платного сервиса «Бюджеты» и «Фондов». Строю воронки и когорты, собираю пайплайны данных и отчётность на SQL, Python, Power BI и DataLens. Мои дашборды в Lamoda каждый день открывали 2 000+ сотрудников, а отчёт Defect Rate помог вдвое снизить долю дефектных заказов — это около 100 млн ₽ чистой прибыли в месяц.",
    "hero.status": "Ищу удалённую работу продуктовым или дата-аналитиком. Сейчас живу в Далате, Вьетнам.",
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
    "job1.r1.title": "Tech Lead, Data & Analytics",
    "job1.r1.b1": "Руководил командой из 2–3 аналитиков: стандарты data modeling, code review, бэклог и согласование приоритетов с бизнесом.",
    "job1.r1.b2": "Инициировал переход аналитической инфраструктуры на DataLens: унифицировал слои трансформации данных, и новые дашборды стали делаться быстрее.",
    "job1.r1.b3": "Готовил и защищал аналитику для C-level по KPI склада, логистики и качества заказов.",
    "job1.r2.title": "Senior Data Analyst",
    "job1.r2.b1": "Заметил системный рост доли дефектных заказов и с нуля сделал отчёт Defect Rate (SQL, Power BI). Доля брака снизилась на 50%, экономия — около 100 млн ₽ чистой прибыли в месяц.",
    "job1.r2.b2": "Вывел в production 30+ регулярных дашбордов (Power BI, DataLens) для кросс-функциональных команд, ежедневная аудитория — 2 000+ сотрудников.",
    "job1.r2.b3": "Выстроил менторство для 5 аналитиков: трое за два года выросли до Senior. Внедрил стандарты code review.",
    "job1.r2.b4": "Автоматизировал отчётность по KPI логистики на Python и SQL и убрал около 15 часов ручной работы в неделю.",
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
    "job1.r1.note": "Команда качества сервиса. Заказчики — менеджеры качества сервиса и операционный блок.",
    "job1.r2.note": "Команда операционной эффективности доставки. Заказчики — менеджеры доставки, от управляющих ПВЗ до директора по операциям.",
    "job1.r3.note": "Команда операционной эффективности доставки."
  },
  "en": {
    "meta.title": "Alexander Bushuev — Product Analyst",
    "meta.desc": "Product analyst in fintech and e-commerce. SQL, Python, Power BI, DataLens.",
    "brand.name": "Alexander Bushuev",
    "hero.lead": "Product analyst. I work out whether a product pays off and show where it loses customers.",
    "hero.text": "Five years of analytics in fintech and e-commerce: first Lamoda, now Tochka Bank, where I run analytics for Budgets, a paid service, and Funds. I build funnels and cohorts and set up data pipelines and reporting with SQL, Python, Power BI and DataLens. At Lamoda, my dashboards were opened by 2,000+ employees every day, and my Defect Rate report helped cut the share of defective orders in half — about 100M RUB (~$1M+) in net profit per month.",
    "hero.status": "Looking for a remote product or data analyst role. Currently based in Dalat, Vietnam.",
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
    "job0.r1.b3": "Moved the history of website logs from ClickHouse to Oracle with Python and wrote a stored procedure that refreshes the Budgets analytics table from Oracle data every day.",
    "job0.r1.b4": "Calculated per-client unit economics and payback for a card + fund bundle aimed at clients with neither product, using cohorts and time-weighted average fund balances. The economics turned out weak; the team tested the hypothesis with customer phone interviews, which confirmed low demand.",
    "job1.org": "Lamoda",
    "job1.note": "Fashion e-commerce, top-5 online retailer in the CIS (comparable to ASOS or Zalando), about 30M users",
    "job1.r1.title": "Tech Lead, Data & Analytics",
    "job1.r1.b1": "Led a team of 2–3 analysts: data modeling standards, code review, backlog and priority alignment with the business.",
    "job1.r1.b2": "Initiated the move of analytics infrastructure to DataLens: unified the data transformation layers, so new dashboards got built faster.",
    "job1.r1.b3": "Prepared and defended C-level analytics on warehouse, logistics and order quality KPIs.",
    "job1.r2.title": "Senior Data Analyst",
    "job1.r2.b1": "Spotted a systemic rise in defective orders and built the Defect Rate report from scratch (SQL, Power BI). The defect share dropped by 50%, saving about 100M RUB (~$1M+) in net profit per month.",
    "job1.r2.b2": "Shipped 30+ production dashboards (Power BI, DataLens) for cross-functional teams, used daily by 2,000+ employees.",
    "job1.r2.b3": "Set up mentoring for 5 analysts: three of them were promoted to Senior within two years. Introduced code review standards.",
    "job1.r2.b4": "Automated logistics KPI reporting with Python and SQL, removing about 15 hours of manual work per week.",
    "job1.r3.title": "Middle Data Analyst",
    "job1.r3.b1": "Wrote SQL for operational reporting: data marts with 100M+ rows, window functions, CTEs.",
    "job1.r3.b2": "Built the first Power BI templates for order quality, which later became the base for analytics across the whole operations division.",
    "job2.note": "Yekaterinburg",
    "job2.r1.title": "Design Engineer",
    "job2.r1.b1": "Analyzed test data and automated its processing in Excel and Python.",
    "sk.product.k": "Product analytics",
    "sk.product.v": "Funnels, cohort analysis, payback, customer segmentation, A/B tests, hypothesis testing",
    "sk.sql.k": "SQL",
    "sk.sql.v": "Oracle (stored procedures), ClickHouse, Greenplum; window functions, CTEs, query optimization",
    "sk.py.k": "Python",
    "sk.py.v": "Pandas, NumPy, Matplotlib, Seaborn; data analysis, automation, moving data between databases",
    "sk.bi.k": "BI",
    "sk.bi.v": "Power BI (DAX, Power Query, data modeling), DataLens, Excel",
    "sk.team.k": "Teamwork",
    "sk.team.v": "Stakeholder management, mentoring, code review",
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
    "footer": "© 2026 Alexander Bushuev",
    "job0.r1.b5": "Wrote a customer segmentation script and built trigger-based push notifications and other automated communications on top of it.",
    "job0.r1.note": "A cross-functional Monetization team (PM, engineering, design, QA, analytics, research) running five products. I cover Budgets, a new paid subscription service for planning income and expenses by category with limits, and Funds, a free service of auto-replenished accounts with 100,000+ clients.",
    "job1.r1.note": "Service Quality team. Stakeholders: service quality managers and operations.",
    "job1.r2.note": "Delivery Operational Efficiency team. Stakeholders: delivery managers, from pickup point managers to the Director of Operations.",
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
