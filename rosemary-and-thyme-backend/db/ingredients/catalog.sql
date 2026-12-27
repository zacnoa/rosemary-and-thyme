-- Starter names, independent of demo recipes. See README.md for sources and licensing.
INSERT INTO public.ingredients AS existing (language, name, is_seed)
SELECT DISTINCT language, public.normalize_ingredient_name(item), true
FROM (VALUES
    ('af', $names$aartappel
absint
aftreksel
albakoor
alg
appel
appelkoos
appelliefie
appelsider
aspersie
asyn
atlantiese kabeljou
atlantiese salm
baguette
bakpoeier
basiliekruid
beet
blaarslaai
bloukaas
boerkool
bokvleis
bokwiet
borrie
botter
brandewyn
brandnetel
brandrissie
brie
broccoli
bronkors
brood
broodvrug
brosbrood
brusselse spruite
cheddarkaas
chorizo
couscous
crouton
dille
dragon
druiwe
durumkoring
eier
eierpasta
emmentaler
europese baars
fenegriek
feta
framboos
fromage blanc
geelvintuna
gemmer
gewone seekat
giers
gis
goudakaas
graanmeel
grasuie
griesmeel
groen tee
grondboontjiebotter
halloumi
haselneut
hawermelk
hawermout
heuning
hoender
hummus
jalapeño
jenewerbessie
kaas
kabeljou
kakaoboon
kaki
kalamata-olyf
kalkoen
kaneel
kardamom
karringmelk
karwy
kassava
kekerertjie
kirsch
kiwivrug
klappermelk
knoffel
koejawel
koffie
koljander
komkommerkruid
komyn
konyn
koring
koringsemels
kranbessie
krap
kruisement
lamsvleis
lasagne
lavas
lemmetjie
lemoen
lietsjie
likeur
lourierblaar
maasdamkaas
malbec
margarien
marjolein
mascarpone
mayonnaise
mediterreense mossel
meel
melasse
melk
mentblare
mielie
mieliestroop
mossel
mosterd
mozzarella
muesli
naeltjie
neut
neutmuskaat
noedel
nougat
oester
okkerneut
olie
pampoen
papaja
papawersaad
paprika
parmesaan
pasifiese kabeljou
pasta
patats
pecorino
peer
pekel
penne
pensstreep-tuna
peperwortel
perdeblom
pesto
peulgewas
piesang
pietersielie
plantaardige olie
pluimvee
pomelo
portwyn
prei
provolone
pruim
pylinkvis
raap
raapsaadolie
rabarber
red leicester
reënboogforel
ricotta
rog
rooibos
rooimoeraskreef
rooiwyn
room
roomys
roosbottel
roosmaryn
roquefort
rosyntjie
rys
saad
salami
salie
salm
sampioen
sardyn
satsuma
seesout
seewier
seldery
sesam
sitroenverbena
sitrus
sjalot
sjampanje
sjerrie
sjiraz
sjokolade
skaapvleis
skelvis
slak
snybeet
sodawater
soethout
soetkersie
soetrissie
sojaboon
sojasous
sonneblom
sonneblomsaad
sous
spaghetti
spanspek
spinasie
sprot
steranys
stingelui
stokvis
stroop
suiker
suikerbeet
sultana
suurkool
suurlemoenmelisse
suurlemoenpeper
swaardvis
swart tee
swartaalbessie
tafelsout
tagliatelle
tahini
tamarinde
tamatie
tamatiesous
taro
tee
tuna
ui
vanielje
varswatervis
veldsuring
veselperske
vinkel
vis
vonkelwyn
vrug
waatlemoen
wasabi
water
waterkers
wilde knoffel
wildsvleis
wit suiker
witsous
witwyn
wonderpeper
worcestersous
wortel
wortelgroente
wyn
yerba mate
ys$names$),
    ('ar', $names$آسبك
أترجة
أخطبوط
أرز
أرز أبيض
أرز أحمر
أرز أسمر
أرز أسود
أرز الخميرة الحمراء
أرز بسمتي
أرز تايلاندي
أرز دبق
أرقطيون
أرونية
أسقلوب
أسماك المياه العذبة
أعشاب بروفانس
أفسنتين
أفوكادو
أناناس
أنشوجة
إذخر ليموني
إستاكوزا المستنقعات الحمراء
بابايا
بابريكا
بابونج
بابونج ألماني
بابونج روماني
باذنجان
بارميجيانو ريجيانو
بازلاء
باكون
بامية
باناكوتا
ببروني
بذور الخردل
بذور الشيا
بذور الكتان
بذور الكزبرة
بذور اليقطين
بذور خشخاش
بذور دوار الشمس
براعم الخيزران
براعم بقلة الماش
براندي
بربوط
برتقال
برتقال ساتسوما
برغل
برقوق
برقوق مجفف
بروكلي
بروكلي صيني
بريوش
بزر قطونة
بسكويت
بصل
بصل أبيض
بصل أحمر
بصل أخضر
بصل أصفر
بطاطا حلوة
بطاطا مهروسة
بطاطس
بطيخ أحمر
بقدونس
بقسماط
بلح البحر
بلح البحر الأزرق
بن روبوستا
بن عربي
بندق
بندورة كرزية
بوملي
بياض البيض
بيض
بيض السمان
بيض مسلوق
تابيوكا
تالياتيلي
ترمس
ترنجان مخزني
تفاح
تمر
تمر المجهول
تمر هندي
توت أزرق
توت العرعر
توت العليق الأسود
توت بري
توت بويسن
توت غوجي
توفو
تونة
تونة الزعنفة الصفراء
تونة بيضاء
تونة وثابة
تيكيلا
تين
ثلج
ثوم
ثوم الدببة
ثوم معمر
جاودار
جبن
جبن أسياجو
جبن إدام
جبن إمنتال
جبن الماعز
جبن بري
جبن بوفور
جبن جودة
جبن حليب الغنم
جبنة تشيدر
جبنة زرقاء
جبنة غورغونزولا
جذر الكرفس
جراد البحر
جرجير
جرجير الماء
جريب فروت
جزر
جزر أبيض
جمار
جمبري
جنارك
جنجل
جوافة
جوز
جوزة الطيب
حبار
حبار همبولت
حبوب الصنوبر
حلبة
حلبة زرقاء
حلتيت
حلزون
حلوم
حليب
حليب الشوفان
حليب الصويا
حليب الغنم
حليب جوز الهند
حليب حامض
حليب رائب
حليب غنم منزوع الدسم
حليب قليل الدسم
حليب ماعز
حليب مبخر
حليب منزوع الدسم
حماض
حمص
حمص بطحينة
حمضيات
حنطة
حنطة سوداء
خبز
خبز عجينة متخمرة
خبز عربي
خبز فرنسي
خرشوف
خرشوف القدس
خزامى
خس
خس البحر
خس روماني
خل
خل التفاح
خل بلسميك
خمان أسود
خميرة
خميرة البيرة
خولنجان
خيار
دبس السكر
دجاج
دجاج رومي
دخن
دراق
دراق مبلط
دقيق الأرز
دقيق الحبوب
دقيق الفول السوداني
دنيس أسود
دهن الخنزير
دهن الدجاج
دهن حيواني
دواجن
دوريان
دولسي دي ليتشه
ذرة
رافيولي
راكليتي
راوند
رشاد مزروع
رقائق الخميرة المغذية
رقائق الشوفان
رم أبيض
رمان
رنجة
رنكة أطلسية
روبيان أوروبي
روكفور
رويبوس
ريبلوتشون
ريحان
ريكوتا
زبدة
زبدة الشيا
زبدة الكاكاو
زبدة فول سوداني
زبدة مصفاة
زبيب
زبيب ذهبي
زعتر
زليقة
زنجبيل
زهر البرتقال
زيت
زيت أركان
زيت الأفوكادو
زيت الجوز
زيت الذرة
زيت الزيتون
زيت السمسم
زيت السمك
زيت القرطم
زيت النخيل
زيت النعناع
زيت بذر الكتان
زيت بذرة القطن
زيت بذور اللفت
زيت بذور اليقطين
زيت جوز الهند
زيت دوار الشمس
زيت سمسم بكر
زيت فول الصويا
زيت فول سوداني
زيت نباتي
زيت نخالة الرز
زيتون
زيتون قلماطة
ساغو
ساوركراوت
سباغيتي
سبانخ
سبيدج
سبيرولينا
سبيكولوس
سردين
سفرجل
سكر
سكر أبيض
سكر بني
سكر بودرة
سكر جوز الهند
سلامي
سلجم
سلطعون
سلطعون الصخر
سلق
سلمون
سلمون أحمر
سلمون أطلسي
سليخة
سماق
سمسم
سمك
سمك الحدوق
سمك السلمون المرقط
سمك القد
سمك القد الأطلسي
سمك الماكريل
سمك النازلي الأرجنتيني
سمك موسى
سمك مياه مالحة
سمكة السيف
سمن حيواني
سمن نباتي
سميتانة
سميد
سميد القمح الصلب
سوريمي
سيتان
سيدر
شامبانيا
شاي
شاي أحمر
شاي أخضر
شبت
شراب
شراب أغاف
شراب الذرة
شراب الليمون
شطة
شعرية
شعير
شعير منبت
شمام
شمام عسلي
شمر
شمندر أحمر
شمندر سكري
شوفان
شوكولاتة
شوكولاتة الحليب
شوكولاتة بيضاء
شوكولاتة داكنة
صابوغة أوروبية
صفار البيض
صلصة
صلصة البشاميل
صلصة البندورة
صلصة البولونيز
صلصة الخردل
صلصة الصويا
صلصة برنيز
صلصة بيستو
صلصة ورشستر
طحالب
طحين
طحين القمح
طحين حمص
طحينة
طرخون
طماطم
عجة
عجينة خبز
عدس
عرعر شائع
عرقسوس
عسل النحل
عشب بحري
عصفر
عصير الجزر
عصير العنب
عصير برتقال
عصير تفاح
عصير شمندر
عفريت البحر
عليق
عليق شجيري
عنب
عنب أحمر
عنب أخضر
عنب الثعلب
عيش الغراب
غذاء ملكات النحل
غلوتين
غوارانا
فاصوليا
فاصوليا أزوكي
فاصوليا خضراء
فاصوليا مسطحة
فاصولياء التوت البري
فاصولياء قرمزية
فاكهة
فاكهة النجمة
فانيليا
فجل
فجل حار
فراولة
فرخ أوروبي
فريكة
فطر أبيض
فطر الشانتريل
فطر المحار
فلفل أبيض
فلفل أحمر
فلفل أسود
فلفل إسباني
فلفل إفرنجي
فلفل الليمون
فلفل حار
فلفل حلو
فلفل سشوان
فلفل شيبوتلي
فلفل وردي
فليفلة
فليفلة حريفة
فندان
فول
فول الصويا
فول سوداني
فونتينا
فيتا
فيرموت
قاروس مقلم
قاروص
قراص
قرع
قرع شمعي
قرع كبير
قرع مسكي
قرفة
قرفة حقيقية
قرنفل
قشدة
قشدة طازجة
قشرة لحم الخنزير
قصب السكر
قلقاس
قمح
قمح ثنائي الحبة
قمح صلب
قمح طوراني
قمح كامل
قمح وحيد الحبة
قهوة
قهوة فورية
كابيرنت ساوفيجنون
كاتسوؤبوشي
كاجو
كاري
كاكاو
كاكي
كامامبير
كامبوكو
كانتال
كبد البط
كبلين
كتشب
كرات اللحم
كراث
كراث أندلسي
كراوية
كرز
كرز حلو
كرفس
كركديه
كركم
كركند
كركند أمريكي
كركند أوروبي
كركند شائك
كرنب
كرنب أجعد
كرنب بروكسل
كرنب سافوي
كرنب ساقي
كروتون
كريب
كريمة حامضة
كزبرة
كسافا
كستناء
كستناء الماء
كسكس
كشمش أحمر
كشمش أسود
كعك
كعكة زنجبيل
كفير
كلوريلا
كليمونتين
كمأة
كمأة بيضاء
كمثرى
كمكوات
كمون
كوارك
كوتيخا
كوسى
كومبو
كونتيه
كينوا
كيوي
لازانيا
لب البرتقال
لحم أرنب
لحم الديك الرومي
لحم الغزال
لحم الماعز
لحم حمل
لحم خيل
لحم ضأن
لفت
لنغويني
لوبياء
لوز
لوز مر
لويزة ليمونية
ليتشي
ليكير
ليمون
ليمون أخضر
ليمونسيلو
ماء
ماء الزهر
ماء الورد
ماء الينابيع
ماء جوز الهند
ماء مقطر
ماء مكربن
ماتشا
ماريبواه
ماسدام
ماسكربوني
ماش
مانجو
مايونيز
متة
مثلجات
محار
محلول ملحي
مربى عنب الثور
مرصبان
مرق
مرقاز
مريمية
مرينج
مسحوق البصل
مسحوق الخبز
مسحوق الكاري
مسحوق الكاكاو
مسكوفادو
مشمش
مصل اللبن
معجون الأنشوجة
معجون الكاكاو
معكرونة
معكرونة بالبيض
معكرونة بيني
مكسرات
مكسرات المكاديميا
ملح
ملح البحر
ملح كوشير
ملح معالج باليود
ملفوف
ملفوف صيني
منفحة
موتزاريلا
موز
مونستير
مويسلي
ميرين
ميسو
ميموليت
ناتشوز
نارجيل
نارنج
ناميكو
نبيذ
نبيذ أبيض
نبيذ أحمر
نبيذ بورت
نبيذ شيري
نبيذ فوار
نبيذ مارسالا
نبيذ وردي
نشا
نشا البطاطا
نشا الذرة
نعناع
نعناع فلفلي
نعناع مدبب
نواة مشمش
نودلز الأرز
نودلز سيلوفان
نوري
نوغة
هال
هالبينو
هامور
هريس
هريسة
هليون
هندباء أنديفية
هندباء برية
هيل أسود
وافل
واكامي
ورق غار
وسابي
يانسون
يانسون نجمي$names$),
    ('bg', $names$абсент
авокадо
авокадово масло
агне
агнешко месо
аиоли
алабаш
александрийски мускат
алое вера
амарето
американски омар
ананас
аншоа
аржентинска мерлуза
арония
артишок
асаи бери
аспержа
атлантическа сьомга
атлантическа херинга
ацерола
ацерола на прах
ашваганда
бабушка
бадем
бадемово брашно
бакла
бакпулвер
балсамов оцет
бамбукови филизи
бамя
банан
бахар
безводно масло
бейби спанак
белени домати
бели скариди
бенинкаса
бешамел
биволско мляко
билка
бира
бирена мая
бисквита
бита сметана
бобено брашно
боровинка
босилек
бофор
бразилски орехи
брашно
брашно грахам
брашно от елда
брашно от зърнени култури
брашно от картофи
брашно от киноа
брашно от ленено семе
брашно от леща
брашно от лупина
брашно от малц
брашно от маниока
брашно от нахут
брашно от пълнозърнест ориз
брашно от рожков
брашно от спелта
брашно от тапиока
брашно от твърда пшеница
брашно от щир
бренди
бри
бриош
броколи
брюкселско зеле
булгур
бульон
бурбонска ванилия
бъз
бял балсамов оцет
бял боб
бял винен оцет
бял дългозърнест ориз
бял лук
бял ориз
бял пипер
бял равнец
бял ром
бял трюфел
бял шоколад
бяла аспержа
бяла захар
бяла киноа
бяла риба
бяла ряпа
бяла тръстикова захар
бяла царевица
бяло вино
бяло грозде
бяло зеле
бяло саламурено сирене
ванилени зрънца
ванилия
ванилов сладолед
ванилова захар
варени яйца
вафлени кори
вермут
вилямова масловка
винегрет
винен оцет
вино
високоолеиново слънчогледово масло
вишна
вода
вода от рози
водорасли
вранец
върбинка
газирана вода
газирана изворна вода
галета
гаме ноар
гауда
гигантска тигрова скарида
гигантска тиква
глазура
глутен
говежда мазнина
говежди бульон
говежди език
говеждо месо
говеждо сърце
годжи
големи яйца
голяма сребърна корюшка
гопа
горбуша
горгондзола
горчив портокал
горчица
горчица по дижонски
гофрета
градински чай
грана падано
гранулирана захар
грах
грахово брашно
грахово нишесте
грейпфрут
гренаш
гренландска камбала
грис
грис от твърда пшеница
грозде
гроздова захар
грюер
гуава
гуарана
гхи
гъба
гъши дроб
дафинов лист
двузърнест лимец
девесил
дестилиран оцет
дестилирана вода
джин
джинджифил
джинджифил на прах
джоджен
дива боровинка
дива череша
диви ягоди
диня
домат
доматен пулп
доматен сок
доматен сос
доматено пюре
домати на кубчета
домашна птица
дъгова пъстърва
дългозърнест басмати ориз
дългозърнест ориз
дългопера риба тон
дюля
европейска камбала
европейска морска змиорка
европейски омар
едамер
еднозърнест лимец
екстра върджин зехтин
екструдиран ориз
елда
еленско месо
ементал
естрагон
ечемик
ечемичен малц
ечемичени люспи
ечемично брашно
желе
женско биле
животинска мазнина
жълт лук
жълта царевица
жълта чушка
жълтопера риба тон
жълтък
заек
заешко месо
заквасена сметана
захар
захар от захарна тръстика
захарен сироп
захарна тръстика
захарно цвекло
захаросани портокалови кори
звездовиден анасон
зеле
зелен грах
зелен лимон
зелен пипер
зелен фасул
зелен чай
зелена аспержа
зелена леща
зелена чушка
зелени домати
зелени и черни маслини
зелени люти чушки
зелени маслини
зеленчук
зеленчуков бульон
зехтин
зинфандел
златно ленено семе
зрънца от нар
зубан
зърнеста масловка
ивичест тунец
ивичеста зъбатка
извара
изворна вода
индийско орехче
испански кокеш
йодирана морска сол
йодирана сол
каберне совиньон
каберне фран
кайенски пипер
кайсиеви ядки
кайсия
какао
какао на прах
какао с намалено съдържание на мазнини
какаов крем
какаова маса
какаови зърна
какаово масло
калина
калмари
камамбер
каменна сол
камут
канела
канела на прах
каперси
карамбола
карамелен сироп
карамелен сос
карамелизирана захар
карамфил
кардамон
карибска лангуста
каринян
картоф
картофени люспи
картофено нишесте
картофено пюре
карфиол
касис
касия
кафе
кафе арабика
кафе без кофеин
кафе на зърна
кафе на прах
кафяв дългозърнест ориз
кафяв ориз
кафява захар
кафява тръстикова захар
кафяво ленено семе
каша
кашу
квас
кедрови ядки
кейл
кекс
керевиз
кестен
кета
кетчуп
кефир
киви
ким
кимион
киноа
киселец
кисело зеле
кисело мляко
китайски воден кестен
китайско зеле
кичуреста пънчушка
кладница
клементина
кленов сироп
козе месо
козе мляко
козе сирене
кокосов крем
кокосов орех
кокосов чипс
кокосова вода
кокосова захар
кокосова мазнина
кокосови стърготини
кокосово брашно
кокосово мляко
кокосово олио
кокоши яйца
кокошка
комте
конско месо
коняк
коприва
копър
кора от мандарина
корен целина
кореноплод
кориандър
корнишон
корнфлейкс
костур
краве масло
краве мляко
краве сирене
краставица
кресон
крокан
крутон
круша
култивирана печурка
кумкуат
куркума
кускус
къпина
къри
къри на прах
кюфте
лавандула
лазаня
лайка
ланцетовиден живовлек
левурда
лед
ленено семе
летен трюфел
лечебна поточарка
лешник
лешникова паста
лешниково олио
леща
ликьор
ликьорно вино
лимон
лимонада
лимонена трева
лимонов прах
лимонова върбинка
лимоново масло
лимончело
лингуини
личи
лук
лук на прах
лупина
лют сос
люта чушка
люти чушки
маасдам
магданоз
мадейра
майонеза
майорана
маково семе
малбек
малина
малка френска треска
малц
малцов оцет
манго
манголд
мандарина
маниока
маракуя
маргарин
марсала
маруля
марципан
маскарпоне
маслини
маслини каламата
маслини каламон
масло от дива мента
масло от ший
мате
маточина
матча
мащерка
мая
мая на прах
мед от акация
мед от мащерка
меласа
мента
мерланг
мерло
мерлуза
месен бульон
месо
месо от риба
мимолет
мирин
мисо
михалца
млечен продукт
млечен шоколад
млечна мазнина
мляко
мляко на прах
мойва
морков
морска салата
морска сол
морски вълк
морски дявол
морски мекотели
моцарела
мурведър
мускатна тиква
мускусен октопод
мътеница
мюнстер
мюсли
нар
нахут
начос
невен
нектарина
необработен зехтин
неподсладено кондензирано мляко
нерафинирана захар
нерафинирана морска сол
нерафинирана сол
нерафинирана тръстикова захар
нерафинирано сусамово масло
нигари
нилски костур
нишесте
норвежки омар
нуга
обезмаслено какао на прах
обезмаслено козе мляко
обезмаслено мляко
обезмаслено сухо мляко
обикновен морски език
обикновен октопод
обикновена манатарка
обикновена масловка
обикновена сепия
обикновена хвойна
обикновена челядинка
обикновено глухарче
облепиха
овес
овесени трици
овесени ядки
овесено брашно
овесено мляко
овче мляко
овче сирене
октопод
олио
олио за пържене
олио от гроздови семки
олио от канола
олио от ленено семе
олио от тиквени семки
омар
омлет
орех
орехи макадамия
орехово олио
ориз
ориз басмати
ориз жасмин
ориз за ризото
оризов оцет
оризов сироп
оризово брашно
оризово нишесте
охлюв
оцет
палачинка
палмова захар
палмова мазнина
палмово масло
памучно масло
панакота
папая
паприкаш
папуда
пармезан
парченца шоколад
парчета тъмен шоколад
паста
паста от грис от твърда пшеница
паста от сусам
пастьоризирано обезмаслено мляко
пастьоризирано полуобезмаслено мляко
патагонски гренадир
патешка мазнина
патешки черен дроб
патешко месо
патешко яйце
патица
патладжан
пачи крак
пащърнак
пеканови ядки
пекорино
пекорино романо
пене
пенливо вино
перлен ечемик
песто
печени бадеми
печени фъстъци
печено кафе
пикша
пилешка кожа
пилешка мазнина
пилешки бульон
пилешки гърди
пилешки черен дроб
пилешко бутче
пилешко крилце
пилешко месо
пилешко сърце
пилешко филе
пино мьоние
пино ноар
пипер
пита
платика
плод
плодов пектин
плодове на кашу
подправка
подсладено кондензирано мляко
полуобезмаслено мляко
помело
пореч
порто
портокал
портокалов пулп
портокалов сок
портокалови кори
праз
праскова
пресен лук
пресни домати
прораснал ечемик
просо
пръжки
прясна мая
прясно яйце
птича кожа
птиче месо
птичи бульон
пудра захар
пуешко месо
пуешко филе
пуйка
пулпа от лимон
пушен бекон
пушена сол
пчелен мед
пчелно млечице
пшеница
пшеничен глутен
пшеничен грис
пшеничен зародиш
пшеничен сироп
пшенична закваска
пшенични люспи
пшенични трици
пшенично брашно
пшенично малцово брашно
пшенично нишесте
пъдпъдъчи яйца
пълнозърнест ечемик
пълнозърнест пшеничен шрот
пълнозърнеста пшеница
пълнозърнеста ръж
пълнозърнесто брашно
пълнозърнесто брашно от спелта
пълнозърнесто ечемично брашно
пълнозърнесто овесено брашно
пълнозърнесто пшенично брашно
пълнозърнесто ръжено брашно
пълномаслено козе мляко
пълномаслено мляко
пълномаслено мляко на прах
пъпеш
пъстърва
пюре
пюре от кайсии
пюре от круши
пюре от лимони
пюре от манго
пюре от праскови
пюре от череши
пюре от ябълки
пюре от ягоди
равиоли
разтворимо кафе
раиран костур
райска ябълка
рак
раклет
рапично масло
рапично олио
растителен маргарин
растителна мазнина
растително масло
ревен
резене
ремулада
ренклод
репей
репичка
рехидратиран яйчен белтък
риба
риба меч
риба тон в олио
рибен бульон
рибен желатин
рибен сос
риган
рикота
розе
розмарин
ройбос
рокфор
ром
романеско
ронена чубрица
рукола
ръж
ръжена закваска
ръжени люспи
ръжени трици
ръжено брашно
ряпа
сайда
сайдер
салам
саламура
салата айсберг
сардина
сафриди
сацума
свинска мас
свинска плешка
свински гърди
свински език
свински желатин
свински котлет
свински черен дроб
свинско
свинско месо
свинско филе
свинско шкембе
северна скарида
семе
семена от чиа
семийон
сензо
сепии
сечуански пипер
сибирски лук
силванер
син сминдух
синапено брашно
синапено семе
сини сливи
синьо сирене
синя метличина
синя мида
синя северна треска
сира
сирене
сирищен ензим
сироп
сироп от агаве
сироп от ананас
сироп от бъз
сироп от карамелизирана захар
скумрия
сладка суроватка
сладка суроватка на прах
сладка царевица
сладко-кисел сос
сладолед
сладък картоф
сланина
слива
слънчоглед
слънчогледово олио
слънчогледово семе
смачкани белени домати
смес от брашна
сметана
сминдух
смляно кафе
смокиня
смръчкула
соев сос
соеви зърна
соево брашно
соево мляко
соево олио
сок
сок от агаве
сок от алое вера
сок от ананас
сок от ацерола
сок от бъз
сок от грейпфрут
сок от грозде
сок от краставица
сок от круши
сок от лайм
сок от лимон
сок от малина
сок от моркови
сок от плодове
сок от портокал без пулп
сок от портокал с пулп
сок от тиква
сок от цвекло
сок от червено грозде
сок от черен морков
сок от череши
сок от ябълки
сол
сос
сос беарнез
сос болонезе
соя
спагети
спанак
спелта
спиртен оцет
спирулина
средиземноморска сол
стафида
студено пресовано слънчогледово масло
султанина
сумак
сурими
суроватка
суроватка на прах
сусам
сусамово олио
сусамово семе
сух босилек
сухо бяло вино
сушен чесън
сушени кайсии
сушени ябълки
сърцевидки
сьомга
талиатели
тамаринд
тапиока
таро
тахан
твърда пшеница
текила
телешка мазнина
телешки желатин
телешко
телешко месо
тесто
течен яйчен белтък
течен яйчен жълтък
течна захар
течна сметана
тиква
тиквено семе
тиквичка
тилзитер
тихоокеанска треска
тихоокеанска чашковидна стрида
тихоокеански хек
топено сирене
тофу
треска
тръбенка
трюфел
тунец
тъмен ром
уакаме
уасаби
фасул
ферментирали млечни продукти
филе от скумрия
филе от херинга
франзела
фурма
фъстък
фъстъчена паста
фъстъчено брашно
фъстъчено масло
фъстъчено олио
хаварти
халапеньо
халуми
хариса
херинга
хималайска розова сол
хималайска сол
хлебна мая
хлорела
хляб
хмел
хранителна мая
хрян
хумус
царевица
царевичен грис
царевичен сироп
царевично брашно
царевично нишесте
царевично олио
цариградско грозде
цаца
цвекло
цвят хибискус
цедено мляко
цейлонска канела
цели пресни яйца
целина
целувка
цикория
цитруси
цитрусов пектин
цяло яйце
чай
частично обезмаслено овче мляко
чедър
червен боб
червен винен оцет
червен касис
червен лук
червен ориз
червен пипер
червен пипер на прах
червена киноа
червена леща
червена сьомга
червена цикория
червена чушка
червена ябълка
червени боровинки
червени и зелени чушки
червени люти чушки
червени чушки пикильо
червено вино
червено грозде
червено зеле
червено цвекло
черен боб
черен бъз
черен кардамон
черен кимион
черен морков
черен ориз
черен пипер
черен трюфел
черен чай
черен чесън
черен шоколад
череша
чери домат
черна киноа
черна морска мида
черна сол
черни маслини
черни череши
чеснова паста
чеснова сол
чесново пюре
чесън
чилийска мерлуза
чипотле
чорисо
чушка
шампанско вино
шамфъстък
шардоне
шасла доре
шафранка
шафраново масло
шери
шийтаке
шипка
шира
шоколад
шоколад на прах
шоколадов ликьор
шоколадов сладолед
шоколадова глазура
шунка
юдино ухо
юфка
ябълка
ябълков оцет
ябълков пектин
ягода
ягодов сок
ядивни раци
ядки
яйце
яйчен белтък
яйчен жълтък на прах
яйчен прах$names$),
    ('bn', $names$অশ্বগন্ধা
আইওলি
আইসক্রিম
আখ
আখরোট
আঙুর
আটলান্টিক কড
আটলান্টিক স্যালমন
আটলান্টিক হেরিং
আটা
আতপ চালের ভাত
আদা
আপেল
আপেল সিডার ভিনেগার
আবাদি সরিষা
আভোকাদো
আম
আমেরিকান গলদা চিংড়ি
আর্টিচোক
আলু
আলু ভর্তা
ইস্ট
ওলকপি
কচু
কফি
কমলা
কলা
কাঁকড়া
কাফির লেবু
কাবাব চিনি
কামরাঙা
কারোয়া
কালো চা
কালো চাল
কাশা
কিউই ফল
কিশমিশ
কুমড়া
কুসকুস
কুসুম ফুল
কোয়ার্ক
ক্যাক্‌টাস
ক্রিম
ক্রিম পনির
ক্রিম সস্‌
ক্রেপ
ক্লেমেন্টিন
ক্লোরেলা
খরগোশের মাংস
খরমুজ
খুবানি
গন্ধবেণা
গম
গলদা চিংড়ি
গাজর
গাজরের রস
গালানগল
গোলাপ জল
গ্লুকোজ
গ্লেজ
ঘি
ঘৃতকুমারী
ঘোল
চকলেট
চটচটে চাল
চর্বি
চা
চাল
চালকুমড়া
চালের কুঁড়ার তেল
চালের গুঁড়া
চিংড়ি
চিজ
চিটাগুড়
চিনি
চিনি বীট
চিপটলে
চিয়া বীজ
চীনাবাদাম
চুকাই
চেরি
ছাগলের দুধ
ছাগলের দুধের পনির
ছাগলের মাংস
ছোলা
জই
জবা
জয়তুন
জলপাই তেল
জায়ফল
জিরা
ঝাল সস
ঝিনুক
টমেটো
টমেটো সস্
টাকিলা
টার্কির মাংস
টোফু
ট্রাফল
ডাবের পানি
ডার্ক চকোলেট
ডিম
ডিম ভাজি
ডিমের কুসুম
ডিমের সাদা অংশ
তরকারি মসলা
তরমুজ
তাজা ক্রিম
তার্খুন
তিল
তিসির তেল
তেঁতুল
তেল
থাই মরিচ
দারুচিনি
দুগ্ধজাত পণ্য
দুধ
ধনিয়া
ধনে
নরি
নাচোস
নারকেল
নারকেলের দুধ
নারিকেল গুড়
নারিকেল তেল
নাশপাতি
নুডলস্‌
নোনা পানির মাছ
পলাণ্ডু
পাতাকপি
পাথুনি শাক
পানি
পান্না কত্তা
পাপরিকা
পাম তেল
পার্সনিপ
পার্সিমন
পালং শাক
পাস্তা
পিঁয়াজ
পিউরি
পিটা রুটি
পিষ্টক
পুদিনা
পেঁপে
পেঁয়াজ
পেঁয়াজের আচার
পেয়ারা
পেস্তো
পোরচিনি মাশরুম
পোলক মাছ
পোস্ত
ফল
ফেতা
বরফ
বাঁধাকপি
বাঁশের কোড়ল
বাদাম
বার্নাইজ সস
বার্লি মল্ট সিরাপ
বাসমতী
বিউলির ডাল
বিস্কুট
বীজ
বুনো রসুন
বেকন
বেকারের খামির
বেগুন
বেসন
বোস্টন বাট
ব্রকলি
ব্রাইন
ব্রাসেলস স্প্রাউট
ব্রি চিজ
ব্লুবেরি
ব্ল্যাকবেরি
ভিনাইগ্রেট
ভিনেগার
ভুট্টা
ভেড়ার দুধ
ভেড়ার মাংস
ভেনামি চিংড়ি
ভেষজ ও মসলা
মজারেলা পনির
মটরশুঁটি
মদ
মধু
মরিচ
মসুর ডাল
মাখন
মাখা ময়দার তাল
মাছ
মার্জারিন
মালভাসিয়া
মাশরুম
মিরিন
মিলেট
মিষ্টি আলু
মিষ্টিকুমড়া
মিসো
মুগ
মুরগি
মূলজাতীয় সবজি
মূলা
মেথি
মেয়নেজ
মেরিঙ্গু
মৌরি
ম্যাকরেল
ম্যাচা
ম্যাসকারপোন
যব
যষ্টিমধু
রকেট সালাদ
রসুন
রাই
রাইস নুডুলস
রিম্যোলেড
রুটি
রেইনবো ট্রাউট
রোজমেরি
রোমকপি
রোমাইন লেটুস
রোলড ওটস
লবঙ্গ
লবণ
লাল চিনি
লাল পিঁয়াজ
লাল বাঁধাকপি
লিঙ্গনবেরি জ্যাম
লিচু
লুপিন
লেটুস
লেবু
লেবু ভারবেনা
লেবুর শরবত
ল্যাভেন্ডার
শসা
শামুক
শালগম
শিমুল আলু
শুলফা
শূকরচর্ম
শেলফিশ
শৈবাল
শ্যাম্পেন
সজিনা
সবুজ চা
সয়া সস
সয়াদুধ
সয়াবিন
সয়াবিন তেল
সরিষা দানা
সরিষার আচার
সস
সাইট্রাস
সাওয়ারডো
সাগু
সাদা চকোলেট
সাদা তুলসী
সিরা
সুজি
সুরুয়া
সূর্যমুখী বীজ
সেলোফ্যান নুডুলস্‌
স্কুইড
স্টার্চ
স্ট্রবেরি
স্পিরুলিনা
স্প্যাগেটি
স্বাদুপানির মাছ
হলুদ
হারিসা
হালিম শাক
হুম্মুস
হ্যাজেল বাদাম
হ্যালুমি$names$),
    ('bs', $names$agda
alge
aromatično bilje
artičoka
atlantski losos
badem
bakalar
balzamovo sirće
banana
batat
bijeli biber
bijeli luk
bijeli luk u prahu
biljno ulje
blitva
boranija
borovnica
bosiljak
brašno
breskva
brokula
celer
cimet
crni biber
crvenookica
domaća perad
džem
ementaler
estragon
gljiva
govedina
grah
grašak
grejpfrut
grgeč
grožđe
grožđica
guarana
hajdučka trava
hljeb
hren
integralna krupica durum pšenice
jabuka
jabučno sirće
jagoda
jaje
janjetina
jezerska zlatovčica
ječam
jogurt
junetina
kadulja
kahva
kajenski biber
kajsija
kakao
kakao masa
kakaov maslac
kalifornijska pastrmka
kamilica
kardamom
kefir
kikiriki
kim
kiseli kupus
kiselo mlijeko
kivi
kleka
klinčić
kokošja mast
kokošja supa
komorač
kopar
korijander
kozletina
krastavac
kravlji sir
krompir
krupica durum pšenice
kruton
kruška
kukuruz
kukuruzni sirup
kunić
kupina
kupus
kurkuma
kvasac
lavanda
leblebija
led
liker
limeta
limun
limunada
liči
lješnjak
losos
lubenica
lubin
luk
mahuna
majoneza
malina
mango
maslac
maslinovo ulje
matičnjak
mažuran
med
medvjeđi luk
melasa
meso
metvica
mladi luk
mlijeko
mliječna mast
mljeveno meso
mocarela
mrkva
muskatni oraščić
narandža
neven
nugat
obična grbaštica
orah
orašasti plod
papaja
paprika
paradajz
pasta
patlidžan
pavlaka
peršun
pesto
pihtija
piletina
praziluk
prašak za pecivo
punomasno mlijeko
pšenica
pšenični griz
pšenično brašno
raž
repičino ulje
riba
ricotta
riža
ruzmarin
senf
sipa
sir
sirilo
sirće
sjemenke od suncokreta
sjemenke tikve
sladić
sladoled
smreka
so
soda voda
soja
sojino brašno
suncokretovo ulje
susam
tartuf
tekila
tikvica
tilzit
torta
trešnja
ugor
ulje
umak
uskolisna bokvica
vanilin šećer
vino
vlasac
voda
voće
vrganj
začini
zob
zova
ćurka
čaj
čili
čokolada
đumbir
šećer
šećerna repa
šećerna trska
šipurak
škrob
šparoga
špinat
žumance$names$),
    ('ca', $names$abondance
absenta
acerola
agrassó
agrella
aigua
aigua carbonatada
aigua de coco
aigua de font
aigua de roses
aigua destil·lada
aiguanaf
ala de pollastre
albercoc
albergínia
alcaravia
alfàbrega
alga
all
all d’ós
all en pols
allioli
almívar de llet
alvocat
amaretto
ametlla
ametlles torrades
amploia
anacards
anet
anyell
anís estrellat
api
api bord
api-rave
aranja
areng
arròs
arròs basmati
arròs blanc
arròs glutinós
arròs inflat
arròs integral
arròs precuit
arròs vermell
arç groc
arònia
asiago
aspic
avellana
aviram
bacallà
bacora
baguet
baldana
bambú
banana
beixamel
berbena
bitxo
bitxo jalapeño
blat
blat dur
blau d'alvèrnia
blavet
bleda
boga
boixac de jardí
bolet
bolet de la palla
bolonyesa
bonítol ratllat
borratja
botifarra
botifarra negra
bou
boysenberry
brandi
brema
bresa
brioix
brot de bambú
brot de soja verda
brou
brou de bou
brou de carn
brou de pollastre
brou vegetal
bròcoli
bròquil xinès
bulgur
cacau
cacau desgreixat
cacau desgreixat en pols
cacau en pols
cacauet
cafè
cafè aràbica
cafè instantani
cafè robusta
calamar
calamar gegant del corrent de humboldt
cama-sec
camagroc
camamilla
camamilla romana
canonges
cansalada
cansalada de porc
cansalada de porc fumada
cansalada fumada
cantaloup
canya llimona
canyella
canyella xinesa
caqui
carabassa
carabassa de rabequet
carambola
carbassó
card
cardamom negre
cargol de terra
carinyena
carn
carn d'ovella
carn d'ànec
carn de boví alimentat amb herba
carn de cabra
carn de cavall
carn de conill
carn de cérvol
carn de gall dindi
carn de peix
carn de peix blanc
carn de pollastre
carn de porc
carn de vaca
carn de vedella
carn de xai
carn picada de porc
carn picada de vedella
carn pura de vaca
carxofa
castanya
ceba
ceba en pols
ceba tendra
cebes en vinagre
cebollí gallès
cep
cereal
cerfull
cervesa
chardonnay
cheddar
cheddar fos
chipotle
chlorella
cibulet
cigrons pedrosillanos
cigró
cirera
civada
civada integral
clara d'ou
clara d'ou líquida
clara d'ou rehidratada
clavell d'espècia
clementina
closques de llavors de psyllium
cloïssa
cobertura de xocolata
coco
coco deshidratat
codony
cogombre
col
col de brusselles
col de milà
col llombarda
col verda
col xinesa
colby
coliflor
colinap
colrave
colza
comté
comí
condiment
congre
conill
cor de palmera
cor de porc
cor de vedella
coriandre
cors de carxofa
costelles de porc
cranc
cranc de riu
cranc de riu americà
creixen
crema agra
crema de cafè
crema de coco
crema de llet esterilitzada uht
crema de llet sencera
crema de llet uht
crep
crocant
crostó
crème fraîche
cumquat
curri
curri en pols
cuscús
càntera
càrtam
cítric
cúrcuma
dacsa
dàtil
déntol
eglefí
emmental
emmental fos
emmental francès
enciam de mar
enciam iceberg
enciam llarg
endívia
escalunya
escamarlà
escopinya
escurçonera de nap
espagueti
espagueti de mar
espelta
espelta petita
espinac
espirulina
espàrrec
espècies
estofat de porc
estragó
fajol
farigola
farina
farina d'arròs
farina d'arròs blanc
farina d'espelta
farina de blat
farina de blat d'espelta integral
farina de blat de moro
farina de blat maltejada
farina de cereal
farina de cigró
farina de fajol
farina de fava
farina de llentia
farina de malta d'ordi
farina de pèsol
farina de soja
farina de sègol
farina integral
farina integral de blat
farina integral de llentia
fava
faves de soja
fenigrec
fesol
fesolet
festuc
feta
fetge d'ànec
fetge de conill
fetge de porc
fetge de vedella
fideus d'arròs
fideus de cel·lofana
fideus xinesos
figa
filet mòlt
flocs de blat
flocs de blat de moro
flocs de blat integral
flocs de civada
flocs de civada integral
flor de sal
flor de sal de guérande
fondant
fonoll
fontina
formatge
formatge beaufort dop
formatge blanc suau
formatge blau
formatge brie
formatge cheddar en pols
formatge curat
formatge de llet d'ovella
formatge de llet de cabra
formatge de pasta dura
formatge de raclette
formatge de vaca
formatge edam
formatge elaborat amb llet pasteuritzada
formatge emmental ratllat
formatge fos
formatge fos ratllat
formatge fresc
formatge gouda
formatge grana padano dop
formatge maasdam
formatge magre
formatge mimolette
formatge parmesà
formatge quark
formatge suau de llet pasteuritzada
formatge suís
fruit del fonoll
fruit del pa
fruita
fruita de la passió
fruita seca
fruits de bosc
fècula de patata
galanga
galetes
gall dindi
galtes de porc
gamba
gamba boreal
garnatxa
garrofa
garrofó
gavarró
gel
gelat
gelat de vainilla
gelatina de peix
gelatina de porc
gelea reial
gema d'ou en pols
gerd
germen de blat
ginebra
ginebre comú
ginebró
gingebre
gira-sol
gluten
gluten de blat
gofra
goji
gra de cacau
gra de dacsa
grana padano
greix
greix de bou
greix de coco
greix de la llet
greix de palma
greix de pollastre
greixos vegetals
grosella negra
grosella vermella
gruyère dop
guaiaba
guaranà
halibut negre
havarti
hellim
herbes
herbes de provença
hummus
iogurt
iogurt de llet pasteuritzada
iogurt de llet sencera
iogurt de llet sencera en pols
iogurt en pols
iogurt ensucrat
iogurt magre
iogurt natural ensucrat
iogurt sencer
iuca
julivert
katsuobushi
kirsch
kiwi
koji
kombu
lasanya
licor
limoncello
linguine
litxi
livarot
llamàntol
llamàntol americà
llardó
llavor
llavor d'albercoc
llavor d'alfals
llavor d'anís
llavor d'api
llavor de carbassa
llavor de comí
llavor de coriandre
llavor de fenigrec
llavor de xia
llavors d'alcaravia
llavors de gira-sol
llavors de lli
llavors de mostassa
llavors de sèsam
llegum
llengua de porc
llengua de vedella
llenguado
llentilla
llet
llet condensada ensucrada
llet d'ovella
llet d'ovella desnatada
llet de búfala
llet de cabra
llet de cabra descremada
llet de cabra parcialment desnatada
llet de coco
llet de soia
llet de vaca
llet descremada
llet descremada esterilitzada uht
llet desnatada condensada ensucrada
llet desnatada en pols
llet desnatada pasteuritzada
llet en pols
llet en pols parcialment desnatada
llet evaporada
llet fermentada
llet i nata pasteuritzats
llet parcialment desnatada
llet parcialment desnatada pasteuritzada
llet sencera
llet sencera condensada
llet sencera condensada ensucrada
llet sencera d'ovella
llet sencera de cabra
llet sencera de cabra uht
llet sencera en pols
llet àcida
lletuga
llevat de forner
lli
llimona
llimona dolça
llimona indonèsia
llimonada
llobarro
llobarro atlàntic ratllat
llom de porc
llorer
lluerna rossa
lluç
lluç argentí
lluç de cua afuada neozelandès
lluç de sud-àfrica
lluç europeu
llúpol
lota
macarró
macís
madrilleta vera
maduixa
maduixa silvestre
magrana
magre de porc
maionesa
maire
malt d'ordi
malvasia
mandarina
mandarina satsuma
mandonguilla
mango
mantega
mantega batuda
mantega clarificada
mantega de cacau
mantega de cacauet
mantega de karité
mantega fresca
mantega pasteuritzada
mantega salada
mantega sense sal
marduix
margarina
marialluïsa
marisc
marrasquino
mascarpone
massa
massa mare
massa mare de blat
massapà
mate
mel
melassa
melissa
melmelada de llimona
melmelada de maduixa
meló
menta
menta pebrera
menta verda
merenga
merlà
midó
midó de blat
midó de blat de moro
milfulles
mill
mirin
miso
molleric granellut
monestrell
mongeta azuki
mongeta mung
mongeta tendra
mongeta vermella
moniato
mora
morritort
most
most de raïm
mostassa
mostassa de dijon
mozzarella
munster
musclo del mediterrani
musclos
musli
mòllera fosca
móra vermella
múrgola
nabiu de grua
nabius
nachos
nap
napolitana
nata
nata desnatada pasteuritzada
nata esterilitzada
nata fresca
nata lleugera
nata líquida
nata muntada
nectarina
neufchâtel
nigari
nogat
nori
nou
nou de macadàmia
nou de pacana
nou del brasil
nou moscada
nous
nyàmera
ocra
oli
oli d'alvocat
oli d'anís
oli d'argània
oli d'oliva
oli d'oliva verge
oli d'oliva verge extra
oli de blat de moro
oli de cacauet
oli de canola
oli de coco
oli de colza
oli de gira-sol
oli de llavors de cotó
oli de llavors de raïm
oli de llinosa
oli de nabina
oli de nou de noguer
oli de palma
oli de peix
oli de pinyolada d'oliva
oli de segó d'arròs
oli de soia
oli de sèsam
oli de xia
oli refinat de gira-sol alt oleic
oli vegetal
oli verge de sèsam
oliva
oliva de kalamata
oliva negra
oliva verda
ordi
orella de judes
orenga
ortiga
orxata de xufa
ossau-irati
ostra
ostra japonesa
ou
ou bullit
ou d'ànec
ou de gallina sencer en pols
ou en pols
ou fresc
ou fresc pasteuritzat
ou líquid
ou sencer
ou sencer líquid
ous sencers frescos
pa
pa de gingebre
pa ratllat
pak choi
palaia anglesa
panacota
pansa
pansa de corint
panses sultanes
papada de porc
papaia
pasta
pasta d'anxova
pasta d'avellana
pasta de cacau
pasta de mongetes
pastanaga
pastissos
patata
pebre
pebre blanc
pebre de caiena
pebre de jamaica
pebre de sichuan
pebre fals
pebre negre
pebre vermell
pebreta
pebrot del piquillo
pebrot groc
pebrot morro de bou
pebrot verd
pebrot vermell
pecorino
pectina de fruita
pectina de poma
peix
peix carboner
peix carboner d'alaska
peix d'aigua dolça
peix d'aigua salada
peix espasa
peix llop
pell de llimona
pell de taronja
pepperoni
pera
pera asiàtica
pera conference
perca
perca de riu
perca del nil
pernil
pesto
petxina de pelegrí de l'atlàntic
pinetell
pinetell de calceta
pinot negre
pinya
pinyó
pit de gall d'indi
pit de pollastre
pita
plantatge de fulla estreta
pollastre
polpa de soia
polpa de taronja
poma
poncem
pop pudent
pop roquer
porc
porro
provolone
pruna
pruna seca
préssec
préssec pla
puré
puré de patates
puré de tomàquet
pèsol
quall
quefir de llet
quefir de llet desnatada
quefir de llet semidesnatada
quefir de llet sencera
quinoa
quètxup
radicchio
rap
rave
rave blanc
rave japonès
rave rusticà
ravioli
raïm
regalèssia
reina clàudia
reina dels prats
remolada
remolatxa
remolatxa sucrera
rent
rent químic
ricotta
rocafort
rom blanc
rom negre
romanesco
romaní
rooibos
rosa de jamaica
rosella
rossinyol
rovell d'ou
rovell d'ou líquid
rovelló
ruibarbre
sagí
sagú
sal
sal d'all
sal d'api
sal de guérande
sal de l'himalaya
sal de l'illa de ré
sal de la mar mediterrània
sal de mar no refinada
sal fina
sal fina de guérande
sal fumada
sal grisa de guérande
sal iodada
sal kosher
sal marina
sal marina celta
sal marina grisa
sal marina iodada
sal marina sense refinar de l'atlàntic
sal no refinada
sal rosa
sal rosa de l'himalaya
salami
salmorra
salmó
salmó europeu
salmó keta
salmó rosat del pacífic
salmó vermell
salsa
salsa bearnesa
salsa de curri
salsa de soia
salsa de tomàquet
salsa espanyola
salsa picant
salsa worcestershire
samsó
sardina
saïm
saüc
segó
segó de blat
segó de sègol
seitan
seitó
sidra
sirà
smetana
soia
speculoos
suc d'aranja
suc d'atzavara
suc de fruita
suc de llima
suc de llimona
suc de pera
suc de pinya
suc de poma
suc de raïm
suc de taronja
sucre
sucre blanc
sucre de bleda-rave
sucre de canya
sucre de coco
sucre de llustre
sucre de palma
sucre demerara
sucre mascavat
sucre morè
sumac
surimi
sàlvia
sègol
sèmola
sèmola de blat
sèmola de blat dur
sèpia
sèpia comuna
sèrum de la llet ensucrat
sèrum de llet
sèrum de mantega
sèsam
síndria
tahina
taleggio
tallarina
tamarinde
tapioca
taro
tarongina
taronja
taronja agra
te
te matcha
te negre
te verd
tequila
tirabec
tofu
tomàquet
tomàquet cirerol
tonyina
tonyina clara
trompeta de la mort
truita
truita arc de sant martí
truita d'ous
truita àrtica
tàpera
tòfona
tòfona blanca
tòfona negra
vainilla
vegetals
verat
verdura de fulla
vermut
vi
vi blanc
vi d'arròs
vi de madeira
vi de porto
vi de sauternes
vi escumós
vi generós
vi negre
vi rosat
vinagre
vinagre balsàmic
vinagre d'arròs
vinagre de poma
vinagre de vi
vinagre de vi blanc
vinagreta
wakame
xampany
xampinyó
xarop
xarop d'arròs
xarop d'atzavara
xarop de blat
xarop de blat de moro
xarop de caramel
xarop de malt d'ordi
xarop de malta
xarop de sucre
xarop de sucre caramelitzat
xelet
xerigot en pols
xerès
xicoia
xicoira
xips de xocolata
xirivia
xocolata
xocolata amb llet
xocolata blanca
xocolata en pols
xocolata negra
xoriço
xucrut
xufa
àloe vera
ànec$names$),
    ('cs', $names$abondance
absint
agávová šťáva
agávový sirup
aioli
aloe pravá
aloisie citronová
amaretto
ananas
angrešt
anýz
arašídová pasta
arašídové máslo
arašídy
arganový olej
artyčok
avokádo
avokádový olej
badyán
bageta
balzámový ocet
bambucké máslo
bambucký olej
bambusový výhonek
banán
basmati
batát
bavlníkový olej
bazalka
bazalkové pesto
beaufort
beluga čočka
bez černý
bezinka
bezvodý mléčný tuk
bezé
bešamelová omáčka
bob obecný
bobkový list
bobule
bodlákový olej
bok čoj
boloňská omáčka
borůvka
borůvky
boscova lahvice
brambor
bramborová kaše
bramborové vločky
bramborový škrob
brandy
brie
brioška
brokolice
broskev
broskvová dřeň
brukev řepka
brutnák lékařský
buchta
bulgur
buvolí mléko
bylina
béarnská omáčka
bílek
bílá cibule
bílá čokoláda
bílé fazole
bílé víno
bílý cukr
bílý vinný ocet
cejlonská skořice
cejn velký
celer
celer bulvový
celozrnná ječná mouka
celozrnná mouka
celozrnná pšeničná mouka
celozrnná rýže
celozrnná špaldová mouka
celozrnná žitná mouka
celozrnné obiloviny
celozrnné ovesné vločky
celozrnné pšeničné vločky
celozrnný oves
celozrnný pšeničný šrot
chaluha
chardonnay
cherry rajče
chia semínka
chilli koření
chilli paprička
chipotle
chlorella
chléb
chmel
chobotnice
chobotnice pobřežní
chorizo
chrpa polní
chrupka bílá
chřest
cibule
cibule zimní
cibule šalotka
cibulová pasta
cider
citron
citronová tráva
citronová šťáva
citronový olej
citrus
citrónová kůra
cizrna beraní
cizrnová mouka
comté
crêpe
cuketa
cukr
cukr moučka
cukrová třtina
cukrová řepa
datle
datlová pasta
destilovaná voda
destilovaný ocet
dijonská hořčice
domácí drůbež
drcená rajčata
droždí
dýně
dýně hokkaidó
dýňová semínka
dýňový olej
eidam
ementál
estragon
extra panenský olivový olej
fazol zahradní
fazol šarlatový
fenykl
feta
fondán
fontina
fortifikované víno
fík
ghí
gin
glukóza
godži
granátové jablko
grapefruit
grapefruitová šťáva
grenache
guarana
hadí mord španělský
halloumi
heřmánek pravý
himalájská sůl
hlávková kapusta
hlávkové zelí
hlíva ústřičná
hnědá čočka
hnědý cukr
hnědý třtinový cukr
hovězí
hovězí vývar
hořká čokoláda
hořké mandle
hořký pomeranč
hořčice
hořčičné semínko
hrachová mouka
hroznová šťáva
hroznový olej
hruška
hruška konference
hruška williamsova
hrách
hrách půlený
hrášek
hummus
humr
humr americký
humr evropský
humr norský
huspenina
huňáček severní
hřebenatka kuchyňská
hřebíček
hřib smrkový
ibišek súdánský
inaktivované kvasnice
instantní káva
jablečná dřeň
jablečná šťáva
jablečné pyré
jablečný mošt
jablečný ocet
jablko
jahoda
jahodové pyré
jalapeño
jalovec obecný
jalovčinka
jarní cibulka
jasmínová rýže
javorový sirup
jazyk obecný
jehně
jehněčí maso
ječmen
ječmenná mouka
ječmenná sladová mouka
ječmenný slad
ječné kroupy
ječné vločky
jeřabiny
jitrocel kopinatý
jodidovaná sůl
jogurt
jádra podzemnice olejné
jáhly
kachní játra
kacuobuši
kaffirová limetka
kajenský pepř
kakao
kakao se sníženým obsahem tuku
kakaová hmota
kakaové boby
kakaové máslo
kakaový prášek
kakaový prášek se sníženým obsahem tuku
kaki
kalmar peruánský
kamaboko
kamenná sůl
kapary
kapie
kapusta
kapusta kadeřavá
karambola
karamelizovaný cukr
karamelový sirup
kardamom
kari
kari koření
karobová mouka
karé
kaše
kaštan
kdoule
kedluben
kefír
kečup
kešu ořechy
kirschwasser
kiwi
klementinka
klikva
klikva velkoplodá
klouzek obecný
klouzek zrnitý
kmín
kokosová voda
kokosové mléko
kokosový cukr
kokosový karamel
kokosový krém
kokosový olej
kokosový ořech
kokosový tuk
kolokázie jedlá
kombu
kopr
kopřiva
koriandr
kousky čokolády
kozák březový
kozí maso
kozí mléko
kozí sýr
koňské maso
kořenová petržel
kořenová zelenina
koření
krab německý
krabi
krakatice
krevetka severní
krevety
krocan
krupice
krupice z tvrdé pšenice
kruton
krájená rajčata
králičí maso
králík
krůtí játra
krůtí maso
kukmák sklepní
kukuřice
kukuřičná krupice
kukuřičná mouka
kukuřičné lupínky
kukuřičný olej
kukuřičný sirup
kukuřičný škrob
kumquat
kurkuma
kuskus
kuřecí játra
kuřecí maso
kuřecí prsa
kvajáva
kvásek
květák
kypřicí prášek
kysané zelí
kysaný mléčný výrobek
káva
káva arabica
káva robusta
křemenáč dubový
křen selský
lahůdkové droždí
langusta
lanýž
lanýž letní
lasagne
led
ledový salát
len setý
lepek
lepkavá rýže
levandule
libeček lékařský
likér
lilek
limetka
limetová šťáva
limoncello
limonáda
liči
liška obecná
lněný olej
locika
lopuch
losos
losos gorbuša
losos nerka
losos obecný
loupané sójové boby
luštěnina
lák
lékořice lysá
lískooříšková pasta
lískový ořech
maasdam
madeira
majonéza
majoránka
makadamové ořechy
makrela obecná
malina
maltózový sirup
mandarinka
mandarinka unšiu
mandarinková kůra
mandarinková šťáva
mandle
mandlová pasta
mango
mangold
maniok jedlý
maracuja
marcipán
margarín
marináda
mascarpone
maso
masové koule
mateří kašička
maté
mačča
med
meduňka lékařská
melasa
melasa z třtinového cukru
meloun
meruňka
meruňkové pyré
mečoun obecný
mikrobiální syřidlo
mirepoix
mirin
miso
mléko
mléčná čokoláda
mléčný tuk
mléčný výrobek
mník jednovousý
mouka
mouka z vlčího bobu
mozzarella
mořská ryba
mořská sůl
mořské řasy
mořčák evropský
mořčák pruhovaný
mošt
mrkev
mrkvová šťáva
mung fazole
mungo klíčky
muškát
muškátový květ
muškátový oříšek
mušle
mák
máslo
máta
máta klasnatá
máta peprná
mátový olej
müsli
měsíček lékařský
nachos
nektarinka
nepálský kardamom
nerafinovaný třtinový cukr
neslazené kondenzované mléko
nigari
nori
nové koření
nudle
nugát
obilná mouka
obilovina
ocet
odstředěné mléko
odtučněná sójová mouka
okara
okoun říční
okurka
okurky
olej
oliva
olivový olej
omeleta
omáčka
opeňka měnlivá
oregano
ostružina
ostružiník moruška
oves
ovesná mouka
ovesná mouka celozrnná
ovesné mléko
ovesné vločky
ovesný olej
ovoce
ovocná šťáva
ovocný ocet
ovčí mléko
ovčí sýr
ořechy
oříšek
palmové srdce
palmový cukr
palmový olej
palmový tuk
pampeliška lékařská
panenský olivový olej
panenský sezamový olej
paprika
papája
para ořechy
parmezán
pastinák
pažitka
pecorino
pekanové ořechy
pekařské droždí
pekingské zelí
penne
pepř
pepř bílý
pepř růžový
pepř sečuánský
pepř černý
perník
pesto
petržel
petržel hladkolistá
pečárka dvouvýtrusá
pinto fazole
pirohy
pistácie
pita
platýs velký
plnotučné mléko
plochá broskev
plod chlebovníku
plotice obecná
podmáslí
pohanka
pohanková mouka
poleva
polníček
polotučné mléko
pomeranč
pomerančová kůra
pomerančová šťáva
porost locikový
portské víno
potočnice lékařská
pramenitá voda
primitivo
proskurník jedlý
proslazená pomerančová kůra
provensálské koření
pstruh
pstruh duhový
pyré
pálivá omáčka
pískavice
pískavice modrá
pór
přepuštěné máslo
pšenice
pšenice dvouzrnná
pšenice jednozrnka
pšenice tvrdá
pšeničná krupice
pšeničná mouka
pšeničná sladová mouka
pšeničné otruby
pšeničné vločky
pšeničný kvas
pšeničný lepek
pšeničný slad
pšeničný škrob
quinoa
raclette
rajská omáčka
rajčatová šťáva
rajčatové pyré
rajčatový prášek
rajče
rak
rak červený
rakytník řešetlákový
ravioly
rebarbora
rebarborová šťáva
remuláda
ricotta
rmenec sličný
robalo nilský
roketa setá
romanesco
rooibos
roquefort
rosolovka řasotvará
rostlinný margarín
rostlinný olej
rostlinný tuk
rozinka
rozmarýn
rulandské modré
ryba
rybí tuk
ryzec
ryzec krvomléčný
ryzec pravý
rýže
rýžová krupice
rýžová mouka
rýžové nudle
rýžové vločky
rýžový sirup
rýžový škrob
růžičková kapusta
růžové víno
saflor
salám
salát lollo bionda
sardel obecná
sardelová pasta
sardinka obecná
saturejka
seitan
sekt
semena koriandru
semeno
sezam
sezamová pasta
sezamová semena
sezamový olej
sherry
sirup
sirup z ječného sladu
sirup z karamelizovaného cukru
siven severní
skleněné nudle
skopové maso
skořice
slad
sladkokyselá omáčka
sladkovodní ryba
sladká fazolová pasta
sladká syrovátka
slanina
slazené kondenzované mléko
slepičí vejce
sleď
sleď obecný
slivoň mirabelka
slivoň renklóda
slunečnice
slunečnice topinambur
slunečnicová semínka
slunečnicový olej
slunečnicový tuk
slávka jedlá
smažená cibule
smetana
smetanová omáčka
smldinec čínský
smrž
smrž obecný
směs koření
sodovka
sojové mléko
spekulatius
spirulina
sporýš lékařský
strouhanka
strouhaný kokos
stroček trubkovitý
stříbrnice atlantská
sumah
surimi
sušenka
sušená cibule
sušená cizrna
sušená jablka
sušená syrovátka
sušené mléko
sušené odstředěné mléko
sušené plnotučné mléko
sušený vaječný bílek
sušený česnek
světlá sojová omáčka
sylvánské zelené
syrah
syrovátka
syřidlo
sádlo
ságo
sépie
sépie obecná
sója
sója luštinatá
sójová mouka
sójová omáčka
sójový olej
sýr
sýr s modrou plísní
sůl
tagliatelle
tahina
tapioka
tekutý kouř
temnoplodec
tequila
tilsiter
tofu
treska
treska bezvousá
treska modravá
treska obecná
treska pestrá
treska skvrnitá
treska světlá
treska tmavá
treskovník novozélandský
tuňák
tuňák křídlatý
tuňák pruhovaný
tuňák žlutoploutvý
tužebník jilmový
tvaroh
tykev velkoplodá
tymián
těsto
těstoviny
třešeň ptačí
třešně
třtinový cukr
ucho jidášovo
vafle
vaječné těstoviny
vanilka
vanilková zmrzlina
vanilkový cukr
vařené vejce
vejce
vepřová játra
vepřová krkovička
vepřové
vepřové maso
vepřový tuk
vermut
vigna hranatá
vigna čínská
vinaigrette
vinný mošt
vinný ocet
višeň
vlašský ořech
vlkouš obecný
vlčí bob
voda
vodnice
vodní kaštan
vodní meloun
vosková tykev
vranac
víno
víno marsala
vývar
vývar z vepřového masa
wakame
wasabi
withanie snodárná
worcestrová omáčka
zakysaná smetana
zelenina
zeleninová směs
zeleninový vývar
zelená fazolka
zelená paprika
zelená čočka
zelená špalda
zelené olivy
zelený čaj
zmrzlina
zubatec obecný
zvěřina
zázvor
úhořovec mořský
čaj
čedar
čekanka
čekanka listová
černá mrkev
černá rýže
černá čočka
černé fazole
černé olivy
černý rybíz
černý čaj
čerstvá vejce
čerstvý sýr
červená cibule
červená paprika
červená čočka
červená řepa
červené fazole
červené víno
červené zelí
červený rybíz
česnek
česnek medvědí
česnekový prášek
čokoláda
čokoláda v prášku
čočka jedlá
čočková mouka
čínská skořice
ďas mořský
řasy
řebříček obecný
ředkvička
řepkový olej
řepný cukr
řeřicha peruánská
řeřicha zahradní
římský kmín
římský salát
šalvěj
šampaňské víno
škeble
škrob
škrob z fazolí mungo
škrobový sirup
škvarky
šnek
špagety
špalda
špaldová mouka
špenát
špička obecná
šprot obecný
štikozubec argentinský
štikozubec gayův
štikozubec hlubokomořský
štikozubec kapský
štikozubec tichooceánský
štítník červený
šupinovka nameko
švestka
šípek
šťovík kyselý
šťáva z aronie
šťáva z červené řepy
ženšen
žitná mouka
žito
živočišný tuk
žloutek
žlutá paprika$names$),
    ('da', $names$aborre
abrikos
abrikoskerne
absint
afskallet jordnød
agavesaft
agavesirup
agurk
ahornsirup
aioli
alaskasej
alge
allehånde
almindelig hjulkrone
almindelig kantarel
almindelig mjødurt
almindelig røllike
almindelig syre
almindelig østershat
aloe vera
aloe vera-saft
amarantmel
amaretto
amerikansk hummer
ananas
ananasjuice
and
andefedt
andelever
animalsk fedt
animalsk løbe
anis
ansjos
appelsin
appelsinblomst
appelsinblomstvand
appelsinjuice
appelsinjuice med frugtkød
appelsinjuice uden frugtkød
arabicakaffe
arganolie
aroniasaft
artiskok
asparges
aspic
atlantisk makrel
aubergine
avocadoolie
avokado
babymajs
bacon
bagegær
bagepulver
baguette
balsamicoeddike
bambus
bambusskud
banan
basilikum
basmatiris
bearnaisesauce
bidronningeføde
birkes
black splendor-blomme
bladbede
bladgrøntsag
blomkål
blomkålsbuketter
blomme
blomsterhonning
blåbær
blåbærsaft
blåhvilling
blåmusling
blåskimmelost
blæksprutte
boghvede
boghvedeflager
boghvedemel
bok choi
bomuldsfrøolie
borlottibønne
bosc-pære
bouillon
bouillonpulver af okseben
boysenbær
brandy
brasen
bredbladet endivie
brie
brioche
brisling
broccoli
broccolibuket
broccolikarse
brombær
brune basmatiris
brune bønner
brune hørfrø
brune ris
brunt rørsukker
brystflæsk
brød
brødfrugt
bukkehorn
bukkehornsfrø
bulgur
burrerod
byg
bygmalt
bygmaltmel
bygmaltsirup
bælgfrugt
bær
bønne
bønnespirer
cashewnødder
cassia
cayennepeber
cedrat
champagne
chardonnay
cheddarost
cherrytomat
chiafrø
chiaolie
chili
chilimayonnaise
chilisauce
chipotle
chlorella
chokolade
chokoladepulver
chokoladestykker
cikorie
cikorierod
citron
citrongræs
citronmelisse
citronolie
citronsaft
citronskal
citronverbena
citrus
comté
conferencepære
cornichon
couscous
cremefraiche
crouton
daddel
danskvand
deaktiveret gær
dej
destilleret vand
dijonsennep
dild
dildeddike
dildfrø
druesukker
durumhvede
durumhvedemel
durumhvedesemulje
durumkerner
dybvandsreje
edamamebønner
edamer
eddike
eksotisk frugt
ekstra jomfruolivenolie
emmental
emmer
endivie
enebær
enkorn
estragon
estragoneddike
eureka-citron
farin
fedtfattig kakao
fedtfattigt kakaopulver
fennikel
fennikelfrø
fersken
ferskenpuré
ferskvandsfisk
feta
figen
filtreret vand
fisk
fiskeolie
fiskesauce
fjeldørred
fjerkræ
fjerkrækød
flame-vindrue
flormelis
flåede tomater
flæskesvær
fløde
flødeis
flødesauce
fond
fondant
foranderlig skælhat
formalede vaniljestænger
forstegte løg
forårsløg
frisk fløde
friske æg
friskost
frugt
frugtjuice
frugtpektin
frø
fugle-kirsebær
fuldkornsbyg
fuldkornsdurumhvede
fuldkornshavregryn
fuldkornshavremel
fuldkornshvede
fuldkornshvedekerner
fuldkornsmajsgryn
fuldkornsmel
fuldkornsris
fuldkornsrismel
fuldkornsrugmel
fuldkornsrugsurdej
fuldkornsspelt- og hvedekerner
fuldkornsspeltkerner
fåremælk
galiamelon
gedekød
gedemælk
gedeost
ghee
gin
glasering
glaskål
glasnudler
gluten
gojibær
gouda-ost
grahamsmel
grana padano
granatæble
granatæblekerner
granatæblesaft
grapefrugt
grapefrugtsaft
grenache
grillet aubergine
groft jordnøddesmør
groftmalet fuldkornshvedemel
groftmalet fuldkornsrugmel
groftmalet majs
græskar
græskarkerne
græskarkerneolie
grøn chili
grøn jalapeño
grøn mynte
grøn peber
grøn te
grøn vindrue
grønkål
grønne bønner
grønne oliven
grønne ærter
grøntsag
grøntsagsbouillon
grøntsagsjuice
guarana
guavabær
gul majs
gulerod
gulerodsjuice
gulerodspulver
gult majsmel
gurkemeje
gåsefedt
gær
habanerochili
hakkede tomater
hakket oksekød
halkidikioliven
halloumi
hass-avokado
hasselnød
hasselnøddeolie
hasselnøddepuré
havarti
havbars
have-karse
have-morgenfrue
havechampignon
havkat
havre
havredrik
havregryn
havreklid
havremel
havsalat
havsalt
havtaske
havtorn
havål
hayward-kiwifrugt
hedvin
hel kardemomme
hele hindbær
hele æg
hellefisk
helleflynder
herbes de provence
hestebønne
hestekød
hestereje
hibiskusblomst
hindbær
hirse
hjort
hjortekød
hoki
honning
honning fra new zealand
humle
hummer
hummus
husholdningssalt
hvede
hvedefuldkornsmel
hvedegluten
hvedeklid
hvedeknækbrød
hvedemaltmel
hvedemel
hvedesirup
hvedestivelse
hvedesurdej
hvedesurdejspulver
hvid balsamicoeddike
hvid chokolade
hvid fisk
hvid majs
hvid peber
hvid rom
hvid sovs
hvide basmatiris
hvide bønner
hvide ris
hvidkål
hvidløg
hvidløgspulver
hvidløgspuré
hvidløgsskud
hvidt majsmel
hvidt rørsukker
hvidt rørsukker fra brasilien
hvidt sukker
hvidvin
hvidvin fra frankrig
hvidvinseddike
hvilling
hyben
hyld
hyldbærsirup
hyldeblomst
hyldebær
høns
hønsekødsbouillon
hørfrø
hørfrøolie
icebergsalat
idared rødt æble
idared æble
ingefær
is
jalapeño chili
jodberiget havsalt
jodberiget salt
johannesbrødkernemel
johannesbrødmel
jomfru sesamolie
jomfruhummer
jomfruolivenolie
jordbær
jordnød
jordnød med skal
jordnøddemel
jordnøddeolie
jordnøddepasta
jordnøddesmør
jordskok
judasøre
julesalat
kaffe
kaffefløde
kage
kakao
kakaobønne
kakaomasse
kakaonibs
kakaopulver
kakaosmør
kakifrugt
kalkun
kalkunbryst
kalkunkød
kalvekød
kamaboko
kamille
kamilleblomst
kandissukker
kanel
kanelpulver
kanin
kaninkød
kantalupmelon
kapers
karambole
karamelliserede pekannødder
karamelliseret sukker
karamelliseret sukkersirup
karamelsukkersirup
kardemomme
kardon
karl johan-svamp
karry
karrypasta
karrysovs
kartoffel
kartoffelflager
kartoffelmos
kartoffelstivelse
kasjufrugt
kassava
kastanje
katsuobushi
kefir
ketchup
khorasanhvede
kiks
kikært
kikærtemel
kildevand
kinakål
kirsebær
kiwifrugt
klementin
klæberis
knoldselleri
knude
knurhaner
knækbrød
kogt æg
kokosfedt
kokosmælk
kokosnød
kokosolie
kokossukker
kokosvand
kommen
kommenfrø
komælk
koreansk porre
korend
koriander
korianderblad
korianderfrø
korianderpasta
korn
kornblomst
kornmel
kortkornede ris
krabbe
kruset endivie
krydderi
krydderimix
kryddernellike
krydderurter og krydderier
kuller
kumquat
kvark
kvæde
kylling
kyllingebouillon
kyllingebryst
kyllingebrystfilet
kyllingefedt
kyllingefilet
kål
kålroe
kærnemælk
kød
kødsauce
kørvel
lakrids
lakridsrod
laks
lakseolie
lam
lammekød
lammetarm
lancet-vejbred
langkornede ris
lasagne
laurbær
lavendel
lavendelblomst
letmælk
likør
limabønne
lime
limeblad
limesaft
limonade
limoncello
linguine
linser
litchi
lodde
loppefrø
loppefrøskaller
lupin
lys sirup
læge-jernurt
løg
løgpulver
løvstikke
løvstikkerod
maasdammer
macadamianød
madeira
majroe
majs
majsflager
majskerner
majsmel
majsolie
majssirup
majsstivelse
makrel
makrelfilet
malet ristet jordnød
malt
maltet mel
mandarin
mandarinskaller
mandel
mango
manukahonning
manzanillaoliven
marcipan
marengs
margarine
marinade
marsala
mascarpone
matcha
mate
mayonnaise
mejeriprodukter
mel
melasse
mellemkornede hvide ris
mellemkornede ris
melon
merian
middelhavssalt
mikrobiel osteløbe
mirabelblomme
mirin
miso
morkel
most
mousserende vin
mozzarella
multebær
mungbønne
mungbønnespirer
muscovadosukker
muskat
muskatblomme
muskatnød
mynte
mælk
mælkebøtte
mælkechokolade
mælkechokoladestykker
mælkefedt
mælkepulver
mørdej
mørk chokolade
mørk rom
mørk sirup
müsli
nachos
nashipære
nektarin
neufchâtel
nilaborre
nori
nougat
nudler
nudler af søde kartofler
nælde
nød
oksefedt
oksekød
olie
oliven
olivenolie
orangeskal
oregano
ost
osteløbe
ostepulver
ottearmet blæksprutte
palmefedt
palmeolie
palmesukker
pandekage
papaja
paprika
paranødder
parmesan
passionsfrugt
pasta
pasteuriseret appelsinjuice
pasteuriseret citronsaft
pastinak
peber
peberfrugt
peberkorn
pebermynte
pebermynteolie
peberrod
peberrodsolie
pecorino romano
pekannødder
penne
peperoni
perlebyg
persille
persillerod
pesto
pinjekerner
pinot noir
piskefløde
pistacienød
pita
pizzadej
pomelo
pomerans
porre
portvin
pralbønne
prime seedless-vindrue
puffede ris
pukkellaks
pulverkaffe
purløg
puré
pære
pærejuice
pærer i terninger
pølseskind
quinoa
rabarber
rabarberjuice
radicchio
radise
ramsløg
raps
rapsolie
rasp
ravioli
regnbueørred
reje
remoulade
ren ahornsirup
rensdyr
revet emmentalerost
ricotta
ris
risklid
rismel
risnudler
rissirup
risstivelse
rissurdej
rissurdejspulver
ristet jordnød
rodfrugt
roesukker
rom
romainesalat
romerkamille
rooibos
roquefort
rosenkål
rosenvand
rosin
rosmarin
rosépeber
rosévin
rucola
rug
rugbrødsrasp
rugflager
rugkerner
rugklid
rugkorn
rugmel
rugsurdej
rugsurdejspulver
rybs
rybsolie
råsukker
råt rørsukker
rød blomme
rød chili
rød karrypasta
rød peberfrugt
rød spidskål
rød vindrue
rødbede
rødbedepulver
røde bær
røde kidneybønner
rødfisk
rødkål
rødløg
rødspætte
rødt æble
rødvin
rødvin fra frankrig
rødvinseddike
røget regnbueørred
rønnebær
rørsukker
rørsukkersirup
saflor
sago
salami
salat
salatløg
salfedt
salolie
saltet smør
saltlage
salvie
sar
sardin
sauce espagnole
sauerkraut
savojkål
seitan
sej
selleri
sellerifrø
semulje
sennep
sennepsfrø
sennepspulver
sepiablæksprutte
sesam
sesamfrø
sesamolie
sesamolie af ristede sesamfrø
sheaolie
sheasmør
sherry
sichuanpeber
sigtet rugmel
sild
sildefileter
sirup
skaldyr
skalle
skalotteløg
skinke
skorzonerrod
skovjordbær
skummetmælk
skummetmælkspulver
smetana
smuttede mandler
småkagedej
småkagedej med mælkechokolade
smør
smørfedt
snegl
soja
sojabønne
sojamel
sojamælk
sojaolie
sojasovs
solbær
solsikke
solsikkefedt
solsikkekerner
solsikkeolie
sort kikært
sort og hvid peber
sort peber
sort te
sorte bønner
sorte oliven
sovs
spaghetti
spansk ekstra jomfruolivenolie
spelt
speltflager
speltsurdej
speltsurdejspulver
spidskommen
spidskommenfrø
spidskål
spinat
spiret byg
spirulina
spiselige svampe
squash
starlight-vindrue
stegeolie
stenfri rød vindrue
stenfri vindrue
stikkelsbær
stillehavsøsters
stivelse
stivelsesholdig rodfrugt
stjerneanis
stor kammusling
store æg
storfrugtet tranebær
stribet bars
stærk jalapeño
stødt ingefær
sukker
sukkerknald
sukkerroe
sukkerrør
sukkerrørssaft
sukkersirup
sukkerært
sukret kondenseret mælk
sukret kondenseret skummetmælk
sultana
sumak
surbær
surdej
surdejskultur
surdejspulver
surimi
svensk kartoffel
sveske
svin
svinefedt
svinegelatine
svinekam
svinekød
svinelever
svinemørbrad
sværdfisk
sydesalt
syltet agurk
syltet løg
syrnet fløde
sød kartoffel
sødmælk
sødmælkspulver
søl
søtunge
tagliatelle
tahini
taleggio
tamarind
tandbrasen
tang
tangkaviar
tapioca
tapiocamel
te
tequila
thai chili
tilsiter
timian
timianhonning
tofu
tomat
tomatjuice
tomatpuré
tomatsauce
torsk
tranebær
trompetsvamp
trøffel
tunfisk
tykmælk
tykskulpet brøndkarse
tyttebær
tyttebærsyltetøj
tør hvidvin
tørgær
tørret abrikos
tørret citronsaft
tørret hvidløg
tørret kokos
udblødte kikærter
ufiltreret æblejuice
uraffineret havsalt
uraffineret salt
urt
vaffel
valle
vallepulver
valnød
vand
vandkastanje
vandmelon
vanilje
vaniljeis
vaniljekorn
vaniljestang
vaniljesukker
vegetabilsk fedt
vegetabilsk margarine
vegetabilsk olie
vegetabilsk osteløbe
vellugtende kamille
velsmagende mælkehat
vermouth
verna-citron
vildt blåbær
vin
vinaigrette
vindrue
vindruekerneolie
vineddike
västerbottensost
vårsalat
wakametang
wasabi
worcestershire sauce
yoghurt
zinfandel
zittauerløg
æble
æblecidereddike
æblemos
æblemost
æblevin
æg
æggeblomme
æggeblommepulver
æggehvide
æggekage
æggepulver
ært
ærtestivelse
øl
østers$names$),
    ('de', $names$ackerbohne
adzukibohne
agavensaft
agavensirup
ahornsirup
aioli
alaska-seelachs
alge
aloe vera
amarantmehl
amaretto
amerikanischer hummer
ananas
ananassaft
ananassirup
anissamen
apfel
apfelmost
apfelmus
apfelsaft
apfelweinessig
aprikose
aprikosenkern
aprikosenpüree
arabica-kaffee
arganöl
argentinischer seehecht
aronia
artischocke
atlantische makrele
atlantischer hering
atlantischer kabeljau
atlantischer lachs
aubergine
augenbohne
augenbohnen
austern
austern-seitling
avocado
avocadoöl
backhefe
backpulver
baguette
baiser
balsamessig
bambus
bambussprossen
bananen
basilikum
basmatireis
baumwollsaatöl
beaufort
beere
bier
bierhefe
bird's eye chili
birne
birnensaft
bitterorange
bitterschokolade
blattgemüse
blauer seehecht
blauer wittling
blauschimmelkäse
blumenkohl
bockshornklee
bockshornkleesamen
bohnen
bohnenkraut
borlottibohnen
borretsch
boscs flaschenbirne
boysenbeere
brachse
branntweinessig
brauner leinsamen
brauner reis
brauner rohrzucker
brauner zucker
brennnessel
brie
brioche
brokkoli
brombeeren
brot
brotfrucht
brunnenkresse
brühe
buchweizen
buchweizenflocken
buchweizengrütze
buchweizenmehl
buckellachs
bulgur
butter
buttermilch
butternusskürbis
butterpilze
butterreinfett
butterschmalz
bärlauch
béchamelsauce
büffelmilch
cabernet sauvignon
cantaloupe-melone
cardy
carignan
cashewkerne
cashewäpfel
cayennepfeffer
champagner
champignons
chardonnay
cheddar
chiasamen
chiaöl
chicorée
chilisauce
chinakohl
chipotle
chlorella
chorizo
cinsault
clementine
comté
conference-birne
couscous
croûton
crème fraîche
crêpe
curry
currypaste
currypulver
dattel
dattelcherrytomaten
destilliertes wasser
dickmilch
dijon-senf
dill
dinkel
dinkelmehl
dinkelvollkornmehl
dunkelstreifiger scheidling
dunkler rum
durian
echte kamille
echter bonito
echter pfifferling
echtes mädesüß
edamer
edel-pflaume
edel-reizker
ei
eigelb
eigelbpulver
eiklar
einkorn
eipulver
eis
eisbergsalat
eisenkraut
emmentaler
emmer
endivie
ente
enteneier
entenfett
entenleber
erbse
erbsenmehl
erbsenstärke
erdbeere
erdbeerpüree
erdbeersaft
erdnuss
erdnussbutter
erdnussmehl
erdnusspaste
erdnussöl
essig
estragon
europäische sardelle
europäische sprotte
europäischer hummer
europäischer wolfsbarsch
feigen
feldsalat
felsenbarsch
fenchel
fenchelsamen
feta-käse
fettarmer kakao
fettarmes kakaopulver
feuerbohne
fisch
fischsauce
fischöl
flachs
fleisch
fleischklößchen
fleur de sel
flunder
flussbarsch
flüssigrauch
fondant
forellen
franzosendorsch
frische eier
frischkäse
fruchtpektin
fruchtsaft
früchte
frühlingszwiebel
galgant
garnacha
garnele
gartenkresse
gefiltertes wasser
geflügel
geflügelfleisch
gehackte tomaten
gekeimte gerste
gekochte eier
gelbe paprika
gelber mais
gelbflossenthunfisch
gelbstriemenbrasse
gelée royale
gemahlener ingwer
gemeine miesmuschel
gemeine schafgarbe
gemeines stockschwämmchen
gemischte gewürze
gemälztes weizenmehl
gemüse
gemüsebouillon
gemüsepaprika
gemüsesaft
gerste
gerstenflocken
gerstenmalz
gerstenmalzmehl
gerstenmalzsirup
gerstenmehl
gerstenvollkornmehl
geröstete erdnüsse
gesalzene butter
gestreifter seewolf
getreide
getreideflocken
getreidemehl
getrocknete kokosnuss
getrocknete äpfel
getrockneter knoblauch
gewöhnlicher krake
gewöhnlicher tintenfisch
gewürz
gewürze
gezuckerte kondensmagermilch
gezuckerte kondensmilch
ghee
gin
glasur
glatte endivie
gluten
gojibeeren
goldbutt
goldlachs
gorgonzola
gouda
grana padano käse
granatapfel
grapefruit
grapefruitsaft
greyerzer
grieß
große pilgermuschel
großfrüchtige moosbeere
grüne bohne
grüne chili
grüne erbsen
grüne linsen
grüne minze
grüne oliven
grüne peperoni
grüner pfeffer
grüner tee
grünkohl
guarana
guaven
gurke
hafer
hafer-vollkornmehl
haferdrink
haferflocken
haferkleie
hafermehl
hagebutte
halloumi
hartkäse
hartweizen
hartweizengrieß
hartweizenmehl
haselnuss
haselnussmus
hasenfleisch
hass-avocado
havarti
hechtdorsch
hefe
hefepulver
heidelbeeren
hering
herzmuscheln
himalayasalz
himbeeren
himbeersaft
hirschfleisch
hirse
hokkaidokürbis
holunder
holunderblüte
holundersaft
honig
honigmelone
hopfen
hummer
hummus
hähnchenbrust
hähnchenbrustfilet
hähnchenfett
hähnchenhaut
hühnchen
hühnerbrühe
hühnerei
hühnerfilet
hülsenfrucht
hüttenkäse
ingwer
jalapeño-chilis
jamaikapfeffer
japanisches stockschwämmchen
jodiertes meersalz
jodsalz
joghurt
johannisbrotkernmehl
judasohrenpilze
kabeljau
kaffee
kai-lan
kaisergranat
kakao
kakaobohne
kakaobutter
kakaomasse
kakaopulver
kaki
kalbsfleisch
kalmare
kaltgepresstes sonnenblumenöl
kamille
kammmuscheln
kamut
kanada-crevetten
kaninchen
kap-seehecht
kapern
karambole
karamellsauce
karamellsirup
karamellzucker
karamellzuckersirup
kardamom
karkadeblüten
karotten
karottensaft
kartoffel
kartoffelflocken
kartoffelpüree
kartoffelstärke
kastanie
katsuobushi
kefen
kefir
kekse
kerbel
ketalachs
ketchup
kichererbse
kichererbsenmehl
kirsche
kirschpaprika
kirschpüree
kirschtomaten
kirschwasser
kiwi
klebreis
kleine pilgermuschel
klettenwurzel
knackerbse
knoblauch
knoblauchpulver
knoblauchpüree
knollensellerie
knurrhähne
kohl
kokosblütenzucker
kokosfett
kokosflocken
kokosnuss
kokosnusscreme
kokosnussmilch
kokosnusswasser
kokosnussöl
kombu
kondensmilch
koriander
korianderblätter
koriandersamen
korinthische rosinen
kornblume
koscheres salz
krabbe
krake
krauser salat
krebs
kreuzkümmel
krokant
kräuter und gewürze
kuchen
kuhmilch
kumquat
kurkuma
käse
käse aus kuhmilch
köhler
körnchen-röhrling
kümmel
kümmelkörner
kümmelsamen
kürbis
kürbiskern
kürbiskernöl
lab
lachs
lachsöl
lakritz
lamm
lammfleisch
langkornreis
langusten
lappentang
lasagne
lattich
lauch
lavendel
lebkuchen
leinsamen
leinöl
liebstöckel
likör
likörwein
limabohne
limette
limettensaft
limonade
linguine
linse
litschi
lodde
lorbeer
lupinensamen
löslicher kaffee
löwenzahn
maasdamer
macadamianuss
macis
madeira
magermilch
magermilchpulver
mais
maisflakes
maisgrieß
maiskeimöl
maiskörner
maismehl
maissirup
maisstärke
majoran
makrele
makrelenfilet
makrut-limette
malvasier
malz
malzessig
mandarine
mandarinenschale
mandel
mandelmus
mango
mangold
mangopüree
maniok
maraschino
margarine
marinade
marzipan
mascarpone
mate
mayonnaise
meeraal
meerbrassen
meerrettich
meersalat
meersalz
mehl
melasse
melone
merlot
mikrobielles lab
milch
milcherzeugnisse
milchfett
milchpulver
milchschokolade
minze
mirabelle
mirepoix
mirin
miso
mittelmeer-miesmuschel
mohnsamen
molke
molkenpulver
moltebeere
monterey jack
moosbeeren
morcheln
most
mozzarella
mungbohne
mungobohnenkeime
muscat d'alexandrie
muscheln
muscovado-zucker
muskat
muskatnuss
müesli
münsterkäse
nachos
natives olivenöl
natives olivenöl extra
natives sesamöl
neapolitaner-waffeln
nektarine
nelke
nelken-schwindling
nigari
nilbarsch
nordseegarnele
nori
nougat
nudel
nährhefe
nüsse
okara
oliven
olivenöl
omelett
orange
orangenblüten
orangenblütenwasser
orangenfruchtfleisch
orangensaft
orangenschale
oregano
pak choi
palmenzucker
palmfett
palmherzen
palmöl
paniermehl
papaya
paprika
paprika piquillo
paranuss
parmesan
passionsfrucht
pasteurisierte magermilch
pastinake
pazifische felsenauster
pazifischer kabeljau
pazifischer seehecht
pecorino
pekannuss
penne
peperoni
pepperoni
perlgerste
pesto
petermännchen
petersilie
petersilienwurzel
pfeffer
pfefferminze
pfefferminzöl
pferdefleisch
pfirsich
pfirsichpüree
pflanzenöle
pflanzliche fette
pflanzliche margarine
pflaume
pilz
pinienkerne
pinot noir
pistazien
pita
plattpfirsich
pomelo
portwein
pouletfleisch
preiselbeere
preiselbeermarmelade
primitivo
provence-kräuter
provolone
psyllium
puderzucker
puffreis
putenfilet
püree
quappe
quark
quellwasser
quinoa
quitte
rahm
rahmsauce
randensaft
raps
rapsöl
ravioli
red leicester
regenbogenforelle
reis
reisessig
reiskleie
reismehl
reissirup
reisstärke
reisvollkornmehl
reisöl
remoulade
rettich
rhabarber
ricotta
riesen-kürbis
riesenkalmar
riesentigergarnele
rind
rinderbrühe
rinderfett
rindergelatine
rindfleisch
ringelblume
robusta-kaffee
roggen
roggenflocken
roggenkleie
roggenmalz
roggenmehl
roggensauerteig
roggenvollkornmehl
rohrohrzucker
rohrzucker
rohrzuckermelasse
rollgerste
romanesco
rooibos
roquefort
rosa pfeffer
rosenkohl
rosenwasser
rosine
rosmarin
roséwein
rot fermentierter reis
rotauge
rote bete
rote bohnen
rote johannisbeere
rote linsen
rote paprika
rote traube
rote zwiebel
roter amerikanischer sumpfkrebs
roter chicorée
roter chili
roter knurrhahn
roter lachs
roter reis
rotkohl
rotwein
rotweinessig
rucola
römersalat
römische kamille
rübe
rüben
rübenzucker
rübsamen
safflor
saft
sago
salami
salat
salbei
salzwasserfische
salöl
sanddorn
sardellen
sardine
satsuma
sauce
sauce bolognese
sauce béarnaise
sauerampfer
sauerkirsche
sauerkraut
sauermilchprodukte
sauerteig
saure sahne
sauternes
schabzigerklee
schaffleisch
schafskäse
schafsmilch
schalentier
schalotte
schaumwein
schellfisch
schinken
schlafbeere
schlagsahne
schmalz
schmetten
schnecke
schnittlauch
schokolade
schokoladenpulver
schokoladenstücke
schwarte
schwarze bohnen
schwarze johannisbeere
schwarze karotte
schwarze oliven
schwarze trüffel
schwarzer heilbutt
schwarzer kardamom
schwarzer karottensaft
schwarzer pfeffer
schwarzer reis
schwarzkümmel
schwarztee
schwarzwurzeln
schwein
schweinebauch
schweinefett
schweinefilet
schweinefleisch
schweinegelatine
schweinekamm
schweineleber
schweinelende
schwertfisch
schälerbsen
seesaibling
seetang
seeteufel
seezunge
seitan
sellerie
selleriesamen
senf
senfpulver
senfsaaten
sepien
sesam
sesampaste
sesamsamen
sesamöl
sheabutter
sherry
shiitake
silberohr
sirup
skorpionfische
soja
sojabohne
sojamehl
sojamilch
sojasauce
sojaöl
sole
sommer-trüffel
sonnenblumenfett
sonnenblumenkerne
sonnenblumenöl
spaghetti
spanische sauce
spargel
speck
speise-morchel
speiseeis
speisesalz
spekulatius
spinat
spirulina
spitzwegerich
stachelbeere
steinpilze
steinsalz
sternanis
streifenbrasse
stärke
sultana
sulz
sumach
surimi
süßkartoffel
süßmais
süßmolke
süßmolkepulver
süßsaure sauce
süßwasserfisch
tafelwasser
tagliatelle
tahina
tamarinde
tang
tapioka
tapiokamehl
taro
taschenkrebs
tee
teig
teigwaren
teilentrahmte milch
tequila
teufelsdreck
thunfisch
thymian
tiefenrotbarsch
tierfett
tierisches lab
tilsiter
tofu
tomate
tomatenfleisch
tomatenmark
tomatensaft
tomatensauce
tomatenwürfel
topinambur
totentrompete
traube
traubenkernöl
traubenmost
traubensaft
traubenzucker
tresterbrand
trockenpflaume
trutenfleisch
truthahn
trüffel
unraffinierter zucker
unraffiniertes meersalz
vanille
vanille-eis
vanilleschoten
vanillezucker
venusmuscheln
vinaigrette
vogel-kirsche
vogelbeeren
vollei
vollkorn-haferflocken
vollkorn-hartweizengrieß
vollkorn-weizenflocken
vollkorngerste
vollkornhafer
vollkornmehl
vollkornweizen
vollkornweizenmehl
vollmilch
vollmilchpulver
vorgebratene zwiebeln
västerbotten-käse
wacholder
wacholderbeere
wachskürbis
wachteleier
waffel
wakame
wald-erdbeere
walnuss
walnussöl
wasabi
wasser
wasserkastanien
wassermelone
wein
weinbrand
weinessig
weinroter kiefern-reizker
weizen
weizenflocken
weizengluten
weizengrieß
weizenkeime
weizenkleie
weizenmalz
weizenmehl
weizensauerteig
weizenstärke
weizenvollkornschrot
weiße bohnen
weiße schokolade
weiße trüffel
weißer mais
weißer pfeffer
weißer reis
weißer thunfisch
weißer zucker
weißfisch
weißkohl
weißwein
weißweinessig
wermut
wildreis
williamsbirnen
winterzwiebel
wirsing
wittling
worcestershire sauce
wurzelgemüse
würzmittel
zahnbrasse
zideressig
ziegenfleisch
ziegenkäse
ziegenmilch
zimt
zimtkassie
zimtpulver
zitronatzitrone
zitrone
zitronengras
zitronenmelisse
zitronenpulver
zitronensaft
zitronenschalen
zitronenöl
zitrusfrucht
zucchini
zucker
zuckerrohr
zuckerrübe
zuckersirup
zwiebel
zwiebelpulver
öl
ölrübsenöl$names$),
    ('el', $names$limoncello
άλμη
άμυλο
άμυλο αραβοσίτου
άμυλο μπιζελιού
άμυλο πατάτας
άμυλο σιταριού
άνηθος
άρκευθος
άσπρη ζάχαρη
έλαιο καρύδας
έλαιο σολομού
έμενταλ
ένταμ
αβοκάντο
αβραμίδα
αγγούρι
αγελαδινό γάλα
αγκινάρα
αγριοαγκινάρα
ακατέργαστη ζάχαρη ζαχαροκάλαμου
ακτινίδιο
αλάτι
αλάτι ιμαλαΐων
αλάτι κοσέρ
αλεύρι
αλεύρι από σκληρό σιτάρι
αλεύρι βρώμης
αλεύρι βύνης κριθαριού
αλεύρι δημητριακών
αλεύρι καλαμποκιού
αλεύρι ρυζιού
αλεύρι σίκαλης
αλεύρι σίκαλης ολικής άλεσης
αλεύρι σίτου
αλεύρι σίτου ολικής άλεσης
αλεύρι φαγόπυρου
αμερικανικός αστακός
αμπελοφάσουλο
αμυγδαλόπαστα
αμύγδαλο
ανανάς
αντίδι
αντίδι κατσαρό
αντίδι πλατύφυλλο
αντζούγιες
απεσταγμένο νερό
αποβουτυρωμένο γάλα
αποβουτυρωμένο γάλα σε σκόνη
αποβουτυρωμένο κακάο σε σκόνη
αποξηραμένο δαμάσκηνο
αποφλοιωμένο κριθάρι
αραβοσιτέλαιο
αραβόσιτος
αρακάς
αραχίδες
αρκτοσαλβελίνος
αρνί
αρώνια
ασπράδι αυγού
αστακός
αυγό
αυγό σε σκόνη
αφρώδης οίνος
αχιβάδα
αχλάδι
αψέντι
βάφλα
βαλσαμικό ξύδι
βαμβακέλαιο
βανίλια
βασιλικός
βασιλικός πολτός
βερίκοκο
βερμούτ
βινεγκρέτ
βλαστάρι μπαμπού
βουτυρόγαλα
βούτυρο
βούτυρο κακάου
βούτυρο καριτέ
βούτυρο τηγμένο
βρώμη
βρώμη ολικής άλεσης
βυνοποιημένο κριθάρι
βωλίτης ο εδώδιμος
βύνη
βύνη σίκαλης
βύσσινο
γάλα
γάλα εβαπορέ
γάλα καρύδας
γάλα πλήρες σε σκόνη
γάλα σε σκόνη
γάλα σόγιας
γαλοπούλα
γαρίδες
γαρίφαλο
γιαούρτι
γιαούρτι στραγγιστό
γκοργκοντζόλα
γκουαράνα
γκούντα
γκράνα παντάνο
γκρέιπφρουτ
γκρουγιέρ
γκότζι μπέρυ
γλουτένη
γλουτένη σίτου
γλυκιά μέντα
γλυκομπίζελα
γλυκοπατάτα
γλυκόριζα
γογγυλοκράμβη
γουάβα
γουασάμπι
γόπα
δίκοκκο σιτάρι
δαμάσκηνο
δενδρολίβανο
δημητριακά ολικής άλεσης
δημητριακό
δράκαινα
δυόσμος
ελαιοκράμβη
ελαιόλαδο
ελιά
ελιά καλαμών
ενισχυμένο κρασί
εξαιρετικό παρθένο ελαιόλαδο
εσαλότ
εστραγκόν
ζάχαρη
ζάχαρη άχνη
ζάχαρη από ζαχαροκάλαμο
ζάχαρη καρύδας
ζάχαρη φοίνικα
ζαχαροκάλαμο
ζαχαρούχο συμπυκνωμένο γάλα
ζαχαρότευτλο
ζυμάρι
ζυμαρικό
ζωική πυτιά
ζωμός
ηλιέλαιο
ηλιόσπορος
ημιαποβουτυρωμένο γάλα
θαλασσινό αλάτι
θράψαλο ειρηνικού
θυμάρι
ιπποφαές
ιριδίζουσα πέστροφα
ιωδιούχο αλάτι
κάβουρας
κάρδαμο
κάρυ
κάσιους
κάστανο
κέικ
κέτσαπ
κίτρο
κακάο
κακαόμαζα
κακουλέ
καλέντουλα
καλαμάρι
καμαμπέρ
καμπερνέ σοβινιόν
κανέλα
κανέλα κεϋλάνης
κανθαρέλλα
καραβίδα
καραμπόλα
καρπούζι
καρπός της αγριοτριανταφυλλιάς
καρυδέλαιο
καρότο
καρύδα
καρύδι
καρύδια βραζιλίας
καρύδια μακαντάμια
καρύδια πεκάν
καρύκευμα
κασάβα
κασσία
καστανή ζάχαρη
κατσικίσιο γάλα
κατσικίσιο κρέας
κατσικίσιο τυρί
καφές
κεράσι
κεφίρ
κεφτές
κεχρί
κινέζικο λάχανο
κινέζικο νεροκάστανο
κινόα
κιουμέλ
κιρς
κιτρινόπτερος τόνος
κολοκάσι
κολοκυθάκι
κολοκύθα
κορινθιακή μαύρη σταφίδα
κοτόπουλο
κουάρκ
κουκιά
κουκουνάρι
κουμαρίτες
κουμκουάτ
κουνέλι
κουρκουμάς
κουσκούς
κράνμπερι
κρέας αλόγου
κρέμα γάλακτος
κρέπα
κραμβέλαιο
κρασί
κρασί μαρσάλα
κρεμμύδι
κρεμμύδι σε σκόνη
κριθάρι
κρουτόν
κρόκος αυγού
κυδώνι
κόκκινα φραγκοστάφυλα
κόκκινη πιπεριά
κόκκινο κρασί
κόκκινο λάχανο
κόκκινο ρύζι cargo
κόλιανδρος
κόνμπου
κύμινο
λάδι
λάδι από αβοκάντο
λάδι από πίτουρο ρυζιού
λάδι φουντουκιού
λάπαθο
λάχανο
λάχανο μιλάνου
λίπος καρύδας
λίπος κότας
λίπος φοίνικα
λαβράκι
λαρδί
λασάνια
λαχανάκι βρυξελλών
λαχανίδα
λαχανικό
λεβάντα
λεμονάδα
λεμονοπίπερο
λεμόνι
λευκή σοκολάτα
λευκό βαλσαμικό ξύδι
λευκό κρασί
λευκό μανιτάρι
λευκό πιπέρι
λευκό ρύζι
λευκό ψάρι
λικέρ
λινέλαιο
λιναρόσπορος
λινγκουίνι
λιπαρά γάλακτος
λιτσί
λουΐζα
λούπινο
λυκίσκος
λυκοτρίβολο
λωτός
μάκα
μάνγκο
μάραθος
μάτσα
μέλι
μέντα
μέντα η πεπερώδης
μήλο
μίσο
μαγιά
μαγιά αρτοποιίας
μαγιονέζα
μακρυπτέρυγος τόνος
μαλβαζία
μανιτάρι
μανταρίνι
μαντολάτο
μαρέγκα
μαρακούγια
μαρασκίνο
μαργαρίνη
μαρούλι ρομάνα
μασκαρπόνε
ματέ
ματζουράνα
μαυρομάτικο φασόλι
μαυροσούσαμο
μαϊντανός
μαύρη σοκολάτα
μαύρο κάρδαμο
μαύρο πιπέρι
μαύρο τσάι
μελάσα
μελισσόχορτο
μελιτζάνα
μερλό
μηλίτης
μηλόξιδο
μικροβιακή πυτιά
μιρίν
μιρεπουά
μονόκοκκο σιτάρι
μορχέλα
μοσχάρι
μοσχιός
μοσχοκάρυδο
μοσχολέμονο
μοτσαρέλα
μουγγρί
μουσκοβάντο
μουστάρδα
μούρο
μούστος
μπέικινγκ πάουντερ
μπέικον
μπακαλιάρος
μπακαλιάρος του ατλαντικού
μπανάνα
μπαχάρι
μπαχαρικό
μπεαρνέζ
μπεσαμέλ
μπισκότο
μπιφτέκι
μπλε τυρί
μποκ τσόι
μπουράντζο
μπράντυ
μπρι
μπρόκολο
μπρόκολο ρομανέσκο
μπύρα
μύρτιλο
νάτσος
νεκταρίνι
νεράντζι
νεροκάρδαμο
νερό
νερό καρύδας
νιφάδες βρώμης
νιφάδες πατάτας
νιφάδες σίτου
νουντλ
νταούκι
ντομάτα
ντομάτα σε κύβους
ντομάτα σε σκόνη
ντοματίνια
νόρι
ξίδι
ξηρή μαγιά
ξηροί καρποί
ξινή κρέμα
ξινισμένο γάλα
ξινό λάχανο
ξιφίας
ξύδι από κρασί
ξύδι από μήλο
ξύδι ρυζιού
ξύσμα λεμονιού
οίνος της μαδέρας
οκάρα
ομελέτα
ορός γάλακτος σε σκόνη
οσό-ιρατί
πάγος
πάπρικα
πέννες
πέρκα
πέστο
πέστροφα
πίτα
πίτουρο ρυζιού
πίτουρο σίκαλης
πίτουρο σταριού
παγωτό
πανακότα
παρθένο λάδι σουσαμιού
παρμεζάνα
πασατέμπος
παστινάκη
πατάτα
πεκορίνο
πεπερόνι
πεπόνι
πεπόνι κανταλούπε
πεσκανδρίτσα
πηχτή
πιεστή μαγιά
πιμιέντο
πινό νουάρ
πιπέρι
πιπέρι καγιέν
πιπεριά
πιπερόριζα
πλιγούρι
πορτοκάλι
πουλερικά
πουρές
πουρές πατάτας
πουρές τομάτας
πράσινες ελιές χαλκιδικής
πράσινο τσάι
πράσο
πρασουλίδα
προβολόνε
προζύμι
προζύμι σίτου
προσφυγάκι
πρόβειο γάλα
πρόβειο τυρί
πτι-μπερ
πυρηνέλαιο
πυτιά
πόλοκ
πόρτο
ρέβα
ρέγγα
ρίγανη
ραβέντι
ραβιόλια
ρεβίθι
ρεβυθάλευρο
ρεπάνι
ριζώδες λαχανικό
ρικότα
ροβίτσα
ροδάκινο
ροδόνερο
ρόδι
ρόκα
ρύζι
ρύζι μπασμάτι
σάλτσα
σάλτσα worcestershire
σάλτσα εσπανιόλ
σάλτσα μπολονέζ
σάλτσα σόγιας
σάλτσα τομάτας
σέλινο
σέσκουλο
σίκαλη
σίτος ολικής αλέσεως
σαλάμι
σαλιγκάρι
σαμπάνια
σαμπούκος
σαρδέλα
σαρντονέ
σελινόριζα
σεμιλιόν
σησαμέλαιο
σιμιγδάλι
σιμιγδάλι αλέσεως σκληρού σιταριού
σιμιγδάλι αραβοσίτου
σιμιγδάλι σίτου
σιμιγδάλι σκληρού σιταριού
σιναπόσπορος
σιρά
σιρόπι
σιρόπι καλαμποκιού
σιτάρι
σιτηρό kamut
σκάμπι
σκαθάρι
σκαντζίκι
σκληρό σιτάρι
σκουμπρί
σκόνη κακάο
σκόρδο
σκόρδο σε σκόνη
σογιάλευρο
σογιέλαιο
σοκολάτα
σοκολάτα γάλακτος
σολομός
σολομός του ατλαντικού
σουλτανίνα
σουμάκι
σουπιά
σουρίμι
σουσάμι
σπαγγέτι
σπανάκι
σπαράγγι
σπιρουλίνα
σπόροι κόλιανδρου
σπόροι κύμινου
σπόροι παπαρούνας
σπόροι σησαμιού
σπόρος τριγωνέλλας
σταφίδα
σταφύλι
στιγμιαίος καφές
στρείδι
συναγρίδα
σόγια
σόδα
σύκο
τίλσιτ
ταλιατέλες
ταμάρινδος
ταπιόκα
ταράξακο
ταχίνι
τεκίλα
τζίντζερμπρεντ
τζιν
τραγανοί κόκκοι δημητριακών
τριγωνέλλα η κυανή
τριγωνίσκος
τρούφα
τσάι
τσένταρ
τσίλι
τσιπότλε
τσιρόνι
τσορίθο
τσουκνίδα
τσουρέκι
τυρί
τυρί cottage
τυρί ροκφόρ
τυρόγαλα
τόνος
τόφου
φάβα
φέτα
φαγόπυρο
φακή
φασκόμηλο
φασόλι
φασόλια λίμα
φασόλια σόγιας
φεσέλ
φιλέτο γαλοπούλας
φιστίκια αιγίνης
φιστικοβούτυρο
φλούδα μανταρινιού
φοινικέλαιο
φουντουκόπαστα
φουντούκια
φράουλα
φράπα
φρέσκο κρεμμυδάκι
φραγκοστάφυλο
φρούτα
φυτικά λίπη
φυτικό λάδι
φύκη
φύλλα κόλιανδρου
φύλλο δάφνης
χαλαπένιο
χαλλούμι
χαμομήλι
χλωρά φασόλια
χοιρινό
χοιρινό κρέας
χοιρινό λίπος
χοιρινό στήθος
χουρμάς
χούμους
χραίνα
χτένι
χταπόδι
χυμός γκρέιπφρουτ
χυμός καρότου
χυμός λεμονιού
χυμός μήλου
χυμός πορτοκαλιού
χυμός σταφυλιού
ψάρι
ψάρι γλυκού νερού
ψάρια αλμυρού νερού
ψίχουλα ψωμιού
ψιλοκομμένη ντομάτα
ψωμί
ψύλλιο
όλυρα
όσπρια
όστρακο$names$),
    ('en', $names$adzuki bean
agave juice
agave syrup
aioli
alaska pollock
albacore
algae
all-purpose flour
allspice
almond
almond paste
aloe vera
amaranth flour
amaretto
american cranberry
american lobster
anchovy
animal fat
animal-based rennet
aniseed
apple
apple cider vinegar
apple juice
apple puree
apricot
apricot kernel
apricot puree
arabica coffee
arctic char
argan oil
argentine hake
artichoke
asafoetida
ashwagandha
asparagus
aspic
atlantic cod
atlantic herring
atlantic mackerel
atlantic salmon
atlantic wolffish
aubergine
avocado
avocado oil
bacon
baguette
baker's yeast
baking powder
baking soda
balsamic vinegar
bamboo shoot
banana
barley
barley flakes
barley flour
barley groats
barley malt flour
barley malt syrup
basil
basmati rice
bay leaf
beans
beaufort cheese
bechamel sauce
beef
beef broth
beef fat
beer
beet sugar
beetroot
beetroot juice
bell pepper
berries
bird's eye chili
biscuit
bitter orange
black bean
black cardamom
black carrot
black cumin
black olive
black pepper
black rice
black seabream
black tea
black truffle
black-eyed pea
blackberry
blackcurrant
bloody milk cap
blue cheese
blue fenugreek
blue grenadier
blue mussel
blue whiting
blueberry
bogue
boiled egg
bolognese sauce
borage
borlotti bean
bosc pear
boysenberry
brandy
brazil nut
bread
breadcrumbs
breadfruit
brewer's yeast
brie
brine
brioche
broad bean
broad-leaved endive
broadleaf sea lettuce
broccoli
broth
brown flax seeds
brown rice
brown sugar
brussels sprouts
buckwheat
buckwheat flour
buffalo milk
bulgur
burbot
burdock
butter
butterfat
buttermilk
butternut squash
béarnaise sauce
cabbage
cabernet sauvignon
cake
camembert
camomile
cane sugar
cane sugar molasses
canola oil
cantaloupe
capelin
capers
carambola
caramel sauce
caramel syrup
caramelised sugar
caramelised sugar syrup
caraway
caraway seed
carbonated water
cardamom
cardoon
carignan
carob bean
carob seed flour
carrot
carrot juice
cashew apples
cashew nuts
cassava
cassia
cauliflower
cayenne pepper
celeriac
celery
celery seed
cep
cereal
cereal flakes
cereal flour
champagne
champignon
chard
chardonnay
cheddar
cheese
cherry
cherry plum tomatoes
cherry purée
cherry tomato
chervil
chestnut
chestnut mushroom
chia oil
chia seed
chicken
chicken breast
chicken breast fillet
chicken broth
chicken egg
chicken fat
chicken fillet
chicken skin
chicken stock
chickpea
chickpea flour
chicory
chili pepper
chinese cabbage
chinese yam
chipotle
chives
chlorella
chocolate
chocolate chunk
chocolate powder
chokeberry
chopped tomato
chorizo
chum salmon
cider
cider vinegar
cinnamon
cinnamon powder
cinsaut
citron
citrus fruit
clam
clarified butter
clementine
cloudberry
clove
cockles
cocoa
cocoa bean
cocoa butter
cocoa paste
cocoa powder
coconut
coconut cream
coconut fat
coconut flakes
coconut milk
coconut oil
coconut sugar
coconut water
cod
coffee
cold-pressed sunflower oil
common bream
common cuttlefish
common dentex
common morel
common octopus
common sole
comté
conference pear
coriander
coriander leaf
coriander seed
corinthian raisins
corn
corn flakes
corn flour
corn kernel
corn oil
corn salad
corn starch
corn syrup
cornflower
cornmeal
cottage cheese
cottonseed oil
courgette
couscous
cow's milk
cow's milk cheese
cowpea
crab
cranberry
crayfish
cream
cream sauce
crouton
crème fraîche
crêpe
cucumber
cumin
cumin seeds
curly endive
curry
curry paste
curry powder
cuttlefish
dandelion
dark chocolate
dark rum
date
deepwater redfish
desiccated coconut
diced tomato
dijon mustard
dill
distilled water
dough
dried apple
dried garlic
dry yeast
duck
duck egg
duck fat
duck liver
dulce de leche
dulse
durian
durum wheat
durum wheat flour
durum wheat semolina
edam
edible crab
egg
egg powder
egg white
egg yolk
egg yolk powder
einkorn wheat
elderberry
elderberry juice
elderflower
emmental
emmer
endive
espagnole sauce
espelette chili pepper
european anchovy
european conger
european hake
european lobster
european perch
european plaice
european seabass
european sprat
evaporated milk
extra virgin olive oil
extruded rice
fairy ring mushroom
fennel
fennel seed
fenugreek
fenugreek seed
feta
fig
filtered water
fish
fish oil
fish sauce
flat peach
flax seed
fleur de sel
flounder
flour
fondant
fresh egg
freshwater fish
fried onions
fromage blanc
fruit
fruit juice
fruit pectin
gai lan
galangal
garden cress
garlic
garlic powder
garlic puree
german camomile
ghee
giant squash
giant tiger prawn
gin
ginger
ginger powder
gingerbread
glaze
gluten
glutinous rice
goat cheese
goat meat
goat milk
goji berry
golden chanterelle
gooseberry
gorgonzola
gouda
grana padano
grape
grape juice
grape must
grape seed oil
grape sugar
grapefruit
grapefruit juice
great scallop
green bean
green bell pepper
green chili pepper
green lentils
green olive
green peas
green pepper
green tea
greengage
greenland halibut
grenache
grey shrimp
ground beef
gruyère
guarana
guava
gurnard
haddock
hake
halloumi
ham
hard cheese
harissa
hass avocado
havarti
hazelnut
hazelnut paste
heart of palm
herbes de provence
herring
himalayan salt
honey
honeydew melon
hops
horn of plenty
horse meat
horseradish
hot sauce
humboldt squid
hummus
ice
ice cream
iceberg lettuce
icing sugar
instant coffee
iodised salt
iodised sea salt
jack mackerel
jalapeno pepper
jerusalem artichoke
juice
juniper berry
kaffir lime
kale
kasha
katsuobushi
kefir
ketchup
khorasan wheat
kikurage mushroom
kirsch
kiwifruit
kombu
kosher salt
kumquat
lamb
lard
lasagne
lavender
leaf vegetable
leek
legume
lemon
lemon balm
lemon juice
lemon oil
lemon peel
lemon powder
lemonade
lemongrass
lentils
lettuce
lima bean
lime
lime juice
lingonberry
lingonberry jam
linguine
linseed oil
liqueur
liqueur wine
liquid smoke
liquorice
lobster
long-grain rice
lovage
lupin bean
lychee
maasdam
macadamia nut
mace
mackerel
mackerel fillet
madeira
malt
malt vinegar
malted barley
malted wheat flour
malvasia
mandarin
mandarin peel
mango
mango puree
maple syrup
maraschino
margarine
marigold
marinade
marjoram
marsala wine
marzipan
mascarpone
mashed potato
mayonnaise
meadowsweet
meat
meatball
mediterranean mussel
melon
meringue
merlot
microbial rennet
milk
milk chocolate
milk powder
milkcap
milkfat
millet
mimolette
mint
mirabelle plum
mirepoix
mirin
miso
mixed spices
molasses
monkfish
monterey jack
morel
mozzarella
muesli
mung bean
mung bean sprout
munster
muscat of alexandria
muscovado
mushroom
mussel
mustard
mustard powder
mustard seed
mutton
nachos
nameko
neapolitan wafer
nectarine
nettle
nigari
nile perch
noodle
nori
north pacific hake
northern prawn
norway lobster
nougat
nut
nutmeg
nutritional yeast
oat
oat bran
oat flakes
oat flour
oat milk
octopus
oil
okara
olive
olive oil
omelette
onion
onion powder
orange
orange blossom
orange blossom water
orange juice
orange pulp
orange zest
oregano
oyster
oyster mushroom
pacific cod
pacific oyster
pak choi
palm fat
palm oil
palm sugar
panna cotta
papaya
paprika
parmigiano reggiano
parsley
parsley root
parsnip
passionfruit
pasta
pasteurized skimmed milk
pea
pea flour
pea starch
peach
peach puree
peanut
peanut butter
peanut flour
peanut oil
peanut paste
pear
pear juice
pearl barley
pecan nut
pecorino
penne
pepper
peppermint
peppermint oil
pepperoni
persimmon
pesto
pimiento
pine nuts
pineapple
pineapple juice
pineapple syrup
pink peppercorn
pink salmon
pinot noir
piquillo pepper
pistachio nuts
pita
plum
pomace brandy
pomegranate
pomelo
poppyseed
pork
pork belly
pork fat
pork fillet
pork gelatin
pork liver
pork loin
pork rind
port
potato
potato flakes
potato starch
poultry
pouting
provolone
prune
psyllium
puffed rice
pumpkin
pumpkin seed
pumpkin seed oil
purée
quail eggs
quark
queen scallop
quince
quinoa
rabbit
raclette
radicchio
radish
rainbow trout
raisin
rapeseed
rapeseed oil
raspberry
raspberry juice
ravioli
red bean
red beetroot
red bell pepper
red cabbage
red chili pepper
red grape
red kuri squash
red leicester
red lentils
red onion
red rice
red swamp crayfish
red wine
red yeast rice
redcurrant
reduced-fat cocoa powder
remoulade sauce
rennet
rhubarb
ribwort plantain
rice
rice bran
rice bran oil
rice flour
rice starch
rice syrup
rice vinegar
ricotta
roasted peanut
robusta coffee
rocket
romaine lettuce
romanesco broccoli
rooibos
root vegetable
roquefort
rose hip
rose water
roselle flower
rosemary
rosé wine
rowanberry
royal jelly
runner bean
rye
rye bran
rye flakes
rye flour
safflower
saffron milk cap
sage
sago
saithe
salami
salmon
salmon oil
salsify
salt
saltwater fish
sardine
satsuma
sauce
sauerkraut
sauternes
savoy cabbage
scallop
scorpion fish
sea salt
sea squirt
sea-buckthorn
seabream
seaweed
seitan
semi-skimmed milk
semolina
sesame
sesame oil
sesame paste
sesame seeds
shallot
shea butter
sheathed woodtuft
sheep milk
sheep's-milk cheese
shellfish
sherry
shiitake
shrimp
skimmed milk
skimmed milk powder
skipjack tuna
slippery jack
smetana
smoked paprika
snail
snow pea
sockeye salmon
sorrel
sour cherry
sour cream
sourdough
soured milk
south african hake
soy milk
soy sauce
soya
soya bean
soya flour
soya oil
spaghetti
sparkling wine
spearmint
speculaas
spelt
spelt flour
spice
spinach
spiny lobster
spirit vinegar
spirulina
split pea
spring onion
spring water
sprouted barley
squid
star anise
starch
straw mushroom
strawberry
strawberry juice
strawberry puree
striped bass
sugar
sugar beet
sugar snap peas
sugar syrup
sugarcane
sultana
sumac
summer savory
summer truffle
sunflower fat
sunflower oil
sunflower seed
sweet and sour sauce
sweet cherry
sweet potato
sweet whey powder
sweetcorn
sweetened condensed milk
sweetened condensed semi-skimmed milk
swordfish
syrah
syrup
tagliatelle
tahini
tamarind
tapioca
tapioca flour
taro
tarragon
tea
tequila
threadfin bream
thyme
tilsit
tofu
tomato
tomato juice
tomato purée
tomato sauce
trout
truffle
tub gurnard
tuna
turkey
turkey breast
turmeric
turnip
turnip rape
unrefined cane sugar
unrefined sea salt
unrefined sugar
vanilla
vanilla ice cream
vanilla pod
vanilla sugar
veal
vegetable
vegetable broth
vegetable fat
vegetable juice
vegetable margarine
vegetable oil
vegetable stock
venison
verbena
vermouth
vinaigrette
vinegar
virgin olive oil
virgin sesame oil
waffle
wakame
walnut
walnut oil
wasabi
water
water chestnut
watercress
watermelon
wax gourd
weeping bolete
welsh onion
wheat
wheat bran
wheat flakes
wheat flour
wheat germ
wheat gluten
wheat malt
wheat semolina
wheat sourdough
wheat starch
whey
whey powder
white beans
white cabbage
white chocolate
white corn
white fish
white pepper
white rice
white sugar
white truffle
white wine
white wine vinegar
whiting
whole durum wheat semolina
whole egg
whole grain oat flakes
whole milk
whole milk powder
whole wheat
whole wheat flakes
whole wheat flour
whole wheat groats
wholemeal barley
wholemeal barley flour
wholemeal flour
wholemeal oat
wholemeal oat flour
wholemeal rye flour
wholemeal spelt flour
wild garlic
wild strawberry
williams pear
wine
wine vinegar
wood ear
worcestershire sauce
yarrow
yeast
yellow bell pepper
yellow corn
yellowfin tuna
yerba mate
yogurt
zinfandel$names$),
    ('es', $names$abadejo de alaska
abondance
absenta
acedera común
aceite
aceite de aguacate
aceite de algodón
aceite de argán
aceite de cacahuete
aceite de canola
aceite de chía
aceite de coco
aceite de cártamo
aceite de girasol
aceite de girasol prensado en frío
aceite de limón
aceite de linaza
aceite de maíz
aceite de nabina
aceite de nuez
aceite de oliva
aceite de oliva virgen
aceite de oliva virgen extra
aceite de palma
aceite de pepitas de uva
aceite de pescado
aceite de salvado de arroz
aceite de semillas de calabaza
aceite de soja
aceite de sésamo
aceite de sésamo virgen
aceite vegetal
aceituna
aceituna negra
aceituna verde
acelgas
acerola
aceto balsámico
achicoria
aciano
agua
agua carbonatada
agua de azahar
agua de coco
agua de manantial
agua de rosas
agua desmineralizada
agua filtrada
aguacate
aguacate hass
ajedrea
ajo
ajo de oso
ajo deshidratado
ajo en polvo
albahaca
albaricoque
albóndiga
alcachofa
alcaparras
alcaravea
alga
algarroba
alioli
almeja
almendra
almendra pelada
almendras laminadas
almidón
almidón de arroz
almidón de guisante
almidón de maíz
almidón de trigo
altramuz
alubia pinta
alubias blancas
alubias negras
alubias rojas
amapola
amaretto
anacardos
anchoa
anís estrellado
apio
apionabo
arenque
arroz
arroz basmati
arroz blanco
arroz de grano largo
arroz de levadura roja
arroz glutinoso
arroz inflado
arroz integral
arroz jazmín
arroz negro
arroz precocido
arroz rojo
arroz rojo cargo
arroz salvaje
arándano
arándano rojo
arándanos agrios
asafétida
aspic
atún
atún blanco
atún claro
atún en aceite
ave de corral
avellana
avena
avena integral
ayocote
azahar
azúcar
azúcar blanco
azúcar caramelizado
azúcar de caña
azúcar de caña sin refinar
azúcar de coco
azúcar de palma
azúcar de remolacha
azúcar de uva
azúcar glasé
azúcar mascabado
azúcar morena
azúcar moreno de caña
azúcar sin refinar
azúcar vainillada
bacalao
baguette
bambú
baya de enebro
bayas
bayas de saúco
bebida de avena
bebida de soja
bechamel
berberecho
berenjena
berro
boga
bok choy
boletus
boloñesa
bonito de altura
boquerón
borraja
brandy
brioche
brote de soja verde
brotes de bambú
brócoli
buey de mar
bulgur
cabrito al pastor
cacahuetes
cacahuetes tostados
cacao
cacao en grano
cacao en polvo
cacao magro
cacao magro en polvo
café
café arábica
café robusta
café soluble
cagarrias
calabacín
calabaza
calabaza de invierno
calabaza gigante
calabaza moscada
calamar
calamar de humboldt
caldo
caldo de ave
caldo de carne de vaca
caldo de pollo
caldo de verduras
caléndula
camarón
camarón boreal
canela
canela china
canela en polvo
cangrejo de río
cangrejo de río americano
capelán
caqui
caracol
carambola
carbonero
cardamomo
cardo
cariñena
carne
carne de ave
carne de caballo
carne de cerdo
carne de conejo
carne de cordero
carne de oveja
carne de pavo
carne de pollo
carne de ternera
carne de vaca
carne de venado
castaña de agua
castañas
caña de azúcar
cebada
cebada germinada
cebada integral
cebada perlada
cebolla
cebolla en polvo
cebolla roja
cebollas prefritas
cebolleta
cebollino
centeno
centeno integral
cerdo
cereal integral
cereales
cereza
cereza agria
cerveza
chalota
champiñón
champán
chantarela
chardonnay
cheddar
chicharrón
chile chipotle
chile ojo de pájaro
chile rojo
chlorella
chocolate
chocolate blanco
chocolate con leche
chocolate en polvo
chocolate negro
chopa
chorizo extra
chucrut
cigala
cilantro
cinsault
ciruela
ciruela pasa
clara de huevo
clavos de olor
clementina
coco
coco deshidratado
col
col blanca
col china
col de bruselas
col de saboya
col rizada
coliflor
colinabo
colza
comino
comté
condimento
conejo
confitura de leche
congrio
copos de arroz
copos de avena
copos de avena integrales
copos de cebada
copos de centeno
copos de cereales
copos de chocolate
copos de maíz
copos de patata
copos de trigo
copos de trigo integral
copos de trigo sarraceno
cordero
coñac
crema agria
crema de cacahuete
crema de coco
crema de leche
crema de leche montada
crema fresca
crepe
crocante
croûton
cuajo
cuajo animal
cuajo microbiano
curry
curry en polvo
cuscús
cártamo
cáscara de limón
cáscara de naranja
cítricos
cúrcuma
dados de tomate
diente de león
dorada
dulse
durión
dátil
edam
eglefino
emmenthal
endivia belga
enebro
eneldo
ensalada
escaramujo
escarola
escarola lisa
escarola rizada
escaña menor
espadín
espagueti
especias
espelta
espinacas
espirulina
espárrago
faneca
fenogreco
fideo
fideo celofán
filete de caballa
filete de pechuga de pollo
flor de jamaica
flor de sal
fondant
fontina
frambuesa
fresa
frijol de ojo negro
fruta
fruto del pan
frutos secos
fríjol
fucus
fécula de patata
galangal
galleta
gallineta nórdica
gamba
garbanzo
garnacha
garrofones
gelatina de cerdo
gelatina de ternera
germen de trigo
ghee
ginebra
girasol
glaseado
gluten
gluten de trigo
goji
gorgonzola
grana padano
granada
grano de maíz
grano de mostaza
granos de soja
granos de sésamo
grasa animal
grasa butírica
grasa de cerdo
grasa de coco
grasa de palma
grasa de pato
grasa de pollo
grasa de vacuno
grasas vegetales
grosella espinosa
grosella negra
grosella roja
gruyer
guaraná
guayaba
guindilla
guindilla verde
guisante
guisante azucarado
guisante mollar
guisante verde
haba
halloumi
harina
harina de almendra
harina de amaranto
harina de arroz
harina de arroz integral
harina de avena
harina de avena integral
harina de cacahuete
harina de cebada
harina de cebada integral
harina de centeno
harina de cereales
harina de coco
harina de espelta
harina de espelta integral
harina de garbanzo
harina de guisantes
harina de lenteja
harina de malta
harina de malta de cebada
harina de maíz
harina de maíz amarillo
harina de maíz blanco
harina de semillas de algarroba
harina de soja
harina de tapioca
harina de trigo
harina de trigo duro
harina de trigo integral
harina de trigo malteada
harina de trigo sarraceno
harina integral
havarti
helado
helado de vainilla
hielo
hierba limón
hierbas de provenza
hierbas y especias
higo
hinojo
hoja de cilantro
hoja de laurel
hojuelas de coco
huevo
huevo cocido
huevo de codorniz
huevo de gallina
huevo de pato
huevo en polvo
huevo entero
huevo fresco
hummus
humo líquido
hígado de cerdo
hígado de ganso
hígado de pato
hígado de pollo
jalea real
jamón
jarabe
jarabe de agave
jarabe de arce
jarabe de azúcar caramelizado
jarabe de caramelo
jarabe de malta de cebada
jarabe de maíz
jarabe de piña
jarabe de saúco
jengibre
jengibre en polvo
jerez
judía verde
judías mungo
jugo de agave
jugo de manzana
jugo de pera
jugo de remolacha
jugo de saúco
jugo de tomate
jugo de zanahoria
kamut
kasha
katsuobushi
kirsch
kiwi
kombu
kumquat
kéfir
kétchup
langosta
langosta americana
langosta rosada
lasaña
lavanda
leche
leche agria
leche condensada azucarada
leche de búfala
leche de cabra
leche de coco
leche de oveja
leche de oveja desnatada
leche de vaca
leche descremada
leche desnatada condensada azucarada
leche desnatada en polvo
leche desnatada pasteurizada
leche en polvo
leche entera
leche entera en polvo
leche evaporada
leche parcialmente desnatada
leche y nata pasteurizadas
lechuga
lechuga de mar
lechuga iceberg
lechuga romana
legumbre
lengua de cerdo
lenguado
lenguado común
lenteja
lentejas rojas
lentejas verdes
levadura
levadura de cerveza
levadura de panadería
levadura en polvo
levadura nutricional
levístico
lichis
licor
lima
lima kaffir
limonada
limón
linaza marrón
linguine
lino
lomo de cerdo
lubina
lubina rayada atlántica
lúpulo
macis
madeira
malta
malta de cebada
malta de trigo
malvasía
mandarina
mandarina satsuma
mango
manteca de cacao
manteca de cerdo
manteca de karité
mantequilla
mantequilla clarificada
mantequilla salada
manzana
manzana de cajú
manzana deshidratada
manzanilla
maracuyá
margarina
margarina vegetal
marinado
marisco
marrasquino
marsala
masa
masa fina de mazapán
masa madre
masa madre de centeno
masa madre de trigo
masa quebrada
mascarpone
mate
materia grasa láctea
mayonesa
mazapán
maíz
maíz amarillo
maíz blanco
maíz dulce
mejillón
mejorana
melaza
meliloto azul
melocotón
melón
melón cantaloupe
melón verde
membrillo
menta
menta piperita
menta verde
merengue
merluza
merluza argentina
merluza chilena
merluza de cola
merluza del cabo
merluza del pacífico norte
merluza europea
merluza neozelandesa
merlán
mermelada de arándano rojo
mezcla de especias
mezcla de vegetales
miel
miel de caña
mijo
mirepoix
mirin
miso
monterey jack
mora
moscatel de alejandría
mostaza
mostaza de dijon
mostaza en polvo
mosto
mosto de uva
mozzarella
muesli
munster
naba
nachos
nameco
napolitana
naranja
naranja amarga
neufchâtel
nigari
nori
nougat
nueces de brasil
nueces de pecán
nueces macadamia
nuez
nuez moscada
níscalo
omelet
oporto
oreja de judas
ortiga
orégano
ostra
ostra del pacífico
palmito
pan
pan de jengibre
pan rallado
panceta
panza de cerdo
papaya
paprika en polvo
paraguaya
pasa de corinto
pasta de anchoa
pasta de avellana
pasta de cacahuete
pasta de cacao
pasta de curry
pasta de sésamo
pastas alimenticias
pasteles
pastinaca
patata
patata dulce
pato
pavo
pechuga de pavo
pechuga de pollo
pecorino
pectina de fruta
penne
pepinillos
pepino
pepperoni
pera
pera conferencia
pera williams
perca del nilo
perca europea
perejil
perifollo
pescado
pescado blanco
pescado de mar fresco
pesto
pez de agua salada
pez espada
pez sable
piel de mandarina
piel de pollo
pimentón
pimienta
pimienta blanca
pimienta con limón
pimienta de cayena
pimienta de jamaica
pimienta negra
pimienta rosa
pimienta verde
pimiento
pimiento amarillo
pimiento de espelette
pimiento del piquillo
pimiento rojo
pimiento verde
pimientos jalapeños
pinot noir
pistachos
pita
piña
piñón
plátano
pollo
polvo gasificante
productos lácteos
provolone
psilio
puerro
pulpa de naranja
pulpa de soya
pulpa de tomate
pulpo
pulpo común
puré
puré de ajo
puré de albaricoques
puré de cereza
puré de fresa
puré de mango
puré de manzana
puré de melocotón
puré de papas
puré de pera
puré de tomate
queso
queso azul
queso beaufort dop
queso blanco blando
queso brie
queso cottage
queso de cabra
queso de leche de oveja
queso de vaca
queso duro
queso emmental rallado
queso fresco
queso gouda
queso maasdam
queso mimolette
queso parmesano
queso quark
queso tilsit
queso västerbotten
quinoa
raclette
radicchio
rape común
ravioli
raíces de perejil
red leicester
regaliz
remolacha
remolacha roja
remoulade
reno
requesón
romanescu
romero
ron
ron oscuro
rooibos
roquefort
rubio
ruibarbo
rutilo
rábano
rábano picante
rúcula
sagú
sal
sal ahumada
sal de mar no refinada
sal de roca
sal del himalaya
sal fina
sal kosher
sal marina
sal marina yodada
sal yodada
salame
salmuera
salmón
salmón del atlántico
salmón rojo
salsa
salsa agridulce
salsa bearnesa
salsa de caramelo
salsa de crema
salsa de pescado
salsa de soya
salsa de tomate
salsa de worcestershire
salsa española
salsa picante
salvado de arroz
salvado de avena
salvado de centeno
salvado de trigo
salvelino
salvia
sandía
sardina
sauternes
saúco
seitán
semilla
semilla de alcaravea
semilla de anís
semilla de apio
semilla de comino
semilla de fenegreco
semilla de hinojo
semilla de lino amarillo
semillas de amapola
semillas de calabaza
semillas de chía
semillas de cilantro
semillas de eneldo
semillas de girasol
semillas de lino
sepia
serbas
seta
seta de ostra
shiitake
sidra
sirene
sirope de arroz
sirope de azúcar
smetana
soja
solla
spekulatius
suero de leche
suero de leche azucarado
suero de leche azucarado en polvo
suero de leche en polvo
suero de mantequilla
sultanina
sumac
surimi
sémola
sémola de maíz
sémola de trigo
sémola de trigo duro
sémola integral de trigo duro
sésamo
tahini
tallarines
tamarindos
tapioca
taro
tequila
tocino ahumado
tofu
tomate
tomates cherry
tomates cherry pera
tomates en trozos
tomates tamizados
tomillo
toronja
toronjil
trigo
trigo duro
trigo farro
trigo integral
trigo sarraceno
trucha
trucha arcoíris
trufa
trufa blanca
trufa de verano
trufa negra
tupinambo
té
té negro
té verde
uva
uva blanca
uva espina
uva roja
uvas pasas
vacuno
vainas de vainilla
vainilla
vainilla en polvo
venera
verbena
verdel
verdura de hoja
verdura de raíz
verduras
vermut
vieira
vinagre
vinagre de arroz
vinagre de malta
vinagre de manzana
vinagre de sidra
vinagre de sidra de manzana
vinagre de vino
vinagre de vino blanco
vinagre de vino tinto
vinagreta
vino
vino blanco
vino espumoso
vino fortificado
vino rosado
vino tinto
volandeira
waffle
wakame
wasabi
yema de huevo
yema de huevo en polvo
yogur
yogur en polvo
yuca
zanahoria
zanahorias negras
zinfandel
zumo
zumo de acerola
zumo de aloe vera
zumo de frambuesa
zumo de fresa
zumo de frutas
zumo de lima
zumo de limón
zumo de limón seco
zumo de naranja
zumo de piña
zumo de pomelo
zumo de uva
zumo de uva roja
zumo de zanahoria negra
zumo vegetal$names$),
    ('et', $names$aasnööbik
absint
adru
aedmaasikas
aedseller
agaavisiirup
ahven
aioli
allikavesi
amaretto
ameerika homaar
ananass
angervaks
aniis
anšoovis
apelsin
apelsinikoor
apelsinimahl
aprikoos
apteegitill
araabika kohv
arbuus
argentiina piitsmerluus
arktika paalia
aroonia
artišokk
astelpaju
atlandi merilest
austerservik
avokaado
baklažaan
bambusevõrsed
banaan
basiilik
bataat
besee
brasiilia pähklid
brie juust
broileri rinnafilee
broileriliha
brokkoli
brändi
bulgur
béarnaise kaste
chardonnay
cheddar
chipotle
chorizo
comté juust
datlid
destilleeritud vesi
durumnisu
durumnisujahu
džinn
edami juust
estragon
euroopa homaar
euroopa merikurat
feta
forell
gaseeritud vesi
gluteen
glükoos
gorbuuša
gorgonzola juust
gouda juust
granaatõun
greibimahl
greip
grenache
guaava
guaraana
halloumi
hapukapsas
hapukoor
hapuoblikas
hapupiim
harilik aaloe
harilik kaheksajalg
harilik kurgirohi
harilik kännumampel
harilik köömen
harilik küdoonia
harilik leeskputk
harilik meriangerjas
harilik merikeel
harilik raudrohi
harilik raudürt
harilik saialill
harilik seepia
harilik sidrunhein
harilik tatar
harilik tursik
harilik võilill
havarti
heeringas
hele siirup
hernes
hernetärklis
hibiskus
hiina kaneel
hirss
hirveliha
hobuseliha
homaar
humal
hummus
huntahven
hurmaa
idud
ingver
jaanileivapuujahu
jahu
jalapeño
jeeriku lauk
jodeeritud sool
juurseller
juurvili
juust
juustupulber
jää
jäätis
jõhvikas
kaalikas
kadakas
kaer
kaerahelbed
kaerahelbepiim
kaerajahu
kaffirlaim
kaheksajalg
kajenni paprika
kakaomass
kakaooad
kakaopulber
kakaovõi
kalad
kalamáta oliivid
kalkun
kalmaar
kamambäär
kana
kaneel
kanepijahu
kanepiseeme
kappar
kapsas
karamboola
karamelliseeritud suhkrusiirup
karamelliseeritud suhkur
kardemon
karri
kartul
kartulihelbed
kartulipuder
kartulitärklis
karulauk
karusmari
kaste
kaunvili
kašupähklid
keefir
keta
ketšup
kibuvitsamarjad
kiivi
kikerhernes
kilttursk
kinkan
kinoa
kirsipüree
kirss
kirsstomat
kitsejuust
kitseliha
kitsepiim
kivipuravik
klementiin
klorella
kodujuust
kodulind
kohupiim
kohv
kook
kookoshelbed
kookosjahu
kookospiim
kookospähkel
kookosrasv
kookosõli
koor
koorekaste
koriander
korint
krabi
kreeka pähklid
krepp
krill
krutoonid
kruup
kukeseen
kulduim-tuun
kultuur-üheteranisu
kurk
kurkum
kuskuss
kuum kaste
kõrvits
kõvanisujahu
köögivili
köömned
küpsetuspulber
küpsis
küülik
küüslaugupulber
küüslauk
laap
lagrits
lahja kakaopulber
lahustuv kohv
laim
lambaliha
lambapiim
lambatatik
lamevirsik
lasanje
latikas
lavendel
lehtkapsas
leib
liköör
limonaad
limoncello
linaseemned
linaõli
linnased
linnaseäädikas
litši
loorberilehed
lupiin
läänemere kilu
lääts
lõhe
lõheõli
lõss
lõssipulber
maapirn
maapähkel
maapähklivõi
maasdami juust
maasikamahl
maasikapulber
made
madeira
mageveekalad
magus vadakupulber
maguskirss
magustatud kondenspiim
magustatud kooritud kondenspiim
mais
maisihelbed
maisijahu
maisisiirup
maisitärklis
maisiõli
maitsetaim
majonees
majoraan
makadaamiapähklid
makrell
mandariin
mandariinikoored
mandel
mango
manna
margariin
marinaad
marineeritud kurk
martsipan
mascarpone
matcha
mate
melass
melon
meresool
merihunt
merikoger
merlang
mesi
mesilaspiim
metsmaasikas
mikrobioloogiline laap
mirabell
mirin
miso
moiva
mozzarella
muna
munakollasepulber
munavalge
munguba
murulauk
muskaatpähkel
must leeder
must pipar
must sõstar
must torbikseen
mustikas
mustjuur
mädarõigas
mõõkkala
münt
mürkel
müsli
nacho
naeris
neitsi seesamiõli
nektariin
nelk
nerka
nisu
nisugluteen
nisuhelbed
nisujahu
nisulinnasejahu
nisutärklis
nori
nugat
nuikapsas
nuudel
nõges
oder
odralinnased
oliiv
oliiviõli
omlett
pagaripärm
paljas kõrvtarrik
palmirasv
palmiõli
pampel
papaia
paprikad
paprikapulber
parmesan
passionivili
pasta
pastinaak
pecorino
peedipulber
peedisuhkur
peekon
pekaanipähkel
pekingi lehtnaeris
penne
pesto
petersell
pett
pihlakamarjad
piim
piimapulber
piimarasv
piimatoode
piimašokolaad
piiritusäädikas
pinot noir
pipar
piparmündiõli
piparmünt
pirn
pirnimahl
pistaatsiapähklid
pita leib
ploom
pohl
pohlamoos
pomel
pomerants
porgand
porgandimahl
porgandriisikas
porrulauk
portvein
primitivo
pruun suhkur
puljong
punane paprika
punane sibul
punane sõstar
punapeet
pune
puuvili
puuviljapektiin
päevalill
päevalillerasv
päevalilleseemned
päevalilleõli
pähkel
pärm
põhjaputassuu
põhjapõdraliha
põisadru
põld-kapsasrohi
põld-lambalääts
põldkännak
põlduba
püree
rabamurakas
rabarber
rabarberimahl
raps
rapsiõli
ravioolid
rebu
redis
remoulade
ricotta
riis
riisijahu
riisikas
riisikrõpsud
riisinuudlid
riivsai
robusta kohv
roheline sibul
roheline tee
rohemünt
romaani lillkapsas
rooibos
rooma salat
rooskapsas
roosuhkur
roqueforti juust
rosin
rukis
rukkijahu
rukkilill
rukkilinnasejahu
rukkipüülijahu
rukkitäisterajahu
rukola
räim
saago
salaami
salat
salatkress
salvei
sarapuupähkel
seakamar
sealiha
seapekk
seedermännipähkel
seeme
seesamiseemned
seesamiõli
seitan
sheaõli
sibul
sibulapulber
sichuani pipar
sidrun
sidrunimahl
sidrunmeliss
siider
siirup
sile endiiviasigur
sinep
sinepijahu
sinepiseemned
sinihallitusjuust
sinine lambalääts
soja
sojakaste
sojapiim
sojauba
sojaõli
sool
soolvesi
spagetid
spargel
speltanisu
spinat
spirulina
suhkruhernes
suhkrupeet
suhkruroog
suhkrusiirup
suhkur
sultana
surimi
suvetrühvel
suvikõrvits
särg
söödav rannakarp
söögiseen
südakarp
sült
süsikas
süstlehine teeleht
tahhiini
taigen
taimeõli
taimne rasv
tainas
takjas
talisibul
tall
tapiokitärklis
tatrapuder
tee
teekummel
tequila
teraviljad
teraviljajahu
tigu
till
tilsiter
tofu
tomat
tomatikaste
tomatipüree
toorjuust
triiptuun
trühvel
tseiloni kaneel
tsitrusvili
tuhksuhkur
tume siirup
tume tupplehik
tume šokolaad
tursk
tuun
tähtaniis
täispiimapulber
täisterakaer
täisterakaerahelbed
täisteranisujahu
tärklis
tüümian
tšilli
uba
uimastav juustumari
vaarikas
vadak
vadakupulber
vahakõrvits
vahuvein
vahvel
vaikse ookeani mintai
vaikse ookeani tursk
valge kala
valge kaste
valge pipar
valge suhkur
valge veini äädikas
valge šokolaad
vanilje
vasaabi
vein
veiniäädikas
veiseliha
veririisikas
vermut
vesi
vetikad
viigimari
viinamari
viinamarjamahl
vikerforell
vinaigrette
vranac
värvisafloor
või
võirasv
võiseemikurasv
võitatik
vürtsid
vürtspipar
worcestershire'i kaste
äädikas
õli
õlisalvei seemned
õun
õunamahl
õunapüree
ürt-allikkerss
šampanja
šampinjon
šerri
šokolaad
šokolaadikate$names$),
    ('fa', $names$آب
آب انگور
آب سیب
آب مقطر
آب نارگیل
آب هویج
آب پرتقال
آب گریپ‌فروت
آب گوشت
آب‌تره
آب‌دوغ
آب‌نمک
آب‌پنیر
آرد
آرد برنج
آرد سوخاری
آرد نخودچی
آرد گندم
آزادماهی اطلس
آزادماهی سرخ
آزادماهی صورتی
آسپیک
آقطی سیاه
آلو
آلو بخارا
آلو قطره‌طلا
آلوئه ورا
آنغوزه
آووکادوی هاس
آویشن
آیولی
ابسنث
ادویه کاری
ارده
ارزن
اسطوخودوس
اسفرزه
اسفناج
اسقمری اطلس
اسپاگتی
اسپلت
اسپکولاس
املت
انار
انبه
انجدان رومی
اندیو
انگور
انگور سلطانی
انگور فرنگی
بابا آدم
بابونه
بابونه آلمانی
بابونه رومی
بادام زمینی
بادرنجبویه
بادنجان
بادیان ختایی
باقلا
باگت
برنج
برنج باسماتی
برنج سبوس‌دار
برنج سفید
برنج چسبناک
برندی
برگ بو
برگ چغندر
بریوش
بستنی
بستنی وانیلی
بلغور
بلوبری
بهار نارنج
به‌لیمو
بوقلمون
بومادران معمولی
بیسکویت
بیکن
بیکینگ پودر
تارو
تالیاتله
تاپیوکا
تخم بلدرچین
تخم خشخاش
تخم کتان
تخم گشنیز
تخمه آفتاب‌گردان
تخمه کدو
تخم‌مرغ
تخم‌مرغ آب‌پز
ترب
ترب کوهی
ترخون
ترشک
تره فرنگی
تمر هندی
تمشک
تمشک شمالی
توت‌فرنگی
توفو
تون باله‌دراز
تکیلا
جعفری
جلبک
جلبک دریایی
جلبک کلرلا
جو
جو دوسر
جو دوسر پرک
جوانه بامبو
جوز هندی
جین
حبوبات
حلزون
حمص
خارماهی نواری
خامه
خامه ترش
خربزه
خردل
خردل دیژون
خرمالو
خرمای مجول
خرچنگ
خمیر
خمیر بادام
خمیر ترش
خمیر کاری
خمیر کاکائو
دارچین
دارچین چینی
دانه خردل
دانه چیا
دانه کاج
دود مایع
ذرت
رازیانه
راویولی
رزماری
روغن
روغن آرگان
روغن آفتاب‌گردان
روغن آووکادو
روغن بادام زمینی
روغن بزرک
روغن تخم کدو
روغن ذرت
روغن زیتون
روغن سبوس برنج
روغن سویا
روغن ماهی
روغن نارگیل
روغن نخل
روغن هسته انگور
روغن پنبه‌دانه
روغن کرمانشاهی
روغن کلزا
روغن کنجد
روغن کنجد بکر
روغن گردو
روغن گلرنگ
روغن گیاهی
روغن‌ماهی اطلسی
روکفور
ریحان
ریشه کرفس
ریواس
ریکوتا
زردآلو
زرده تخم‌مرغ
زردچوبه
زغال‌ماهی آلاسکا
زغال‌ماهی شمالی
زنجبیل
زیتون
زیره
زیره سبز
زینفندل
ساردین
سالامی
ساگو
سرخالو
سرکه
سرکه بالزامیک
سرکه سیب
سس
سس اسپانیول
سس برنیز
سس بشامل
سس بولونز
سس تند
سس سویا
سس مایونز
سس ووسترشر
سس گوجه فرنگی
سفیده تخم‌مرغ
سمتانا
سمولینا
سنجد تلخ
سودا
سوریمی
سویا
سپیداج
سپیداج معمولی
سیب
سیب زمینی
سیب‌زمینی ترش
سیب‌زمینی شیرین
سیر
شاردونی
شامپاین
شاهی
شاه‌انگبین
شاه‌ماهی
شاه‌ماهی اطلسی
شاه‌میگو
شاه‌میگوی آمریکایی
شاه‌میگوی اروپایی
شاه‌میگوی تیغی
شاه‌میگوی نروژی
شراب
شراب تقویت شده
شراب رز
شراب سرخ
شراب سفید
شراب سیب
شراب مارسالا
شراب پورت
شراب گازدار
شربت
شربت آبلیمو
شربت آگاو
شربت ذرت
شربت مالت جو
شری
شقاقل
شلغم
شلیل
شمشیرماهی
شنبلیله
شنبلیله آبی
شوید
شکر
شکر قهوه‌ای
شکر نارگیل
شکر پالم
شکلات
شکلات تلخ
شکلات سفید
شکلات شیری
شی باتر
شیر
شیر بز
شیر ترش شده
شیر تغلیظ‌شده
شیر جو دوسر
شیر خشک بدون چربی
شیر سویا
شیر نارگیل
شیر گوسفند
شیرین‌بیان
صاف‌ماهی اروپایی
صدف خوراکی
صدف دوکفه‌ای
صدف سیاه
صدف ژاپنی
صدف کبود
صدف‌ماهی
طالبی
عدس
عسل
علف لیمو
فلفل
فلفل تند
فلفل دلمه‌ای
فلفل سیچوآن
فلفل صورتی
فلفل فرنگی
فلفل کاین
فندق
فونتینا
فوندانت
قارچ خوراکی
قارچ خوراکی تکمه‌ای
قارچ دنبلان
قارچ صدفی
قارچ قیفی
قارچ کاه
قارچ گوش ژله‌ای
قاصدک
قره قات
قزل‌آلا
قزل‌آلای آلپ
قزل‌آلای رنگین‌کمان
قهوه
قهوه روبوستا
قهوه عربیکا
قهوه فوری
لازانیا
لمونچلو
لوبیا
لوبیا سبز
لوبیا چشم‌بلبلی
لوبیای آزوکی
لوبیای عروس
لوزی‌ماهی گرینلند
لپه
لیموترش سبز
لیموی کفیر
لینگوئینی
لیکور
ماته
ماراسکینو
مارماهی بزرگ اروپایی
مارچوبه
مارگارین
ماسکارپونه
ماش
مالت
مانیوک
ماهی
ماهی آب‌شور
ماهی آب‌شیرین
ماهی آزاد
ماهی آنچوی
ماهی تن
ماهی خاردار اروپایی
ماهی خال‌خالی اطلس
ماهی سیم
ماهی لوتی نیل
ماهی مرکب
ماهی مرکب ببری
ماهی هوکی
ماهی کاد
ماچا
ماکیان
مخمر
مخمر آبجو
مخمر نان
مرزنجوش
مرغ
مرلو
مرنگ
مرکبات
مریم‌گلی
مغز هسته زردآلو
مغز گردو
ملاس
منداب
موز
موزارلا
موسلی
موسیر
مویز
میخک صدپر
میرین
میزوآمه
میسو
میوه
میوه ستاره‌سان
میوه گل رز
میگو
میگوی ببری بزرگ
میگوی شمالی
میگوی قهوه‌ای
میگوی پاسفید
نارنج
نان
نان زنجبیلی
نان پیتا
ناچوز
نخود
نخود فرنگی
نشاسته
نشاسته ذرت
نشاسته سیب‌زمینی
نعنا
نعنای فلفلی
نمک
نمک دریایی
نمک کوشر
نمک یددار
نودل
نودل برنج
نوری
نوقا
نیشکر
هالاپینو
هالومی
هریسه
هشت‌پای معمولی
هل
هل سیاه
هلو انجیری
هندوانه
هوور مسقطی
هویج
واسابی
وافل
والک
وانیل
واکامه
ورموت
ویفر ناپولی
وینگرت
پاستا
پاناکوتا
پاپایا
پاپریکا
پرتقال
پروولون
پستو
پنه
پنیر
پنیر آبی
پنیر آسیاگو
پنیر ادامر
پنیر امنتال
پنیر بری
پنیر بز
پنیر شیر گوسفند
پنیر فتا
پنیر نخل
پنیر پارمیجانو
پنیر چدار
پنیر گودا
پنیرمایه
پودر قند
پودر پیاز
پودر کاری
پودر کاکائو
پوره
پوره سیب‌زمینی
پوره گوجه‌فرنگی
پپرونی
پکورینو
پیاز
پیاز زرد
پیاز سفید
پیاز سفید کوچک
پیاز قرمز
پیاز کوهی
پیازچه
پینونوآر
چاودار
چای
چای ترش
چای رویبوس
چای سبز
چای سیاه
چربی حیوانی
چربی خوک
چربی مرغ
چغندر قند
چوریزو
چیپوتل
کابرنه سوویگنون
کاشا
کامامبر
کامکوات
کانتال
کاهو
کاهوی دریایی
کاهوی رومی
کاهوی چینی
کاکائو
کدو تنبل
کدو سبز
کدو گردویی
کرفس
کرنبری
کره
کره بادام زمینی
کره کاکائو
کروتون
کرپ
کشمش
کفشک‌ماهی فلاندر
کفیر
کلزا
کلم بروکسل
کلم بروکلی
کلم رومی
کلم ساوی
کلم قمری
کلم چینی
کلم کالی
کلمانتین
کلم‌برگ
کلم‌برگ چینی
کلم‌ترش
کلم‌قرمز
کنجد
کنگر فرنگی
کوارک
کوسکوس
کوفته
کونبو
کچاپ
کیرش
کینوآ
کیوی
کیک
گالانگال
گامای
گاوزبان
گرگ‌ماهی اطلسی
گریپ‌فروت
گزنه
گشنیز
گل همیشه‌بهار
گل گندم
گلاب
گلابی
گلرنگ
گندم
گندم تک‌دانه
گندم خراسان
گندم دودانه
گندم دوروم
گندم سیاه
گوارنا
گواوا
گوجه سبز
گوجه‌فرنگی
گوجه‌فرنگی گیلاسی
گوجی‌بری
گورگونتزولا
گوشت اسب
گوشت بره
گوشت بز
گوشت بوقلمون
گوشت خرگوش
گوشت گوزن
گوش‌ماهی خلیج
گوش‌ماهی شاه
گیلاس
گیلاس خودرو
یخ
یم چینی$names$),
    ('fi', $names$adsukipapu
agavemehu
agavesiirappi
ahomansikka
ahven
aiolikastike
aladobi
alaskanseiti
amaranttijauho
amaretto
amerikanhummeri
amerikankarpalo
ananas
ananaskuorrute
ananasmehu
anis
anjovis
ankanmaksa
ankanmuna
ankanrasva
ankka
appelsiini
appelsiinimehu
appelsiinin hedelmäliha
appelsiininkukkavesi
appelsiininkuori
aprikoosi
aprikoosinsiemen
aprikoosipyree
arabiankahvi
argentiinankummeli
atlantin makrilli
atlantin turska
auringonkukansiemen
auringonkukka
auringonkukkarasva
auringonkukkaöljy
avokado
avokadoöljy
balsamietikka
bambunverso
banaani
basilika
basmatiriisi
bataatti
beaufort
boga
bolognesekastike
boniitti
borlottipapu
boysenmarja
brandy
brie
briossi
broilerin rintafilee
bulgur
béarnaisekastike
cantaloupe-meloni
carob
cashew-omena
cashewpähkinä
cayennepippuri
chardonnay
cheddar-juusto
chiansiemen
chiaöljy
chili
chilikastike
chipotle
chorizo
cinsaut
cocktailkurkku
comté
curry
curryjauhe
currytahna
dijon-sinappi
durian
durum-täysjyvävehnäjauho
durumvehnä
durumvehnäjauho
durumvehnäsuurimo
edam
einkorn-vehnä
ekstra-neitsytoliiviöljy
eläinperäinen juoksute
eläinrasva
emmental
emmentalraaste
emmervehnä
endiivi
esipaistettu sipuli
espelette-paprika
etana
etikka
euroopanhummeri
fariinisokeri
fenkoli
fenkolinsiemen
feta
fontina
friseesalaatti
galangal
ghi
gini
gluteeni
goji-marja
gorgonzolajuusto
goudajuusto
grana padano
granaattiomena
greippi
greippimehu
grenache
grönlanninpallas
guarana
guava
hajupihka
halkaistu herne
halloumi
hapanimeläkastike
hapankaali
hapankerma
hapankirsikka
hapanmaitotuote
hasselpähkinä
hasselpähkinätahna
havarti
hedelmä
hedelmämehu
hedelmäpektiini
heinäratamo
hera
herajauhe
herbes de provence
herkkupunakämmen
herkkusieni
herkkutatti
herne
hernejauho
hernetärkkelys
hevosenliha
hienojakoinen suola
hietakatkarapu
hiiva
hirssi
hirvieläinten liha
hokkaidokurpitsa
huhtasieni
humala
humboldtinkalmari
hummeri
hummus
hunaja
hunajameloni
härkäpapu
härmekaali
idätetty ohra
imeläkirsikka
inkivääri
inkiväärijauhe
isokampasimpukka
isokurnusimppu
isotaskurapu
isovesikrassi
jalapeño
jalosauramo
jauhelihapihvi
jauho
jodioitu merisuola
jodioitu suola
jogurtti
johanneksenleipäpuujauhe
juoksute
juovabassi
juudaksenkorva
juures
juurikassokeri
juuripersilja
juusto
juustokuminansiemen
jyvästatti
jättikurpitsa
jää
jäätelö
jäävuorisalaatti
kaakao
kaakaojauhe
kaakaomassa
kaakaopapu
kaakaovoi
kaali
kahvi
kakku
kala
kalakastike
kalaöljy
kaliforniankummeli
kalkkuna
kalkkunanliha
kalkkunanrinta
kalmari
kamara
kamomilla
kamomillasaunio
kampasimpukka
kampela
kana
kanafilee
kanaliemi
kananliha
kananmaksa
kananmuna
kanannahka
kananrasva
kaneli
kanelijauhe
kaniini
kaninliha
kapris
karambola
karamellikastike
karamellisiirappi
karamellisoitu sokeri
karamellisoitu sokerisiirappi
kardemumma
kardoni
karhunlaukka
karhunvatukka
karitevoi
karitsa
karitsanliha
karpalo
karviainen
kasha
kassiakaneli
kastanja
kastike
kasvirasva
kasvisliemi
kasvismargariini
kasvismehu
kasviöljy
kataja
katajanmarja
katkarapu
katsuobushi
kaura
kaurahiutale
kaurajauho
kauralese
kauramaito
kefiiri
kehäkukka
keisarihummeri
keitetty muna
keksi
keltaevätonnikala
keltainen maissi
keltainen paprika
keltavahvero
kerma
kermakastike
kermavaahto
kesäkurpitsa
kesätryffeli
ketsuppi
kevytmaito
kiinankaali
kiivi
kikherne
kikhernejauho
kilohaili
kinkku
kirjolohi
kirkastettu voi
kirnupiimä
kirsch
kirsikka
kirsikkapyree
kirsikkatomaatti
kirveli
klementiini
klorella
koiralohi
koivunkantosieni
kokonainen muna
kolja
kombu
kongonkahvi
konjakki
kookos
kookoshiutale
kookosjauho
kookoskerma
kookosmaito
kookosrasva
kookossokeri
kookosvesi
kookosöljy
korianteri
korianterinlehdet
korianterinsiemen
korintti
korppujauho
koshersuola
kova juusto
krokantti
krutonki
kuiva valkoviini
kuivahiiva
kuivattu kookos
kuivattu luumu
kuivattu omena
kuivattu valkosipuli
kukkakaali
kultakuore
kumina
kumkvatti
kummeli
kuningatarhyytelö
kuningatarkampasimpukka
kuohuviini
kuorrute
kurkku
kurkuma
kurpitsa
kurpitsansiemen
kurpitsansiemenöljy
kurttukaali
kuskus
kutunjuusto
kvinoa
kvitteni
kylmäpuristettu auringonkukkaöljy
kyttyrälohi
laakerinlehti
lahna
lakka
lakritsi
lampaanjuusto
lampaanliha
lampaanmaito
langusti
lanttu
lasagne
lasinuudeli
lattapersikka
latva-artisokka
laventeli
lehmänmaito
lehmänmaitojuusto
lehmäpapu
lehtikaali
lehtisalaatti
lehtivihannes
leipä
leipäpuun hedelmä
leivinhiiva
leivinjauhe
levä
liemi
liha
lihapulla
likööri
limetti
limettimehu
limonadi
linssi
linssijauho
liperi
litsi
lohi
lohiöljy
lupiinit
luumu
luumukirsikkatomaatti
lähdevesi
lääkeaaloe
maa-artisokka
maapähkinä
maapähkinävoi
maapähkinäöljy
maasdamer
made
madeira
maissi
maissihiutale
maissijauho
maissinjyvä
maissisiirappi
maissisuurimo
maissitärkkelys
maissiöljy
maito
maitojauhe
maitorasva
maitosuklaa
maitotiiviste
maitotuote
majoneesi
makadamiapähkinä
makea hera
makea herajauhe
makean veden kala
makeutettu kondensoitu maito
makrilli
makrillifilee
mallas
mallasetikka
mallasjauho
malvázia
mandariini
mandariinin kuoret
mango
mangoldi
mangopyree
maniokki
mannasuurimo
mansikka
mansikkamehu
mansikkapyree
manteli
mantelihiutale
mantelitahna
maraschinolikööri
marenki
margariini
marinadi
marja
marja-aronia
marsala
marsipaani
mascarpone
mate
mauste
maustekastike
maustekrassi
mausteneilikka
maustepippuri
mausteseos
mehu
meirami
melassi
meloni
meriankerias
meriantura
meribassi
merikala
merikissa
merikrotti
merilevä
merilohi
merisalaatti
merisuola
meritursas
mesiangervo
miekkakala
mikrobiperäinen juoksute
minttu
mirabelle-luumu
mirin
miso
monterey jack
mozzarellajuusto
mukulaselleri
muna
munajauhe
munakas
munakoiso
munankeltuainen
munankeltuaisjauhe
munanvalkuainen
mungpapu
munster
murotaikina
muscat d'alexandrie
muskotinkukka
muskottipähkinä
musta oliivi
musta porkkana
musta porkkanamehu
musta tee
mustaherukka
mustajuuri
mustakitaturska
mustapapu
mustapippuri
mustatorvisieni
mustatryffeli
mustikka
myskikurpitsa
myskitursas
mysli
männynleppärousku
nacho
napolilainen vohveli
naudanliha
naudanlihaliemi
naudanrasva
nauris
nautaliivate
neitsytoliiviöljy
neitsytseesamiöljy
nektariini
nestemäinen savuaromi
neufchâtel
nieriä
nigari
niilinahven
niittysuolaheinä
nokkonen
nori
nougat
nurminahikas
nuudeli
ohra
ohrahiutale
ohrajauho
ohramallas
ohramallasjauho
ohramallassiirappi
ohraryyni
ohrasuurimo
ohukainen
oliivi
oliiviöljy
olut
omena
omenamehu
omenapyree
omenasiiderietikka
oregano
osteri
osterivinokas
paahdettu maapähkinä
palkokasvi
pallohuhtasieni
palmun sydän
palmurasva
palmusokeri
palmuöljy
palsternakka
panimohiiva
pannacotta
papaija
paprika
papu
parapähkinä
parboil-käsitelty riisi
parmesaani
parsa
parsakaali
partaturska
passata
passiohedelmä
pasta
pastöroitu kevytmaito
pastöroitu rasvaton maito
patagonianhoki
patonki
pecorino
pekaanipähkinä
pekoni
pellava
pellavansiemen
pellavansiemenjauho
pellavaöljy
penne
pepperoni
persikka
persikkapyree
persilja
peruna
perunahiutale
perunasose
perunatärkkelys
pesto
pihlajanmarja
piikkimakrilli
piimä
pikakahvi
pilkottu tomaatti
pillisipuli
pimento
pinaatti
pinaattikiinankaali
pinjansiemen
pinot noir
piparjuuri
piparkakku
piparminttu
piparminttuöljy
pippuri
pistaasipähkinät
pitaleipä
pitkäjyväinen riisi
pohjankatkarapu
pohjolanpunasimppu
pomelo
pomeranssi
porkkana
porkkanamehu
poro
porsaanfilee
porsaankylki
portviini
provolone
psylliuminsiemenkuori
puhvelinmaito
punaherukka
punainen cargo-riisi
punainen chili
punainen linssi
punainen paprika
punainen riisi
punainen rypälemehu
punaiset kidneypavut
punajuuri
punajuurimehu
punakaali
punakampela
punalohi
punarapu
punasikuri
punasipuli
punaviini
punaviinietikka
puolukka
puolukkahillo
puristemehu
purjo
puuvillansiemenöljy
pyree
pähkinä
päärynä
päärynämehu
päärynäpyree
raakaruokosokeri
raakasokeri
raclette
raejuusto
raffinoimaton merisuola
rahka
rakuuna
ranskankerma
rantakummeli
raparperi
rapsi
rapsiöljy
rasvaton lampaanmaito
rasvaton maito
rasvaton maitojauhe
ravintohiiva
ravioli
ravut
rawit-chili
red leicester
reine claude
remoulade
retiisi
ricotta
riisi
riisihiutale
riisijauho
riisilese
riisileseöljy
riisimuro
riisisiirappi
riisitärkkelys
riisiviinietikka
rohtokoisio
rohtopurasruoho
rohtorautayrtti
romanesco
rommi
rooibos
roomankumina
roomansalaatti
roquefort
roseepippuri
roseeviini
rosmariini
rouskut
ruis
ruishiutale
ruisjauho
ruiskaunokki
ruislese
ruismallas
ruistaikinanjuuri
ruohosipuli
ruokosokeri
ruokosokerimelassi
rusina
ruskeat pellavansiemenet
ruusukaali
ruusunmarja
ruusupapu
ruusuvesi
ryppylimetti
rypsi
rypäleensiemenöljy
rypälemehu
rypälesokeri
saago
saflori
safloriöljy
saksanpähkinä
saksanpähkinäöljy
salaatti
salaattisikuri
salami
salottisipuli
salvia
samppanja
sardelli
sardiini
sarviapila
sarviapilan siemen
sauce espagnole
sauternes
savupekoni
seepia
seesami
seesaminsiemen
seesamitahna
seesamiöljy
seitan
seiti
selja
seljankukka
seljanmarja
seljanmarjamehu
seljanmarjasiirappi
selleri
sellerinsiemen
sherry
siankieli
siankärsämö
sianliha
sianmaksa
sianniska
siemen
sieni
siideri
siiderietikka
siipikarja
siipikarjaliemi
siipikarjanliha
siirappi
siitake
sikaliivate
sikuri
silava
silli
siloendiivi
sinapinsiemen
sinappi
sinappijauhe
sinappikaali
sinihomejuusto
sinisarviapila
sinisimpukka
sipuli
sipulijauhe
sitrushedelmä
sitruuna
sitruunamehu
sitruunamehujauhe
sitruunamelissa
sitruunankuori
sitruunapippuri
sitruunaruoho
sitruunaöljy
smetana
soija
soijajauho
soijajuoma
soijakastike
soijapapu
soijaöljy
sokeri
sokeriherne
sokerijuurikas
sokerimaissi
sokerimassa
sokeriruoko
sokerisiirappi
soodavesi
spagetti
speculaas
spelttijauho
spelttivehnä
spirulina
suklaa
suklaajauhe
suklaapalat
sulttaanirusina
sumakki
suodatettu vesi
suola
suolaliemi
suolankukka
suolattu voi
surimi
suurimo
sydänsimpukat
särki
taaro
taateli
tagliatelle
tahini
tahmea riisi
taikina
taikinajuuri
taimen
takiaisenjuuri
tamarindi
tapioka
tapiokajauho
taskurapu
tattari
tattarihiutale
tattarijauho
tee
teehibiskus
tequila
tiikerikatkarapu
tilli
tillinsiemen
tilsit
timjami
tislattu vesi
tofu
tomaatti
tomaattikastike
tomaattikuutio
tomaattimassa
tomaattimehu
tomaattipyree
tomusokeri
tonnikala
tryffelit
tumma riisi
tumma riisijauho
tumma rommi
tumma suklaa
tummasargi
tuore muna
tuorejuusto
tursas
turska
tyrni
tyynenmerenosteri
tyynenmerensilli
tyynenmerenturska
tähtianis
tärkkelys
täysjyväjauho
täysjyväkaura
täysjyväkaurahiutale
täysjyväkaurajauho
täysjyväohra
täysjyväohrajauho
täysjyväruisjauho
täysjyväspelttijauho
täysjyvävehnä
täysjyvävehnähiutale
täysjyvävehnäjauho
täysjyvävehnärouhe
täysmaito
täysmaitojauhe
unikonsiemen
vaahterasiirappi
vadelma
vadelmamehu
vahakurpitsa
valkohytykkä
valkoinen maissi
valkoinen papu
valkoinen riisi
valkoinen sokeri
valkoinen suklaa
valkokaali
valkokala
valkokastike
valkokatkaravut
valkopippuri
valkosipuli
valkosipulijauhe
valkosipulipyree
valkotonnikala
valkotryffeli
valkoturska
valkoviini
valkoviinietikka
vanilja
vaniljajäätelö
vaniljasokeri
vaniljatanko
vasikanliha
vehnä
vehnägluteeni
vehnähiutale
vehnäjauho
vehnälese
vehnämallas
vehnämallasjauho
vehnänalkio
vehnätaikinanjuuri
vehnätärkkelys
verirousku
vermutti
vesi
vesikastanja
vesimeloni
vihannes
vihanneskrassi
viherminttu
viherpippuri
vihersipuli
vihreä chili
vihreä linssi
vihreä oliivi
vihreä paprika
vihreä papu
vihreä tee
vihreät herneet
viikuna
viini
viinietikka
viinirypäle
viiriäisenmuna
vilja
viljahiutaleet
viljajauho
viljelytuppisieni
villakuore
villiriisi
vinaigrette
vohveli
voi
voikukka
voipapu
voitatti
voiöljy
vuohenliha
vuohenmaito
vuonankaali
vähärasvainen kaakao
vähärasvainen kaakaojauhe
väkevä viini
väkiviinaetikka
välimerensimpukka
västerbotten-juusto
wakame
worcesterkastike
yrtit ja mausteet
yrtti
zinfandel
äyriäinen
öljy$names$),
    ('fr', $names$abricot
achillée millefeuille
agneau
agrume
ail
ail des ours
ail séché
airelle
airelle à gros fruits
algue
algue marine
amande
amaretto
amidon
amidon de froment
amidon de maïs
amidon de pois
amidon de pommes de terre
amidon de riz
anacardes
ananas
anchois
anchois commun
aneth
anis
anis étoilé
arachides
argousier
aronie
artichaut
ase fétide
ashwagandha
asperge
aspic
aubergine
avocat
avocat hass
avoine
avoine complète
aïoli
babeurre
bacon
baguette
baies
baies de genièvre
baies de goji
bambou
banane
bar commun
bar rayé
bardane
basilic
baudroie commune
beaufort aop
betterave
betterave rouge
betterave sucrière
beurre
beurre clarifié
beurre d'arachide
beurre de cacao
beurre de karité
beurre salé
bigarreaux
biscuit
bière
blanc d'œuf
blanc de poulet
blette
bleuet des champs
blé
blé amidonnier
blé complet
blé complet égrugé
blé dur
blé khorasan
bogue
boisson au soja
boisson à l'avoine
bok choy
bolet jaune
bouillon
bouillon de bœuf
bouillon de poulet
bouillon végétal
boulette de viande
boulghour
bourrache
boysenberry
brandy
brie
brioches
brocoli
brocoli chinois
brème commune
bœuf
cabernet sauvignon
cabillaud
cacahuètes grillées
cacao
cacao maigre
café
café arabica
café robusta
café soluble
calamar
camomille
camomille romaine
camomille sauvage
canard
canne à sucre
canneberge
cannelle
cannelle de chine
cannelle en poudre
capelan
carambole
cardamome
cardamome noire
cardon
carignan
carotte
carotte noire
caroube
carrelet
carré de porc
carthame
carvi
cassis
cerfeuil
cerise
champagne
champignon
champignon de paris
chapelure
chardonnay
chicorée
chicorée frisée
chicorée rouge
chicorée scarole
chinchard
chipotle
chlorella
chocolat
chocolat au lait
chocolat blanc
chocolat en poudre
chocolat noir
chorizo
chou
chou blanc
chou chinois
chou de bruxelles
chou frisé
chou romanesco
chou rouge
chou vert
chou-fleur
choucroute
châtaigne
châtaigne d'eau
ciboule
ciboulette
cidre
cinsault
citron
citron vert
citronnelle
clémentine
coing
colin d'alaska
colza
combava
comté
concombre
condiment
confiture d'airelle
confiture de lait
congre
coque
coriandre
couenne
courge
courge butternut
courge cireuse
courgette
couscous
crabe
crabe dormeur
cresson alénois
cresson de fontaine
crevette
crevette grise
crevette géante tigrée
crevettes nordiques
croûton
crème
crème aigre
crème de noix de coco
crème de sésame
crème fouettée
crème fraîche épaisse
crème glacée
crêpe
cumin
cumin noir
curcuma
curry
curry en poudre
cynorrhodon
câpre
cèpe
cèpe jaune des pins
cédrat
céleri
céleri-rave
céréale
cœur de palmier
datte
denté commun
dinde
dolique à oeil noir
dorade
dorade grise
dorade sébaste
dulse
durian
eau
eau de coco
eau de fleur d'oranger
eau de rose
eau de source
eau distillée
eau filtrée
eau gazeuse
edam
emmental
encornet géant
endive
escargot
espadon
essence de citron
estragon
farine
farine complète
farine complète d'orge
farine complète d'épeautre
farine d'amarante
farine d'arachide
farine d'avoine
farine d'avoine complète
farine d'orge
farine d'épeautre
farine de blé
farine de blé complète
farine de blé dur
farine de blé maltée
farine de céréales
farine de graines de caroube
farine de malt d'orge
farine de maïs
farine de pois
farine de pois chiche
farine de riz
farine de riz complet
farine de sarrasin
farine de seigle
farine de seigle complète
farine de soja
farine de tapioca
fenouil
fenugrec
feta
feuille de coriandre
feuille de laurier
figue
filet de dinde
filet de poitrine de poulet
filet de porc
filet de poulet
filets de maquereaux
flet
fleur d'oranger
fleur de sel
fleur de sureau
fleurs de carcadé
flocon d'avoine complet
flocon de pomme de terre
flocons d'avoine
flocons d'orge
flocons de blé
flocons de coco
flocons de céréales
flocons de seigle
flétan du groenland
foie de canard
foie de porc
fondant
fraise
fraise des bois
framboise
fromage
fromage blanc
fromage cheddar
fromage cottage
fromage de chèvre
fromage de vache
fromage frais
fromage gorgonzola
fromage à pâte dure
fromage à pâte persillée
fromage à raclette
fromages de brebis
fruit
fruit de la passion
fruit à pain
fruits de mer
fruits à coque
fucus
fumée liquide
fève
fève de soja
fèves de cacao
galanga
gardon
gaufre
gaufrette
gelée royale
genièvre
germe de blé
ghi
gin
gingembre
gingembre moulu
girofle
girolles
glace
glace à la vanille
glaçage
gluten
gluten de blé
gouda
gousse de vanille
goyave
graine
graine de carvi
graine de chia
graine de coriandre
graine de courge
graine de cumin
graine de fenouil
graine de fenugrec
graine de lin
graine de moutarde
graine de sésame
graines de céleri
graines de lin brun
graines de pavot
graines de tournesol
grains de maïs
graisse animale
graisse de canard
graisse de palme
graisse de poule
grana padano
gras de bœuf
gras de porc
grenache
grenade
griotte
grondin
gros pétoncle
groseille
groseille à maquereaux
gruyère
guarana
gâteaux
gélatine de bœuf
gélatine de porc
halloumi
hareng
haricot
haricot azuki
haricot d'espagne
haricot de lima
haricot marbré
haricot mungo
haricot noir
haricot rouge
haricot vert
haricots blancs
havarti
herbes de provence
hoki de nouvelle-zélande
homard
homard américain
homard européen
houblon
houmous
huile
huile d'arachide
huile d'argan
huile d'avocat
huile d'olive
huile d'olive extra vierge
huile d'olive vierge
huile de canola
huile de chia
huile de coco
huile de coton
huile de lin
huile de maïs
huile de menthe poivrée
huile de noix
huile de palme
huile de poisson
huile de pépins de courge
huile de pépins de raisin
huile de riz
huile de sal
huile de saumon
huile de soja
huile de sésame
huile de tournesol
huile de tournesol pressée à froid
huile vierge de sésame
huile végétale
huitre géante du pacifique
huître
jambon
jaune d'œuf
jaune d'œuf en poudre
jus
jus d'agave
jus d'ananas
jus d'orange
jus de betterave
jus de carotte
jus de carotte noire
jus de citron
jus de citron en poudre
jus de citron vert
jus de fraise
jus de framboise
jus de fruits
jus de légumes
jus de pamplemousse
jus de poire
jus de pomme
jus de raisin
jus de sureau
jus de tomate
kaki
kasha
katsuobushi
ketchup
kirsch
kiwi
kombu
kumquat
kéfir
lactaire délicieux
lactaire sanguin
lactosérum doux
lactosérum doux en poudre
lactosérum en poudre
lait
lait aigre
lait concentré non sucré
lait concentré sucré
lait de brebis
lait de bufflonne
lait de chèvre
lait de noix de coco
lait de vache
lait demi-écrémé
lait en poudre
lait en poudre écrémé
lait entier
lait entier en poudre
lait écrémé
lait écrémé condensé sucré
lait écrémé pasteurisé
laitue
laitue de mer
laitue iceberg
laitue romaine
langouste rouge
langoustine commune
lapin
lasagnes
lavande
lentille verte
lentilles
lentilles corail
levain
levain de blé
levain de seigle
levure
levure alimentaire
levure chimique
levure de bière
levure de boulanger
levure de riz rouge
lieu noir
limonade
lin
linguine
liqueur
litchi
livèche
longe de porc
lotte
loup de l'atlantique
lupin
légume
légume-feuille
légume-racine
légumineuse
maasdam
macis
madère
malt
malt d'orge
malt de blé
malt de seigle
malvoisie
mandarine
mandarine satsuma
mangue
manioc
maquereau
maquereau de l'atlantique
marasquin
marc
margarine
margarine végétale
marinade
marjolaine
mascarpone
massepain
matière grasse butyrique
matière grasse de noix de coco
matière grasse issue du tournesol
matière grasse lactique
matière grasse végétale
maté
mayonnaise
maïs
maïs blanc
maïs doux
maïs jaune
melon
melon cantaloup
melon miel
menthe
menthe poivrée
menthe verte
meringue
merlan
merlan bleu
merlu
merlu argentin
merlu blanc du cap
merlu commun
merlu du pacifique
miel
millet
mimolette
mirabelle
mirepoix
mirin
miso
monterey jack
morceaux de chocolat
morille
morille commune
morue de l'atlantique
morue du pacifique
moule
moule commune
moule méditerranéenne
mousseron
moutarde
moutarde de dijon
moutarde en poudre
mozzarella
moût
moût de raisin
muesli
munster
muscade
muscat d'alexandrie
myrtille
mâche
mélange d'épices
mélasse
mélasse de sucre de canne
mélisse
mûre
nachos
nameko
navet
navette
nectarine
nigari
niébé
noisette
noix
noix de cajou
noix de coco
noix de coco séchée
noix de macadamia
noix de muscade
noix de pécan
noix de saint-jacques
noix du brésil
nori
nougat
nougatine
nouilles
oignon
oignon en poudre
oignon rouge
oignon vert
oignons préfrits
olive verte
olives
olives noires
omble chevalier
omelette
orange
orange amère
oreilles de judas
orge
orge complète
orge germée
orge perlé
origan
ortie
oseille
pain
pain d'épices
pain pita
palourde
pamplemousse
panais
papaye
paprika
parmesan
pastèque
patate douce
peau de poulet
pecorino
pectine de fruit
penne
pepperoni
perche commune
perche du nil
persil
petit pétoncle
petit épeautre
petit-lait
pholiote changeante
pignon de pin
piment
piment d'espelette
piment de cayenne
piment de la jamaïque
piment rouge
piment œil d'oiseau
piments jalapeño
piments verts
pinot noir
pissenlit
pistache
plantain lancéolé
plaquebière
pleurotes
poire
poire beurré bosc
poire conférence
poire williams
poireau
pois
pois cassé
pois chiche
pois gourmand
pois mange-tout
pois vert
poisson
poisson blanc
poisson de mer
poissons d'eau douce
poivre
poivre blanc
poivre noir
poivre rose
poivre vert
poivron
poivron du piquillo
poivron jaune
poivron rouge
poivron vert
pomelo
pomme
pomme de terre
pomme séchée
porc
porto
potimarron
potiron
poudre d'ail
poudre de cacao
poudre de cacao maigre
poudre de levure
poulet
poulpe
poulpe commun
pousse de bambou
pousse de soja vert
produits laitiers
produits laitiers fermentés
provolone
prune
pruneau
présure
présure animale
présure microbienne
psyllium
pulpe d'orange
pulpe de soja
pulpe de tomate
purée
purée d'abricots
purée d'ail
purée de cerises
purée de fraise
purée de mangue
purée de pomme
purée de pomme de terre
purée de pêches
purée de tomate
pâte
pâte d'amande
pâte d'arachide
pâte de cacao
pâte de curry
pâte de noisette
pâte de sésame
pâtes alimentaires
pétales de blé complet
pétales de maïs
pêche
pêche plate
quark
quinoa
racine de persil
radis
raifort
raisin
raisin de corinthe
raisin rouge
raisin sec
raviole
red leicester
reine des prés
reine-claude
rhubarbe
rhum brun
ricotta
riz
riz basmati
riz blanc
riz brun
riz gluant
riz long grain
riz noir
riz rouge
riz sauvage
riz soufflé
romarin
rooibos
roquefort au lait cru de brebis
roquette
rouget
réglisse
sagou
saindoux
salade
salami
salsifis
sardine
sarrasin
sarriette
sauce
sauce aigre-douce
sauce au soja
sauce bolognaise
sauce béarnaise
sauce béchamel
sauce caramel
sauce chili
sauce espagnole
sauce pesto
sauce poisson
sauce rémoulade
sauce tomate
sauce worcestershire
sauce à la crème
sauge
saumon
saumon atlantique
saumon kéta
saumon rose du pacifique
saumon rouge
saumure
sauternes
scarole
seiche
seiche commune
seigle
seitan
sel
sel casher
sel de l'himalaya
sel gemme
sel iodé
sel marin
sel marin iodé
sel marin non raffiné
semoule
semoule de blé
semoule de blé dur
semoule de blé dur complète
semoule de maïs
shiitake
sirop
sirop d'agave
sirop d'ananas
sirop d'orge malté
sirop d'érable
sirop de caramel
sirop de maïs
sirop de riz
sirop de sucre
sirop de sucre caramélisé
smetana
soja
sole
sole commune
son d'avoine
son de blé
son de riz
son de seigle
sorbe
souci
spaghetti
spiruline
sprat
spéculos
sucre
sucre blanc
sucre brun
sucre de betterave
sucre de canne
sucre de canne brun
sucre de canne non raffiné
sucre de fleur de coco
sucre de palme
sucre de raisin
sucre glace
sucre muscovado
sucre non raffiné
sucre vanillé
sultanine
sumac
sureau
surimi
sésame
tacaud
tagliatelle
tamarin
tapioca
taro
tequila
thon
thon albacore
thon blanc
thon listao
thym
thé
thé noir
thé vert
tilsit
tofu
tomate
tomate cerise
tomate cerise allongée
tomate concassée
tomates cubées
topinambour
tournesol
trompettes de la mort
truffe
truffe blanche
truffe d'été
truffe noire
truite
truite arc-en-ciel
trémelle fucus
vanille
ventre de porc
vergeoise
vermouth
verveine
viande
viande d'agneau
viande de bœuf
viande de cerf
viande de cheval
viande de chèvre
viande de dinde
viande de lapin
viande de mouton
viande de porc
viande de poulet
viande de veau
viande de volaille
vin
vin blanc
vin de liqueur
vin marsala
vin mousseux
vin rosé
vin rouge
vinaigre
vinaigre balsamique
vinaigre d'eau-de-vie
vinaigre de cidre
vinaigre de cidre de pomme
vinaigre de malt
vinaigre de riz
vinaigre de vin
vinaigre de vin blanc
vinaigre de vin rouge
vinaigrette
vive
volaille
volvaire volvacée
västerbottensost
wakamé
wasabi
xérès
yaourt
zeste d'orange
zinfandel
échalote
écorce de citron
écorce de mandarine
écrevisse
écrevisse de louisiane
églefin
épeautre
épice
épices et plantes aromatiques
épinard
œuf
œuf bouilli
œuf de canard
œuf en poudre
œuf entier
œuf frais
œufs de caille
œufs de poules$names$),
    ('he', $names$אבוקדו
אבטיח
אבסינת
אבקת אפייה
אבקת בצל
אבקת חלב
אבקת חלב מלא
אבקת חלב רזה
אבקת סוכר
אבקת קקאו
אגוז
אגוז לוז
אגוז מוסקט
אגוז פיסטוק
אגוז פקאן
אגוזי מלך
אגס
אויסטר
אוכמנית
אוקרה
אורז
אורז בסמטי
אורז דביק
אורז חום
אורז יסמין
אורז לבן
אורז שחור
אזוביון
אזנונית יהודה
אטריות
אטריות אורז
איולי
איינקורן
אלבקור
אלוורה
אלתית
אלתית אדומה
אלתית דבשתית
אלתית צ'אם
אמנטל
אמרטו
אננס
אנשובי
אספרגוס
אפונה
אפרסמון
אפרסק
אפרסק שטוח
אצה
אצות
אצת קומבו
ארוניה
ארטישוק
ארטישוק ירושלמי
אריסה
אשכולית
בגט
בוטן
בויזנברי
בורגול
בזיליקום
בטטה
בייקון
ביסקוויט
ביצה
ביצה מבושלת
ביצת שליו
בלו ד'אוברן
במיה
בננה
בצל
בצל ולשי
בצל ירוק
בצל לבן קטן
בצל סגול
בצל שאלוט
בצק
בצק סוכר
בקלה אטלנטית
ברוקולי
ברוקולי סיני
ברי
בריוש
ברנדי
ברס בלו
בשר
בשר ארנבת
בשר הודו
בשר חזיר
בשר טלה
בשר סוס
בשר עוף
בשר עז
בשר צבי
ג'ין
גבינה
גבינה כחולה
גבינה לבנה
גבינת אדם
גבינת אסיאגו
גבינת בופור
גבינת גאודה
גבינת כבשים
גבינת מונטריי ג'ק
גבינת עזים
גבינת שמנת
גביעונית נאכלת
גהי
גוארנה
גורגונזולה
גזר
גזר לבן
גלוטן
גלידה
גלידת וניל
גלנגל
גמאי
גמבה
גמצוץ
גרגיר הנחלים
גרגירי חומוס
גרגרי ערער
גרוייר
גריסים
גרנאש
גרנה פדנו
גרעיני חמנייה
גרעיני תירס
דבש
דבשה
דג
דג זאב אטלנטי
דג חרב
דג לוקוס
דג סנדל
דגי מים מלוחים
דגי מים מתוקים
דגן
דובדבן
דובדבן מתוק
דוחן
דיונון הומבולדט
דיונון הרוקחים
דיונונים
דלורית
דלעת
דרדר כחול
הדרים
הווארטי
היביסקוס
הל
הרינג
ואקאמה
וואסאבי
וינגרט
וניל
ופל
ורמוט
זיגוג
זינפנדל
זית
זית קלמטה
זיתים שחורים
זנגביל
זרעי אניס
זרעי דלעת
זרעי חרדל
זרעי כוסברה
זרעי כמון
זרעי פרג
זרעי פשתן
זרעי צ'יה
חביתה
חביתית
חובצה
חומוס
חומעה מצויה
חומץ
חומץ אורז
חומץ בלסמי
חומץ מזוקק
חומץ תפוחים
חושחש
חזרזר
חזרת
חיטה
חיטת אמר
חיטת דורום
חילבה
חלב
חלב כבש
חלב סויה
חלב עיזים
חלב קוקוס
חלב רזה
חלב שיבולת-שועל
חלבון הביצה
חלומי
חלמון
חמאה
חמאה מזוקקת
חמאת בוטנים
חמאת קקאו
חמאת שיאה
חמוצית
חסה
חסה אייסברג
חסה רומית
חציל
חרדל
חרדל דיז'ון
חריע
טאלייטלה
טארו
טונה
טונה בשמן
טונה זהובה
טופו
טחינה
טלג'יו
טפיוקה
טקילה
טרגון
טרוטה
טרוטת עין-הקשת
טרכון
יין
יין אדום
יין לבן
יין לבן יבש
יין מבעבע
יין מדיירה
יין מחוזק
יין סוטרן
יין פורט
יין רוזה
ירק
ירק שורש
כבד אווז
כדור בשר
כוסברה
כוסמין
כוסמת
כורכום
כלורלה
כמהין
כמון
כרוב
כרוב אדום
כרוב כבוש
כרוב ניצנים
כרוב סיני
כרובית אלמוגים
כרישה
כשות
לארדון
לבבות דקל
לבן
לברק
לואיזה לימונית
לוביה
לובסטר
לובסטר אמריקני
לובסטרים קוצניים
לזניה
לחם
לחם זנגביל
ליבארו
ליים
לימון
לימונדה
לימונצ'לו
לינגוויני
ליצ'י
ליקר
ליקר שוקולד
לפת
לפתית
לשון חזיר
לתת
מאטה
מאלווזיה פינה
מאסדאם
מאצ'ה
מוזלי
מוסקט אלכסנדרוני
מוצרלה
מזון מלכות
מחית
מחית עגבניות
מחית תפוחי אדמה
מחמצת שאור
מי גבינה
מי ורדים
מי זהר
מי סודה
מי קוקוס
מיונז
מיורן
מים
מים מזוקקים
מינסטר
מיסו
מיץ אשכוליות
מיץ גזר
מיץ ענבים
מיץ פירות
מיץ תפוזים
מיץ תפוחים
מירין
מירפואה
מלבק
מלון גליה
מלח
מלח גס
מלח ים
מלח מועשר ביוד
מלח פלור דה סל
מליח אטלנטי
מליסה רפואית
מלפפון
ממרח שעועית מתוק
מנגו
מסקרפונה
מקצפת
מקרל
מרגז
מרגרינה
מרווה
מרלו
מרלוזה
מרסלה
מרסקינו
מרציפן
משחת קארי אדום
משמש
נאצ'וס
נוגט
נורי
נסיכת הנילוס
נענע
נענע חריפה
נקטרינה
סאגו
סויה
סוכר
סוכר דקלים
סוכר וניל
סוכר חום
סוכר לבן
סוכר קנים
סולת
סולת מחיטת דורום
סומאק
סורימי
סיידר
סייטן
סילבאנר
סירופ
סירופ סוכר
סירופ תירס
סלמון אטלנטי
סלמי
סלק
סלק סוכר
סלק עלים
סלרי
סמבוק שחור
סנט מור
ספגטי
ספירולינה
סרדין אירופי
סרטן
סרטן ביצות אדום
סרטני נהרות
סרפד
עגבנייה
עגבניית שרי
עדשים
עוגה
עולש
עוף
עירית
עלה דפנה
עלי גפן
עמילן
עמילן חיטה
עמילן תירס
עמילן תפוחי אדמה
ענב
ענבי שועל
ערמון
ערער מצוי
עשב לימון
עשבי פרובאנס
עשבי תיבול
עשן נוזלי
פול
פולי סויה
פונטינה
פורם ד'אמבר
פורצ'יני
פטה
פטי ורדו
פטל שחור
פטרוזיליה
פטריות כמהין לבנות
פטריית מאכל
פטריית שמפיניון
פינו נואר
פירורי לחם
פירות ים
פירות יער
פיתה
פלפל
פלפל אדום
פלפל אנגלי
פלפל חלפניו
פלפל לימון
פלפל סצ'ואן
פלפל עין הציפור
פלפל קאיין
פלפלת צ'ילי
פנה
פנקוטה
פסטה
פסטה מביצים
פסטו
פסיליום
פפאיה
פפרוני
פפריקה
פקורינו
פרובולונה
פרי
פריחת התפוז
פריקה
פרמזן
פתי בר
פתיתי שיבולת שועל
צ'אר ארקטי
צ'דר
צ'וריסו
צ'יפוטלה
צ'רביל
צימוק
צימוקי סולטנה
ציפורן
ציר
ציר בשר
צלפים
צנובר
צנון
קאנל
קאשה
קברנה סוביניון
קברנה פראן
קולורבי
קומקוואט
קונגר אירופי
קונטה
קוסקוס
קוקוס
קורנית
קטניות
קטשופ
קיווי
קייל
קימל
קינואה
קינמון
קינמון אמיתי
קינמון כסיה
קירשווסר
קישוא
קלאם
קליפת לימון
קלמנטינה
קלמרי
קמח
קמח אורז
קמח דגנים
קמח חומוס
קמח חיטה
קמח כוסמין
קמח סויה
קמח שיבולת שועל
קמח שיפון
קמח תירס
קממבר
קנה סוכר
קנטל
קסאווה
קפה
קפה נמס
קפה ערביקה
קפה רובוסטה
קפיר
קצואובושי
קקאו
קרוטונים
קרוטן דה שביניול
קרח
קריניאן
קרם פרש
קרמבולה
רביולי
רבלושון
רוזמרין
רוטב
רוטב אספניול
רוטב בולונז
רוטב ביארנז
רוטב בשאמל
רוטב ווסטרשייר
רוטב חמוץ-מתוק
רוטב סויה
רוטב עגבניות
רוטב צ'ילי
רוטב רמולד
רויבוש
רום לבן
רוקט
רוקמדור
רוקפור
ריבת חלב
רימון
ריקוטה
רקלט
שבלול
שברי שוקולד
שום
שום בר
שומן דקלים
שומן חזיר
שומן מן החי
שומן עוף
שומן צמחי
שומר
שומשום
שוקולד
שוקולד חלב
שוקולד לבן
שוקולד מריר
שורטברד
שורש סלרי
שוש קירח
שזיף
שזיף מיובש
שחליים תרבותיים
שיבוט אלסקה
שיבולת שועל
שינן רפואי
שיפון
שיראז
שמיר
שמן
שמן אבוקדו
שמן ארגן
שמן בוטנים
שמן דגים
שמן דקלים
שמן זית
שמן זית כתית מעולה
שמן זרעי דלעת
שמן זרעי ענבים
שמן חמניות
שמן כותנה
שמן לפתית
שמן מן הצומח
שמן מנטה חריפה
שמן סובין אורז
שמן סויה
שמן פשתן
שמן קוקוס
שמן שומשום
שמן שומשום טהור
שמן תירס
שמנת
שמנת חמוצה
שמפניה
שמרי אורז אדום
שמרי בירה
שמרים
שמרים תזונתיים
שעועית
שעועית אזוקי
שעועית ירוקה
שעועית מש
שעורה
שקד
שרדונה
שרי
שרימפ
תבלין
תבלין קארי
תה
תה ירוק
תה שחור
תורמוס
תות שדה
תירס
תמלחת
תמנון
תמר
תמר מג'הול
תמרי
תמרינדי
תפוז
תפוח
תפוח אדמה
תפוח מיובש
תרד
תרנגול הודו$names$),
    ('hi', $names$अंगूर
अंगूरफल
अंडे की ज़र्दी
अंडे की सफेदी
अखरोट
अजमोद
अज़ुकी बीन्स
अटलांटिक कॉड
अटलांटिक बांगड़ा
अटलांटिक वोल्फिश
अटलांटिक सामन
अण्डा
अदरक
अनार
अपरिष्कृत समुद्री नमक
अमरूद
अमेरिकी झींगा मछली
अरबी
अलसी
अलसी का तेल
अश्वगंधा
आइसक्रीम
आटा
आड़ू
आम
आर्कटिक चार
आर्टीचोक
आलू
आलू का भर्ता
आलू बुख़ारा
आलूबालू
आसुत जल
इमली
इलायची
इसबगोल
उत्तरी झींगा
उत्तरी प्रशांत हेक
उबले हुए अंडे
एंडिव
एओली
एवोकाडो
ऑक्टोपस
ऑमलेट
ऑयस्टर मशरूम
ऑलस्पाइस
कनेल
कपास के बीज का तेल
कम वसा वाला दूध
कमरख
करी पाउडर
काष्‍ठफल
किशमिश
कीवी फल
कुट्टू का आटा
कुम्हड़ा
कुसकुस
कुसुम
कुसुम का तेल
कूटू
कृष्णाफल
केक
केकड़ा
केचप
केला
कैक्टस
कैनोला
कैपलिन
कैमोमाइल
कैरावे बीज
कैलेंडुला
कॉफ़ी
कॉमन ऑक्टोपस
कॉमन डेंटेक्स
कॉमन सोल
कोको
कोको पाउडर
क्रीम
क्रीम सॉस
क्रेप
क्रेम फ़्रेश
क्रैनबेरी
क्लोरेला
क्विनोआ
खट्टा पालक
खपली गेहूँ
खमीर
खरगोश का मांस
खरबूजा
खाद्य खुम्ब
खारे पानी की मछली
खुबानी
गन्ना
गन्ने की चीनी
गांठगोभी
गाजर
गुआराना
गुच्छी मशरूम
गुलमेंहदी
गुलाब जल
गुलाबी काली मिर्च
गुलाबी सामन
गूज़बेरी
गेहूँ
गेहूं का आटा
ग्रीष्मकालीन ट्रफ़ल
ग्लूकोज़
घी
घृत कुमारी
चक्रफूल
चना
चपटा आड़ू
चम सामन
चाय
चार्ड
चावल
चावल का आटा
चावल की भूसी का तेल
चावल के नूडल्स
चिया के बीज
चीज़
चीनी दालचीनी
चीनी बंदगोभी
चीनी सिंघाड़ा
चुकंदर
चुकंदर के पत्ते
चैंटरेल मशरूम
चॉकलेट
चॉकलेट लिक्यर
छाछ
छाना
जंगली तिल का तेल
जंगली लहसुन
जई
जई का दूध
जई के चपटे दाने
जड़ वाली सब्ज़ियाँ
जल
ज़ावरक्राउट
ज़ुकिनी
जायफल
जिन
जीरा
जैतून का तेल
जैस्मिन राइस
जौ
जौ माल्ट सिरप
झींगा मछली
टकीला
टमाटर
टमाटर की चटनी
टर्की का मांस
टैपिओका
टोफ़ू
ट्रफल
डबलरोटी
डार्क चॉकलेट
तत्क्षण कॉफी
तरबूज
तलवार मछली
ताड़ का तेल
ताल्यातेल्ले
ताहिनी
तिल
तिल का तेल
तेंदू
तेज पत्ता
तेल
दक्षिण अफ़्रीकी हेक
दलिया
दालचीनी
दुग्ध-उत्पाद
दूध
धनिया
धारीदार बास
नाचोज़
नारियल
नारियल का दूध
नारियल तेल
नारियल पानी
नाशपाती
नींबू
नींबू का ज़ेस्ट
नींबू का रस
नींबू पाउडर
नील पर्च
नीली व्हाइटिंग
नूडल
पनीर
पपरिका
पपीता
पान्ना कोत्ता
पालक
पास्ता
पिकिलो मिर्च
पिपरमिंट
पीटा ब्रेड
पीनट बटर
पुआल मशरूम
पुदीना
पेठा
पेपरोनी
पेस्तो
पैटागोनियन ग्रेनेडियर
पैसिफ़िक कॉड
पोर्क का छिलका
पोषण यीस्ट
पोस्ता दाना
प्याज
प्याज का अचार
प्याज़ का पाउडर
प्रशांत सीप
प्रोवोलोने
फल
फली
फ़ेता
फूलदार तुलसी
फ्रीकेह
बंद गोभी
बकला
बड़ी इलायची
बर्फ़
बाजरा
बादाम
बासमती चावल
बिच्छू बूटी
बिस्कुट
बीज
बेकर्स यीस्ट
बेकिंग पाउडर
बेरनेस सॉस
बेल्जियन एंडिव
बेशामेल
बेसन
बेसिल
बैंगन
बोरेज
बोलोन्येज़े
ब्रसेल्स स्प्राउट्स
ब्रांडी
ब्राउन शुगर
ब्रियोश
ब्री चीज़
ब्रीम मछली
ब्रेडफ्रूट
ब्रोकली
ब्लूबेरी
ब्लैक टी
ब्लैक सीब्रीम
भिंडी
भूरा चावल
मंड
मकाडामिया मेवा
मक्का
मक्खन
मछली
मछली का तेल
मटर
मधु
मरुआ
मलाई पनीर
मसाला
मसूर
मांस का शोरबा
माचा
मार्जरीन
मार्जिपन
माल्ट
मिरप्वा
मिराबॅल आलू बुख़ारा
मिर्च
मीरीन
मुर्गे का मांस
मूँग
मूँगफली
मूंगफली का आटा
मूंगफली का तेल
मूली
मेथी
मेमने का मांस
मेयोनेज़
मोत्ज़ारेला
यखनी
यष्टिमधु
यूरोपीय कांगर
यूरोपीय पर्च
यूरोपीय सीबास
येलोफ़िन ट्यूना
रब्लोशों
रविओली
रसभरी
राई का खट्टा आटा
राई का चोकर
रिकोत्ता
रेनबो ट्राउट
रेपसीड तेल
रोमेन सलाद पत्ता
लज़ान्या
लहसुन
लाल चावल
लाल पत्ता गोभी
लाल प्याज
लीची
लेमन ग्रास
लेमन बाम
लेमन वर्बेना
लैवेंडर
लोबिया
लौंग
वनस्पति तेल
वनीला आइसक्रीम
वनीला चीनी
वसाबी
विलियम्स नाशपाती
वूस्टर्शर सॉस
वेल्श प्याज़
वैनिला
वॉफ़ल
व्हाइटिंग
शकरकन्द
शतावर
शराब
शर्करा
शलजम
शाहजीरा
शीया मक्खन
शीरा
शैम्पेन
शैवाल
श्वेत बटन खुम्ब
संतरा
सफ़ेद काली मिर्च
सफेद चावल
सफेद चीनी
सफेद चॉकलेट
सफेद मूसली
सब्ज़ी का शोरबा
समुद्रफेनी
समुद्री नमक
समुद्री शैवाल
सरसों
सरसों का बीज
साधारण नमक
साबूदाना
सामान्य फलियाँ
सालन
सिचुआन मिर्च
सिरका
सीप
सुल्ताना
सूजी
सूरजमुखी के बीज
सेब
सेब का सिरका
सेलरी बीज
सेलेरियाक
सेवॉय पत्तागोभी
सॉकाई सैल्मन
सॉय सॉस
सॉस
सोआ
सोडा वाटर
सोया दूध
सोयाबीन
सोयाबीन तेल
सौंफ
स्किपजैक ट्यूना
स्क्विड
स्ट्रॉबेरी
स्थलीय घोंघा
स्नैप सेम
स्पगैटी
स्पेल्ट गेहूँ
स्मेताना
हम्बोल्ट स्क्विड
हरा प्याज
हरी चाय
हरी फलियाँ
हरीसा
हलूमी
हल्दी
हालापेन्यो
हींग
हुम्मुस
हेज़लनट
हैडॉक
हॉर्सरैडिश$names$),
    ('hr', $names$adzuki grah
alge
aljaška kolja
američka brusnica
američki jastog
ananas
anis
arganovo ulje
argentinski oslić
aronija
artičoka
ashwagandha
atlantska haringa
atlantski bakalar
atlantski losos
atlantski vuk
avokado
badem
baget
bakalar
bakalarka
balzamični ocat
banana
basmati riža
batat
bešamel umak
bijela riba
bijela riža
bijela tuna
bijela čokolada
bijeli grah
bijeli kukuruz
bijeli kupus
bijeli papar
bijeli rum
bijeli tartuf
bijeli vinski ocat
bijeli šećer
bijelo pšenično brašno
bijelo vino
biljna mast
biljni margarin
biljno ulje
biskvit
bivolje mlijeko
bjelanjak
blitva
bob
bobica kleke
bobičasto voće
bodorka
bolognese umak
boražina
borovnica
bosiljak
brancin
brazilski orah
brašno
brašno od amaranta
brašno od cjelovitog zrna pira
brašno od graška
brašno od ječmenog slada
brašno od kikirikija
brašno od sjemenki rogača
brašno od slanutka
brašno od tapioke
breskva
brie
brokula
brusnica
bujon
bukovača
bulgur
bundeva
butternut tikva
bučine koštice
bučino ulje
béarnaise umak
celer
celerov korijen
celerov list
chardonnay
cheddar
cherry rajčica
chia sjemenke
chia ulje
chlorella
cijelo jaje
cijepani grašak
cikla
cimet
cimet u prahu
cinsaut
citrus
cjelovite pšenične pahuljice
crljenak
crna mrkva
crna riža
crne masline
crni grah
crni kardamom
crni kim
crni korijen
crni ljetni tartuf
crni papar
crni ribiz
crni tartuf
crni vinski ocat
crni čaj
crno vino
crnooki grašak
crvena cikla
crvena kuri tikva
crvena leća
crvena paprika
crvena riža
crvena riža s kvascem
crvene papričice
crveni grah
crveni kupus
crveni luk
crveni močvarni rak
crveni papar
crveni radič
crveni ribiz
crveni vinski ocat
crveno grožđe
curry pasta
cvijet bazge
cvijet hibiskusa
cvijet soli
cvjetača
dagnja
datulja
dehidrirani kokos
destilirana voda
deverika
dijonski senf
dimljena crvena paprika
dimljena paprika
dimljena slanina
dinja
divlja jagoda
divljač
divovska tigrasta kozica
divovska tikva
djelomično obrano mlijeko
djevičansko maslinovo ulje
djevičansko ulje od sezama
domaća kobasica
dragun
dulse
dunja
durian
durum pšenica
durum pšenično brašno
dvozrna pšenica
džem od brusnica
džem od marelica
ekspandirana riža
ekstra djevičansko maslinovo ulje
ekstrudirana riža
ementaler
endivija
espagnole umak
espelette čili papričica
europski inćun
europski jastog
europski oslić
feferoni
feta
file pilećih prsa
file skuše
filtrirana voda
fondan
fromage blanc
fukus
gai lan
galangal
gazirana voda
ghee
gin
glatko brašno
glazura
gljiva kikurage
gljive
gluten
goji
gorka naranča
gorušica
gouda
govedina
goveđa juha
goveđa mast
goveđa želatina
goveđe meso
goveđi temeljac
grah
grah mahunar
grah trešnjevac
grah trkač
grašak
grdobina mrkulja
grejp
grejpfrut
grenache
grenlandski halibut
grgeč
griz
grožđani šećer
grožđe
grožđice
grčki jogurt
guarana
guava
halloumi
haringa
hass avokado
havarti
heljda
heljdina prekrupa
heljdino brašno
himalajska sol
hladetina
hladno prešano suncokretovo ulje
hlap
hmelj
hobotnica
horasanska pšenica
hranjivi kvasac
hren
hrenovka
humboldtova lignja
iglun
indijski oraščići
instant kava
integralna krupica durum pšenice
integralna zob
integralni ječam
integralno brašno
integralno ječmeno brašno
integralno pšenično brašno
integralno raženo brašno
integralno zobeno brašno
inćun
ispareno mlijeko
iverak
iverak zlatopjeg
izdanak bambusa
izdanak mungo graha
izvorska voda
jabuka
jabučni ocat
jabučno vino
jagoda
jaja u prahu
jaje
jakobova kapica
jalapeno papričica
janjetina
jarebika
jastog
javorov sirup
jednozrna pšenica
jestive gljive
jestivi rak
jetrene okruglice
ječam
ječmena prekrupa
ječmene pahuljice
ječmeni slad
ječmeno brašno
jodirana sol
jogurt
judino uho
juha od povrća
junetina
juneće meso
južnoafrički oslić
kadulja
kaffir limeta
kajenski papar
kajmak
kakao
kakao maslac
kakao u prahu
kakaova masa
kalifornijska pastrva
kamena sol
kamenica
kamilica
kanola ulje
kantar
kapari
kapelin
karambola
karamel sirup
karamel umak
karamelizirani šećer
karamelni šećerni sirup
kardamom
karfiol
katsuobushi
kava
kava robusta
kefir
kelj
kelj pupčar
kesten
kečap
kikiriki
kim
kineski hibiskus
kineski jam
kineski kupus
kisela voda
kiseli krastavac
kiseli kupus
kiselo mlijeko
kiselo tijesto
kiselo vrhnje
kiselo zelje
kivi
klementina
klinčić
kokos
kokosov šećer
kokosova mast
kokosova voda
kokosove pahuljice
kokosovo mlijeko
kokosovo ulje
kokoš
kokošje jaje
komorač
koncentrat rajčice
konjsko meso
konzervirana rajčica
konzervirani kukuruz
končara
kopar
kopriva
kora mandarine
kore za savijaču
korijander
korijen celera
korijen peršina
korintske grožđice
kovrčava endivija
kozica
kozje meso
kozje mlijeko
kozji sir
koštice marelice
krastavac
krasuljica
kravlje mlijeko
kravlji grah
kravlji sir
krem sir
kremasti jogurt
krokant
kruh
krumpir
krumpirov škrob
krumpirove pahuljice
krupica durum pšenice
kruška
krušne mrvice
krušni krutoni
kuhano jaje
kukuruz
kukuruz šećerac
kukuruzne pahuljice
kukuruzni griz
kukuruzni sirup
kukuruzni škrob
kukuruzno brašno
kukuruzno ulje
kulen
kumin
kumkvat
kunić
kupina
kupus
kurkuma
kus-kus
kvasac
kvasac u prahu
kvinoja
lanene sjemenke
laneno ulje
lavanda
lazanje
led
ledena salata
leća
lignja
liker
likersko vino
lima grah
limeta
limun
limun u prahu
limunada
limunov sok
limunova korica
limunovo ulje
limunska trava
lisička
lisnato tijesto
list korijandra
liči
ljekoviti maslačak
ljepljiva riža
ljetni vrganj
lješnjak
ljupčac
ljuta paprika
ljuti umak
ljutika
losos
lososovo ulje
lovor
lovorov list
lubenica
lubin
luk
luk u prahu
lupin
macis
madeira
mahunarke
mahune
mahune vanilije
majoneza
majčina dušica
mak
makadamijski orah
makovnjača
malina
malvazija
mandarina
mango
manioka
manić
marakuja
maraschino
marcipan
marelica
margarin
marinada
marsala
mascarpone
maslac
maslac od badema
maslac od kikirikija
maslačak
masline
maslinovo ulje
mate čaj
matična mliječ
matičnjak
matovilac
mažuran
med
medenjak
mediteranska dagnja
medna dinja
medvjeđi luk
melasa
melasa šećerne trske
meso
meso peradi
meso pilećih prsa
metvica
mikrobno sirilo
mileram
mineralna voda
mirin
miso
mješavina začina
mladi krumpir
mladi luk
mladi sir
mladi špinat
mlaćenica
mlijeko
mlijeko u prahu
mliječna mast
mliječna čokolada
mljevena govedina
mljevena junetina
mljevena kava
mljevena paprika
mljevena svinjetina
mljeveni bademi
mljeveni cimet
mljeveni crni papar
mljeveni lješnjaci
mljeveni mak
mljeveni orasi
mljeveni đumbir
mljeveno meso
monterey jack
morska riba
morska salata
morska sol
morska trava
morski list
morski plodovi
mozzarella
močvarna jagoda
mošt
mošt grožđa
mrkva
muesli
mungo grah
munster
muscovado
muškat
muškat aleksandrijski
muškatni oraščić
nachos
nameko
napolitanka
nar
naranča
narančin sok
narančina korica
nektarina
nerafinirana morska sol
nerafinirani šećer
neven
nigari
nilski grgeč
nugat
obična borovica
obična hobotnica
obična kiselica
obična sipa
obični smrčak
obični stolisnik
obrano mlijeko
ocat
odmašćeni kakao
ogrozd
okara
omlet
orada
orah
orahovo ulje
origano
oslić
ovčetina
ovčje mlijeko
oštro brašno
pacifička kamenica
pacifički bakalar
pahuljice od žitarica
pak choi
palačinka
palenta
palmin šećer
palmina mast
palmino ulje
panceta
papaja
papalina
papar
paprena metvica
paprika
parmezan
pasirana rajčica
pasji trn
pasta od badema
pasta od kikirikija
pasta od lješnjaka
pasta od sezama
pastrnjak
pastrva
patka
patlidžan
pačja jetra
pačja mast
pačje jaje
paški sir
pecorino
pekan orasi
pekarski kvasac
pekmez od šljiva
pelat
penne
perad
peršin
pesto
piletina
pileća jetra
pileća juha
pileća krilca
pileća prsa
pileće kožice
pileće meso
pileći batak
pileći file
pileći temeljac
pileći zabatak
pileći zabatak bez kosti
piment
pinjole
pinot crni
piquillo paprika
pire
pire krumpir
pire od breskve
pire od jabuka
pire od jagoda
pire od manga
pire od marelica
pire od češnjaka
pirovo brašno
piskavica
pistacija
pita
pita kruh
pivo
pivski kvasac
pišmolj
plava dagnja
plava piskavica
plavi grenadir
plavi sir
poriluk
porto
potočarka
povrtna juha
povrtni temeljac
povrće
pravi pir
prašak za pecivo
prepeličja jaja
prethodno prženi luk
proklijali ječam
prokulica
proso
provansalsko začinsko bilje
provolone
pročišćeni maslac
prugasta tuna
prugasti bas
pršut
prženi kikiriki
psyllium ljuskice
puding od vanilije
pulpa naranče
pulpa rajčice
puran
pureće meso
pureći file od prsa
puž
pšenica
pšenična krupica
pšenična prekrupa od cjelovitog zrna
pšenična trava
pšenične mekinje
pšenične pahuljice
pšenični slad
pšenični škrob
pšenično brašno
pšenično kiselo tijesto
pšenično sladno brašno
quark sir
rabarbara
radič
rajčica
rak
rakija od komine
ravioli
ravna breskva
različak
račići
raž
ražene mekinje
ražene pahuljice
raženi slad
raženo brašno
raženo kiselo tijesto
remulade umak
repa
repica
repičino ulje
rezanci
riba
ribani sir
riblje ulje
riblji temeljac
riblji umak
ricotta
riža
riža dugog zrna
rižin ocat
rižin sirup
rižin škrob
rižino brašno
rogač
romanesco brokula
roquefort
rotkvica
ruj
rujnica
rukola
ružina vodica
ružičasti losos
ružičasti papar
ružičasto vino
ružmarin
sago
salama
salamura
salata
salata kristalka
sauternes
sejtan
sezam
sezamovo ulje
shiitake
sipa
sir
sir edamer
sir grana padano
sir od ovčjeg mlijeka
sirilo životinjskog podrijetla
sirni namaz
sirup
sirup od agave
sirup od ananasa
sirup od ječmenog slada
sirutka
sirutka u prahu
sivi škampi
sjeckana rajčica
sjeckani orasi
sjeme
sjeme celera
sjeme kima
sjeme komorača
sjeme korijandra
sjeme piskavice
sjemenke gorušice
sjemenke sezama
sjemenke smeđeg lana
sjeverna kozica
sjevernopacifički oslić
skuša
slad
sladni ocat
sladoled
sladoled od vanilije
slamnata gljiva
slani maslac
slanina
slanutak
slatka paprika
slatka sirutka
slatka sirutka u prahu
slatka trešnja
slatki korijen
slatko vrhnje
slatko-kiseli umak
slatkovodne ribe
smeđa riža
smeđi šećer
smeđi šećer od šećerne trske
smokva
smrčci
snježni grašak
sockeye losos
soda bikarbona
sojino brašno
sojino mlijeko
sojino ulje
sojino zrno
sok
sok od agave
sok od bazge
sok od cikle
sok od grejpa
sok od grožđa
sok od jabuke
sok od jagoda
sok od kruške
sok od limete
sok od limuna
sok od maline
sok od mrkve
sok od naranče
sok od povrća
sok od rajčice
sol
sol za kiseljenje
speculaas
spirulina
srce palme
srdela
suha kobasica
suhe brusnice
suhe smokve
suhe šljive
suhi kvasac
sultanija
suncokret
suncokretova mast
suncokretove sjemenke
suncokretovo ulje
sušena rajčica
sušene jabuke
sušeni bosiljak
sušeni origano
sušeni češnjak
svinjetina
svinjska jetra
svinjska lopatica
svinjska mast
svinjska potrbušina
svinjska rebra
svinjska želatina
svinjski but
svinjski file
svinjski kare
svinjski vrat
svinjsko meso
svježa jaja
svježa metvica
svježi bosiljak
svježi kvasac
svježi peršin
svježi sir
tahini
tamarind
tamna čokolada
tamni rum
tapioka
taro
tartuf
tekući dim
teletina
teleći but
tequila
tijesto
tikvica
tilsit
timijan
tjestenina
tofu
trajno mlijeko
trešnja
tuna
tunjevina
tvrdi sir
ugor
ugušćeno zaslađeno mlijeko
ulje
ulje od avokada
ulje od kikirikija
ulje od rižinih mekinja
ulje od sjemenki grožđa
ulje od sjemenki pamuka
ulje peperminta
umak
umak od rajčice
umak od soje
umak od vrhnja
uskolisni trputac
vafel
vanilija
vanilin šećer
velika kapica
vilin klinčac
vinaigrette
vinjak
vino
vinski ocat
višnja
vlasac
voda
vodeni kesten
voćni pektin
voštana tikva
vrbena
vrganj
vrhnje
vrhnje od kokosa
vrhnje za kuhanje
vrhnje za šlag
vrtna kreša
västerbotten sir
wasabi
worcester umak
začinska paprika
zelena leća
zelena paprika
zelena salata
zelena čili papričica
zelene masline
zeleni papar
zeleni čaj
zelje
zečje meso
zimski luk
zmijina trava
zob
zobene mekinje
zobene pahuljice
zobene pahuljice od cjelovitog zrna
zobeno brašno
zobeno mlijeko
zrnati sir
zrno kukuruza
zrno riže
zubatac
zvjezdani anis
čaj
čajna kobasica
češnjak
češnjak u prahu
čili
čičak
čičoka
čokolada
čokolada za kuhanje
čokoladne kapljice
čubar
čvarci
đumbir
šafran
šafranika
šampanjac
šampinjon
šareni grah
šeri
šećer
šećer od šećerne repe
šećer od šećerne trske
šećer u prahu
šećerna repa
šećerna trska
šećerni posip
šećerni sirup
šipak
širokolisna endivija
škamp
školjka
škrob
škrob od graška
šljiva
šljiva mirabela
šljivovica
špageti
šparoga
špek
špinat
šunka
žumanjak
žumanjak u prahu
žuta paprika babura
žuti kukuruz$names$),
    ('hu', $names$abszint
agavélé
agávészirup
aioli szósz
alakor
alaszkai tőkehal
algák
alma
almabor
almaecet
almalé
almapüré
amerikai tőzegáfonya
ananász
arab kávé
arborio rizs
argánolaj
articsóka
atlanti tőkehal
avokádó
avokádóolaj
azukibab
babérlevél
baguette
balzsamecet
bambuszrügy
banán
barna basmati rizs
barna cukor
barna gyűrűstinóru
barna lencse
barna nád kockacukor
barna nádcukor
barna rizs
barnarizsliszt
baromfi
baromfihús
baromfizsír
basmati rizs
bazsalikom
beaufort sajt
beluga lencse
besamel
bimbós kel
birkahús
birsalma
bivalytej
bodorka
bogyó
bolognai szósz
bor
bordáskel
borecet
borjú
borjúhús
borjúmáj
borjúzsír
borpárlat
bors
borsmenta
borsmentaolaj
borsmustár
borsó
borsóliszt
borágó
borókabogyó
brie
brokkoli
bulgur
burgonya
burgonyakeményítő
burgonyapüré
bárány
bárányhús
béarni mártás
búza
búzacsíra
búzadara
búzaglutén
búzakeményítő
búzakorpa
búzaliszt
búzamaláta
búzamalátaliszt
búzapelyhek
búzavirág
bűzös husáng
camargue rizs
camelina olaj
camembert
carnaroli rizs
cayennebors
ceyloni fahéj
chardonnay
cheddar
chia olaj
chipotle
chorizo
cikória
cirok
citrom
citromfű
citromlé
citromolaj
citromverbéna
citrus
cognac
comté sajt
cotija
cottage sajt
csalán
csapósügér
csemegekukorica
csendes-óceáni osztriga
cseresznye
csicseriborsó
csicsóka
csiga
csilipaprika
csillagfürt
csillagfürtliszt
csillaggyümölcs
csillagánizs
csipkebogyó
csirke
csirkehús
csokoládé
csokoládélikőr
császárszalonna
csíkos sügér
csíkoshasú tonhal
csípős paprika
csíráztatott árpa
csökkentett zsírtartalmú kakaó
cukkini
cukor
cukormáz
cukornád
cukorrépa
cukorszirup
curry
curry por
cékla
céklalé
dara
datolya
datolyaparadicsom
desztillált víz
disznóparéjliszt
disznózsír
dió
diófélék
dióolaj
durumbúza
durumbúzadara
durumbúzaliszt
dévérkeszeg
ecet
edamame szója
edami
egres
egész tojás
ehető gomba
ehető kékkagyló
ementáli
endívia
eper
eper ízesítésű krém
eperlé
eperpüré
erdei szamóca
erős fűszerpaprika
európai homoktövis
európai homár
európai horgászhal
európai languszta
extra szűz olívaolaj
fahéj
farkassügér
fehér balzsamecet
fehér basmati rizs
fehér csillagfürt
fehér csokoládé
fehér cukor
fehér kinoa
fehér kukoricaliszt
fehér lágysajt
fehér nádcukor
fehér rizs
fehér rum
fehérbor
fehérborecet
fehérbors
fehérhagyma
fejes káposzta
fekete bodza
fekete jázminrizs
fekete lencse
fekete ribizli
fekete rizs
fekete tea
fekete tőkehal
fekete vadrizs
feketebab
feketebors
feketegyökér
felesborsó
fenyőmag
fermentált tejtermékek
fetasajt
finomítatlan nádcukor
finomítatlan tengeri só
fodormenta
fodros kel
fokhagyma
fokhagymapor
fokhagymapüré
foltos tőkehal
folyékony cukor
fontina
forrásvíz
forrázott hosszú szemű barnarizs
forrázott hosszú szemű rizs
forrázott rizs
francia fehérbor
francia szarvasgomba
francia tőkehal
francia vörösbor
friss tejszín
friss tojás
friss vaj
félig sózott vaj
földimogyoró
földimogyoró-olaj
füst ízű só
füstaroma
füstölt bacon
főtt tojás
főzeléklencse
főzőtejszín
fűszer
fűszerek
fűszerkömény
fűszerpaprika-őrlemény
gabona
gabonaliszt
gabonapehely
galangál
garnéla
gesztenye
ghí
gin
glutén
gofri
goji bogyó
gorbusalazac
gouda sajt
grana padano
grenache
grillázs
gruyère sajt
gránátalma
grépfrút
grépfrútlé
guarana
gyapotmagolaj
gyermekláncfű
gyógynövény
gyökérzöldség
gyömbér
gyümölcs
gyümölcslé
gyümölcspektin
görögdinnye
görögszéna
habtejszín
habzóbor
hagyma
hajdina
hajdinakása
hajdinaliszt
hajdinapehely
hal
halolaj
hekk
hering
hidegen sajtolt napraforgóolaj
himalájai só
homoki bab
hosszú szemű barnarizs
hosszú szemű basmati rizs
hosszú szemű fehérrizs
hosszú szemű jázminrizs
hosszú szemű rizs
hummusz
hínár
hús
húsbab
húsgombóc
húsleves
hüvelyesek
hőkezelt tejszín
igazi édesgyökér
illipeolaj
instant kávé
invert nádcukorszirup
isztriai szarvasgomba
jalapeño paprika
joghurt
joghurtpor
juharszirup
juhbél
juhsajt
juhtej
juhzsír
jázminrizs
jég
jégkrémek
jégsaláta
jódozott só
jódozott tengeri só
júdásfülegomba
kacsa
kacsazsír
kagylófélék
kakaó
kakaóbab
kakaómassza
kakaópor
kakaóvaj
kakukkfű
kaliforniai paprika
kaliforniai vörösrák
kalmár
kamilla
kamut
kanadai juharszirup
kanolaolaj
kapor
karalábé
karamellizált cukor
karamellizált cukorszirup
karamellizált rizsszirup
karamellszirup
kardhal
kardi
karfiol
karob
katsuobushi
kecskehús
kecskesajt
kecsketej
kefir
kekszek
kelkáposzta
keménysajt
keményítő
kenyér
kerek rizs
kerti saláta
kerti zsázsa
keserű narancs
kesualma
kesudió
ketalazac
ketchup
kinoa
kivi
klementin
kocsonya
kombu
komló
kopaszbarack
koriander
korianderlevél
korpa
kovász
kristálycukor
kukorica
kukoricadara
kukoricakeményítő
kukoricaliszt
kukoricaolaj
kukoricapehely
kukoricaszirup
kumkvat
kurkuma
kuszkusz
káposztafélék
kávé
kávékrém
kék csillagfürt
kékoportó
késői laskagomba
kétspórás csiperke
kínai brokkoli
kínai kel
kókuszcukor
kókuszdió
kókuszolaj
kókusztej
kókuszzsír
kóser só
köles
kölesliszt
kölespehely
kömény
köménymag
köpült vaj
körte
közönséges boróka
közönséges cickafark
közönséges makréla
közönséges polip
közönséges tintahal
közönséges vasfű
kősó
langusztin
lasagne
lazac
lenmag
lenmagolaj
levendula
levélzöldség
libazsír
licsi
likőr
likőrbor
lilahagyma
limabab
limoncello
limonádé
lingot bab
liszt
lándzsás útifű
lóbab
lóbabliszt
maasdamer
madeira
madárberkenye
mag
majonéz
majoránna
makadámdió
makréla
malvázia
maláta
malátaecet
mandarin
mandarinhéj
mandula
mangó
mangómagolaj
manióka
maniókaliszt
maracuja
marcipán
margarin
marhabél
marhahús
marhanyelv
marhaszív
marhazselatin
marhazsír
marsala
mascarpone
matcha
matétea
mazsola
mazsolacukor
medjool datolya
medvehagyma
melasz
menta
menyhal
metélőhagyma
mezei szegfűgomba
mezei sóska
mikrobiológiai oltóenzim
mirepoix
mirin
miszó
mogyoró
mogyoróhagyma
mogyorómassza
mogyoróvaj
mozzarella
mungóbab
must
mustár
mák
málna
mángold
mártás
máz
méhpempő
méz
mézeskalács
mórabóra
mósuszpolip
müzli
nagy tarisznyarák
napraforgó
napraforgómag
napraforgóolaj
napraforgózsír
narancs
narancshéj
narancshús
narancslé
nori
norvég garnéla
nugát
nyári szarvasgomba
nyúl
nyúlhús
nád kockacukor
nádcukor
nádcukormelasz
nápolyi ostya
nílusi sügér
növényi olaj
növényi zsír
olaj
olajbogyó
olajos hal
olasz rizs
olasz tészta
oltóenzim
olívaolaj
omlett
oregánó
orvosi aloé
orvosi körömvirág
orvosi lestyán
orvosi székfű
orvosi vízitorma
padlizsán
pagodakarfiol
palacsinta
papaja
paprika
paradicsom
paradicsomkockák
paradicsomlé
paradicsompüré
paradicsomszósz
parmezán
pasztinák
pasztőrözött sovány tej
pasztőrözött tejből készült lágysajt
pasztőrözött tejből készült sajt
pasztőrözött vaj
pasztőrözött zsírszegény tej
pecorino
pekándió
pepperoni
pesztó
petrezselyem
pezsgő
pimiento paprika
pinot noir
pinto bab
piros ribiszke
pisztráng
pisztácia
pisztáciaolaj
pita
pomelo
porcukor
portói bor
porélesztő
provence-i fűszerkeverék
provolone
puffasztott gabona
puffasztott hajdina
puffasztott rizs
pulyka
pulykahús
puy lencse
pácolt hagyma
pálmacukor
pálmaolaj
pálmazsír
pézsmatök
pórsáfrányolaj
póréhagyma
püré
quinoaliszt
raclette sajt
ragacsos rizs
ravioli
rebarbara
reblochon sajt
repce
repceolaj
reszelt ementáli
retek
ricotta
ringló
rizottórizs
rizs
rizsdara
rizsecet
rizskeményítő
rizskorpa
rizskorpaolaj
rizsliszt
rizsszirup
robuszta kávé
rokfort
rooibos
rozella
rozmaring
rozs
rozskorpa
rozsliszt
rozsmaláta
rozspehely
rozébor
répacukor
réparepce
réti legyezőfű
római kamilla
sajt
saláta
salátagalambbegy
saszla
savanyított tej
savanyú káposzta
savó
sertésbőrke
sertéshús
sertésmáj
sertésnyelv
sertészselatin
sheavaj
sherry
sima lepényhal
skót whisky
sonka
sovány joghurt
sovány kecsketej
sovány tej
sovány tejpor
sovány uht tej
spagetti
spanyol mártás
spekulatius
spenót
spirulina
szagtalanított napraforgóolaj
szalonna
szalámi
szardella
szardínia
szarvasgomba
szarvashús
szecsuani bors
szeder
szegfűbors
szegfűszeg
szegletes lednek
szejtán
szeletelt paradicsom
szemcsésnyelű fenyőtinóru
szentjánoskenyér-liszt
szerecsendió
szeszecet
szezám
szezámmag
szezámolaj
szilva
szirup
szivárványos pisztráng
száraz fehérbor
szárított almadarabkák
szárított korianderlevél
szárított élesztő
szódavíz
szója
szójabab
szójaliszt
szójaolaj
szójaszósz
szójatej
szürke borsó
szőlő
szőlőmagolaj
szűrt víz
szűz olívaolaj
szűz szezámmagolaj
sáfrányos szeklice
sárga csillagfürt
sárga kukoricaliszt
sárga lencse
sárga rókagomba
sárgabarack
sárgabarackmag
sárgaborsó
sárgarépa
sárgarépalé
sárgaúszójú tonhal
só
sós vajkaramella
sóvirág
sózatlan vaj
sózott vaj
sör
sörélesztő
sötét rum
sötét trombitagomba
sütemények
sütőolaj
sütőpor
sűrített teljes tej
tagliatelle
tahini
taleggio
tamarindusz
tarlórépa
taró
tea
tehénborsó
tehénsajt
tehéntej
tej
tejcsokoládé
tejföl
tejpor
tejsavópor
tejszín
tejszínhab
tejtermék
tejzsír
teljes joghurt
teljes kecsketej
teljes kecsketej uht
teljes kefir
teljes kiőrlésű búza
teljes kiőrlésű búzadara
teljes kiőrlésű búzaliszt
teljes kiőrlésű búzapehely
teljes kiőrlésű durumbúzadara
teljes kiőrlésű gabona
teljes kiőrlésű liszt
teljes kiőrlésű rozs
teljes kiőrlésű rozsliszt
teljes kiőrlésű tönkölyliszt
teljes kiőrlésű zab
teljes kiőrlésű zabliszt
teljes kiőrlésű zabpehely
teljes kiőrlésű árpa
teljes kiőrlésű árpaliszt
teljes tej
teljes tejszín
tengeri hal
tengeri saláta
tengeri só
tequila
thai paprika
tilsiter
tintahal
tisztított vaj
tofu
tojás
tojásfehérje
tojáspor
tojássárgája
tomme sajt
tonhal
torma
turbolya
tyúkzsír
tápióka
tápiókaliszt
tárkony
tészta
tök
tökmag
tökmagolaj
tönkebúza
tönkölybúza
tönkölyliszt
törkölypárlat
túró
tőkehal
uborka
uht tejszín
vad
vadcseresznye
vadrizs
vadszeder
vaj
vajzsír
vanília
vaníliás cukor
vaszabi
vermut
vesebab
veteménybab
viasztök
vinyegret
vékonybajszú tőkehal
víz
vízigesztenye
vörös cikória
vörös kinoa
vörös káposzta
vörös lazac
vörös pálmamoszat
vörös rizs
vörösbab
vörösbor
vörösborecet
vöröshagyma
vöröshagymapor
vöröslencse
vörösáfonya
vörösélesztős rizs
whisky
worcester-szósz
zab
zabkorpa
zabliszt
zabpehely
zabtej
zeller
zsemlemorzsa
zsálya
zsíros tejpor
zsírszegény juhtej
zsírszegény kakaópor
zsírszegény kecsketej
zsírszegény tej
zöld lencse
zöld szilváni
zöld tea
zöldbab
zöldborsó
zöldcitrom
zöldhagyma
zöldség
áfonya
állati eredetű oltóenzim
állati zsiradék
álombogyó
ánizsaroma
árpa
árpagyöngy
árpaliszt
árpamaláta
árpamalátaliszt
árpapehely
édesburgonya
édeskömény
édesvízi hal
édesítetlen sűrített tej
édesített sűrített tej
édesített sűrített teljes tej
édesített sűrített zsírszegény tej
élesztő
étcsokoládé
ételecet
ír whiskey
író
ízletes kucsmagomba
ízletes rizike
ízletes tőkegomba
ízletes vargánya
óriástök
ömlesztett ementáli
ömlesztett sajt
üvegtészta
őszibarack$names$),
    ('hy', $names$աբոնդանս
աբսենթ
ազնվամորի
աիոլի
ալաձիկ
ալյուր
ածիկ
աղավնիճ դեղատու
աղտոր
ամարետո
ամերիկյան օմար
այծի կաթ
այծի միս
անանուխ
աշորա
ավոկադո
ավոկադոյի յուղ
ատլանտյան սաղմոն
ատլանտյան տառեխ
արգանակ
արմավենու յուղ
արմատապտուղներ
արոնիա
արտիճուկ
արևածաղկի ձեթ
արևածաղկի սերմեր
բադրիջան
բաթաթ
բալ
բալզամիկ քացախ
բակլա
բամբակի յուղ
բամբուկի ընձյուղ
բանան
բեարնյան սոուս
բեզե
բեկոն
բեշամել
բերե բոսկ
բիսկվիտ
բլղուր
բլյո դը ժեքս
բոլոնեզե
բոցասնկեր
բուրավետ պղպեղ
բրամ
բրենդի
բրի
բրինձ
բրիոշ
բրնձի ալյուր
բրնձի քացախ
բրոկկոլի
գազավորված ջուր
գազար
գաուդա
գառան միս
գետային խեցգետիններ
գետնախնձոր
գետնանուշ
գետնանուշի կարագ
գետնանուշի յուղ
գետնասունկ ամառային
գիհու հատապտուղ
գինի
գինձ
գլազուր
գլյուկոզ
գորգոնձոլա
գրենաժ
գրիլյաժ
դաղձ
դարչին
դափնու տերև
դդմի յուղ
դդմիկ
դեղատնային երիցուկ
դեղձ
դուլսե դե լեչե
եգիպտացորեն
եգիպտացորենի յուղ
եգիպտացորենի օշարակ
ելակ
եղեգնաշաքար
եղինջ
եվրոպական շպրոտ
էդամ
էմենտալ
ընդեղեն
ընկույզ
թահին
թանաքաձուկ
թարխուն
թարմ պանիր
թեյ
թզադեղձ
թթու դրած կաղամբ
թթվասեր
թթվեցրած սոխ
թխվածքաբլիթի խմոր
թնդեցված գինի
թորած ջուր
թուզ
թուրինջ
թուրինջի հյութ
թռչնամիս
լազանյա
լայմ
լափշա
լիկյոր
լիմոն
լիմոնադ
լիմոնչելլո
լիչի
լոբի
լոբու ծիլեր
լոլիկ
լոռամրգի
լուծվող սուրճ
լուպին
խաղող
խաղողի հյութ
խաշած ձու
խատուտիկ սովորական
խերես
խեցգետին
խմոր
խմորիչ
խյուս
խնձոր
խնձորի հյութ
խնձորի քացախ
խնձորօղի
խոզի կրծքամիս
խուրմա
ծիածանախայտ
ծիրան
ծիրանի կորիզ
ծովի աղ
կաբերնե սովինյոն
կաթ
կաթնաթան
կաթնաթթվային մթերք
կաթնամթերք
կաթնային շոկոլադ
կաթնաշոռ
կաթնասնկեր
կաղամարներ
կաղամբ
կաղամբուկ դաշտային
կամամբեր
կայենեյան պղպեղ
կանաչ թեյ
կանաչ սոխ
կանտալ
կանտալուպ
կապույտ պանիրներ
կարագ
կարամբոլա
կարմիր գինի
կարմիր լոբի
կարմիր կաղամբ
կարմիր պղպեղ
կարմրախայտ
կարտոֆիլ
կարտոֆիլի պյուրե
կարրիի փոշի
կացուոբուսի
կենդանական յուղ
կեռաս
կետա
կետչուպ
կեֆիր
կիվի
կծու սոուս
կծվիչ սովորական
կնել
կոլոլակ
կոլրաբի
կոկոս
կոկոսի կաթ
կոկոսի յուղ
կոկոսի շաքար
կոկոսի ջուր
կոկռոշ
կոճապղպեղ
կոճապղպեղի անուշահաց
կոմբու
կոնտե
կովոլոռ
կոտեմ
կուսկուս
կտտկենի սև
կրեմ-ֆրեշ
հազար
հազարատերևուկ սովորական
հազրեվարդ
հալապենո
հալումի
հալվե իսկական
հաճար
համեմ
համեմունք
հապալաս
հապալասի սոուս
հասիկավոր անանուխ
հավ
հավարտի
հարիսա
հաց
հացահատիկի ալյուր
հացի փշրանքներ
հիլ
հնդկահավի միս
հնդկացորեն
հնդկացորենի շիլա
հոռոմ-սամիթ սովորական
հումուս
ձիթայուղ
ձիու միս
ձկան յուղ
ձկնամիս
ձմեռային իշխան
ձմերուկ
ձու
ձվի սպիտակուց
ղանձիլ
ճագարի միս
ճակնդեղ
ճարճրուկ ցանովի
մակարոնեղեն
մաղադանոս
մայոնեզ
մանանեխ
մանգո
մասկարպոնե
մասուր
մատե
մարասկինո
մարգարին
մարզիպան
մեղվակաթ
մեղր
միրգ
միրին
մշկընկույզ
մոշ
մոցարելա
մուգ շոկոլադ
յուղ
յուղազերծված կաթ
նաչոս
նապաստակի միս
նարդոս
նարինջ
նարնջի հյութ
նեկտարին
նյոշատել
նորի
նուգա
շագանակ
շագանակագույն շաքար
շաղգամ
շամբալա
շամպայն
շամպինյոն
շարդոնե
շաքար
շաքարի ճակնդեղ
շի ծառի յուղ
շոկոլադ
ոլոռ
ոչխարի կաթ
ոչխարի պանիր
ուրցատերև
չամիչ
չեդեր
չիայի սերմ
չինական կաղամբ
չինական վարդ
չիչխան սովորական
չորիսո
պաղպաղակ
պանիր
պանիր այծի կաթից
պաննա-կոտտա
պապայա
պապրիկա
պատրինջ դեղատու
պարմեզան
պեկորինո
պեպերոնի
պեստո
պետիթ բյուր
պիկոդոն
պինո-նուար
պիշկա
պիտա
պնդուկ
պրաս
ջին
ջուր
ջրիմուռներ
ջրկոտեմ
ռակլետ
ռավիոլի
ռեհան
ռիկոտա
ռոկամադուր
ռոկֆոր
սալյամի
սալորաչիր
սամիթ
սապատաձուկ
սառույց
սաֆլորի ձեթ
սեղանի աղ
սեն նեկտեր
սերուցք
սիլվաներ
սիրա
սխտոր
սոխ
սոյա
սոյայի կաթ
սոյայի սոուս
սոուս
սովորական գարի
սունկ
սուրիմի
սուրճ
սուրճ արաբիկա
սպագետտի
սպանախ
սպիտակ գինի
սպիտակ շաքարավազ
սպիտակ շոկոլադ
սպիտակ սունկ
սպիտակաձավար
ստավրիդներ
սև թեյ
սևիլյան նարինջ
վաղենակ բժշկական
վանիլ
վանիլային պաղպաղակ
վասաբի
վարսակի կաթ
վարսակի փաթիլներ
վաֆլի
տանձ
տեկիլա
տերեփուկ կապույտ
տոմատի պյուրե
տոմատի սոուս
տորթ
տոֆու
տրիգոնելլա կապույտ
տրյուֆելներ
ցիտրուսայիններ
ցորեն
ցորենի ալյուր
փրփրուն գինի
քաղցր պղպեղ
քաղցրարմատ
քացախ
քիմիոն
քլորելա
քունջութ
քունջութի ձեթ
օմարներ
օմլետ
օշարակ
օսլա
ֆեթա
ֆոնտինա
ֆունչոզա
ֆուրմ դը մոնբրիզոն
ֆուրմ-դ'ամբեր
ֆրանսիական բագետ$names$),
    ('id', $names$abondance
absinthe
adas
adonan
adonan asam
aioli
air
air garam
air kelapa
air mawar
air soda
air suling
akar manis
akar seledri
albakora
alga
alpukat
anggur
anggur berbuih
anggur marsala
anggur merah
anggur putih
angkak
apel
aprikot
artichoke
asam jawa
asap cair
ashitaba
asiago
asparagus
aspic
ayam
babi has dalam
bacon
baguette
bahan penyedap
bakalau atlantik
bakalau pasifik
basmati
bawang
bawang acar
bawang bombai
bawang daun
bawang prei
bawang putih
bawang putih liar
bayam bit
beaufort
beligo
beras
beras hitam
beras ketan
beras melati
beras merah
beri juniper
biji
biji bunga matahari
biji chia
biji kakao
biji labu
biji lada
biji sesawi
biskuit
blewah
bola daging
bolu
brendi
brie
brioche
brokoli
buah
buah kiwi
buah mawar
buah pir
bubuk kari
bubuk pengembang
bulgur
buncis
bunga lawang
bunga milu biru
cabai
cabai cayenne
cabai ceri
cabai rawit
cakalang
capelin
cengkih
ceri
ceri manis
chamomile
chardonnay
chipotle
chlorella
chorizo
cider
clementine
cokelat
cokelat cair
cokelat hitam
cokelat putih
cokelat susu
comté
couscous
crêpe
cuka
cuka balsamik
cuka beras
cumi-cumi
cumi-cumi jumbo
daging domba
daging kalkun
daging kambing
daging kelinci
daging kuda
daging rusa
daging unggas
daun bawang
daun madu limau
daun mint
daun sage
daun seribu
durum
einkorn
emmer
endive
ercis
es
es krim
fontina
freekeh
gandum
gandum hitam
gandum kamut
garam beryodium
garam dapur
garam kosher
garam laut
gin
glukosa
gojiberi
guarana
gula
gula cokelat
gula kelapa
gula merah
gula putih
gurita
haddock
halloumi
haring atlantik
hati babi
havarti
haver
hop
horenso
hummus
ikan
ikan air tawar
ikan haring
ikan kakap laut eropa
ikan kembung
ikan kod
ikan laut
ikan sebelah
ikan weever
jagung
jagung pipil
jahe
jalapeño
jambu biji
jamur
jamur chanterelle
jamur kancing
jamur kuping merah
jamur kuping putih
jamur merang
jamur tiram
jelai
jeruk
jeruk manis
jeruk pahit
jeruk purut
jintan
jintan putih
jombang
jus anggur
jus apel
jus limau gedang
jus pir
jus wortel
kacang arab
kacang azuki
kacang hazel
kacang hijau
kacang kedelai
kacang kenari
kacang kratok
kacang pinus
kacang pohon
kacang tanah
kacang tunggak
kacang-kacangan
kailan
kakao
kakao padat
kaktus
kaldu
kamaboko
kapri
kapulaga
kara oncet
kaskas
katsuobushi
kayu manis
kayu manis cina
kecap
kecap inggris
kedelai
kefir
keju
keju cheddar
keju colby
keju edam
keju emmental
keju gouda
keju leicester
keju munster
keju neufchâtel
keju sirene
keju västerbotten
kelabat
kelabat biru
kelapa
kembang sepatu
kentang
kentang tumbuk
kepiting
kerang
kerang darah
kerapu
kesemek
kesumba
ketumbar
khamir
kinoa
kirsch
kismis
kohlrabi
kol merah
kombu
kopi
kopi arabika
kopi instan
kopi robusta
kranberi
krenten
krim
krim asam
kruton
kubis
kubis brussel
kubis keriting
kubis savoy
kue busa
kue jahe
kulit babi
kulit kayu manis
kumkuat
kuning telur
kunir
kunyit
kupang
kurma
labu kuning
lada putih
lada sichuan
lapisan fondant
lasagna
lavender
leher sapi
lemak babi
lemak susu
lemon
lici
lidah buaya
likeur
limau gedang
limun
linguine
livarot
lobak
lobak turnip
lobster
lobster air tawar
lobster amerika
lobster berduri
lokio
lupino
maasdam
madidihang
madu
makerel
malt
mangga
margarin
marjoram
marzipan
mascarpone
matcha
mate
mayones
melon
mentega
mentega shea
mentigi biru
merica jamaika
mete
mi
mi beras
milet
minyak
minyak alpukat
minyak biji anggur
minyak biji bunga matahari
minyak biji kapas
minyak biji rami
minyak biji rapa
minyak ikan
minyak jagung
minyak kacang
minyak kedelai
minyak kelapa
minyak nabati
minyak samin
minyak sawit
minyak wijen
minyak wijen murni
minyak zaitun
mirin
miso
molase
moster
mozarela
nacho
nori
nougat
okara
pakcoy
pala
paprika
parmesan
pasta
pasta kacang manis
pasta telur
pati
patty
pecorino
penne
pepaya
pepermin
pepperoni
pesto
peterseli
petit-beurre
pinot noir
pisang
polak alaska
prem
produk susu
produk susu fermentasi
provolone
prune
psilium
pure
putih telur
quark
queso blanco
raclette
ragi nutrisional
ragi roti
ravioli
rebung
rennet
rhubarb
ricotta
romanesko
rooibos
roquefort
rosela
rosemary
rosé
roti
roti pita
royal jelly
sagu
salami
salmon
samcan
sampanye
santan
sarden
sari buah jeruk
sari gandum
sauerkraut
saus
saus asam manis
saus bolognese
saus béchamel
saus espagnole
saus pedas
saus tomat
saus tomat ketchup
sawi merah
sawi putih
sayuran akar
sayuran daun
selada
selada air
selada domba
selada laut
selai kacang
selai lingonberry
selar kuning
selasih
seledri
semangka
semolina
serai
sherry
simping
singkong
siput
sirup
sirup agave
sirup jagung
sockeye salmon
sohun
sotong
spageti
speculaas
spelt
spirulina
stroberi kebun
sukun
sultana
sumac
surimi
susu
susu domba
susu evaporasi
susu kacang
susu kambing
susu mentega
susu skim
sylvaner
tagliatelle
tahini
tahu
talas
taleggio
taoge
tapioka
tarragon
tebu
teh
teh hijau
teh hitam
telur
telur bebek
telur dadar
telur puyuh
telur rebus
tepung
tepung beras
tepung gula
tepung jagung
tepung kentang
tepung roti
tepung sereal
tequila
teri
terigu
terung
thyme
tilsiter
tiram
todak
tomat
tomat ceri
trout
trout pelangi
truffle
ubi jalar
udang
udang windu
umbi bit
umbut
vanili
vermouth
wafel
wakame
waluh
wasabi
whey
wijen
wortel
zaitun
zukini$names$),
    ('it', $names$acciuga europea
acciughe
aceto
aceto balsamico
aceto di alcol
aceto di malto
aceto di riso
aceto di sidro
aceto di sidro di mele
aceto di vino
aceto di vino bianco
aceto di vino rosso
acetosa
acqua
acqua di cocco
acqua di fiori d'arancio
acqua di fonte
acqua di rose
acqua distillata
acqua filtrata
acqua gasata
aglio
aglio essiccato
aglio in polvere
aglio orsino
agnello
agrumi
aioli
albicocca
albume d'uovo
alga
alga kombu
alloro
amarene
amaretto
amido
amido di frumento
amido di mais
amido di pisello
amido di riso
ananas
anatra
aneto
anguria
anice
anice stellato
arachide
arachidi tostate
aragosta mediterranea
arancia
arancia amara
aringa
aringa atlantica
aronia
asparago
aspic
assafetida
astice americano
avena
avena integrale
avocado
avocado hass
baccelli di vaniglia
bacche
baguette
bambù
banana
barbabietola
barbabietola da zucchero
barbabietole rosse
basilico
beaufort
besciamella
bietola
birra
biscotto
boga
bok choy
boleto piangente
borragine
bottatrice
boysenberry
brandy
brie
brioche
broccoli
broccolo romanesco
brodo
brodo di manzo
brodo di pollo
brodo vegetale
bulgur
burro
burro anidro
burro chiarificato
burro di arachidi
burro di cacao
burro di karité
burro salato
cabernet-sauvignon
cacao
cacao in polvere
cacao magro
cacao magro in polvere
cachi
caffè
caffè arabica
caffè robusta
caffè solubile
caglio
caglio animale
caglio microbico
calamaro
calendula
camomilla
canestrello
canna da zucchero
cannella
cannella cinese
cannella in polvere
cannonau
capelano
capesante
capocollo
capperi
carambola
carciofo
cardamomo
cardamomo nero
cardo
carignano
carne
carne di agnello
carne di capra
carne di cavallo
carne di cervo
carne di coniglio
carne di manzo
carne di pollame
carne di pollo
carne di suino
carne di tacchino
carne di vitello
carne ovina
carota
carote nere
carruba
cartamo
carvi
castagne
castagne d'acqua
cavolfiore
cavolini di bruxelles
cavolo
cavolo bianco
cavolo di pechino
cavolo riccio
cavolo rosso
cece
cedro
cereali
cereali croccanti
cerfoglio
cetrioli
champagne
champignon
chardonnay
chicchi d'orzo
chicchi di mais
chiocciola
chiodo di garofano
chipotle
chlorella
chorizo
cicoria
cicoria belga
ciliegie
cinorrodo
cioccolato
cioccolato al latte
cioccolato bianco
cioccolato fondente
cioccolato in polvere
cipolla
cipolla d'inverno
cipolla in polvere
cipolla rossa
cipolle prefritte
cipollotto
citronella
clementina
cocco
coccola di ginepro
cognac
colza
comté
condimento
confettura di mirtilli rossi
coniglio
coriandolo
cotenne
cozza blu
cozze
cranberry
crauti
crema di arachidi
crema di noce di cocco
crepe
crescione d'acqua
crescione di giardino
croccante
crostini
crusca d'avena
crusca di frumento
crusca di riso
crusca di segale
cruschello di frumento integrale
cumino
cumino nero
curcuma
curry
curry in polvere
cuscus
dattero
dente di leone
dentice
dragoncello
dulse
durian
edam
eglefino
emmental
erba cipollina
erbe di provenza
erbe e spezie
essenza di limone
fagioli
fagioli bianchi
fagioli mung
fagioli neri
fagioli rossi
fagiolino
fagiolo azuki
fagiolo borlotto
fagiolo dall'occhio
fagiolo di lima
fagiolo di spagna
farina
farina d'amaranto
farina d'avena
farina d'orzo
farina di arachidi
farina di avena integrale
farina di ceci
farina di cocco
farina di frumento
farina di grano duro
farina di grano maltato
farina di grano saraceno
farina di lino
farina di mais
farina di orzo maltato
farina di piselli
farina di riso
farina di riso nero
farina di segale
farina di segale integrale
farina di semi di carruba
farina di soia
farina di spelta
farina di tapioca
farina integrale
farina integrale d'orzo
farina integrale di frumento
farina integrale di spelta
farine di cereali
farro spelta
fave
fave di cacao
fecola di patate
fegato d'anatra
fegato di maiale
fegato di pollo
feta
fico
fieno greco
fieno greco blu
filetti di sgombro
filetto di maiale
filetto di petto di pollo
filetto di pollo
filetto di tacchino
finocchio
fiocchi d'orzo
fiocchi di avena
fiocchi di avena integrale
fiocchi di cereali
fiocchi di cocco
fiocchi di frumento
fiocchi di grano interi
fiocchi di grano saraceno
fiocchi di latte
fiocchi di mais
fiocchi di segale
fiocco di patata
fiordaliso
fiori di carcadè
fiori di sambuco
fleur de sel
foglie di coriandolo
formaggio
formaggio a pasta dura
formaggio a pasta erborinata
formaggio bianco
formaggio cheddar
formaggio di capra
formaggio di pecora
formaggio fresco
formaggio gorgonzola
formaggio in polvere
formaggio vaccino
formaggio västerbotten
fragola
fragola di bosco
frumento
frumento integrale
frutta
frutta a guscio
frutti di mare
frutto del pane
frutto della passione
fucus
fumo liquido
funghi pinaroli
funghi porcini
fungo
fungo castagna
fungo di paglia
fungo kikurage
galanga
gallinaccio
gamberetti
gamberetti del canada
gamberetto grigio
gambero d'acqua dolce
gambero europeo
gambero rosso della louisiana
gambero tigre gigante
gambesecche
gaufre
gelatina di maiale
gelatina di manzo
gelato
gelato alla vaniglia
germe di frumento
germogli di fagioli mung
germoglio di bambù
ghi
ghiaccio
gin
ginepro
girasole
glassa
glutine
glutine di grano
goji
grana padano
granchio
granchio commestibile
grano di cumino
grano duro
grano farro
grano saraceno
grassi animali
grasso d'anatra
grasso del latte
grasso di cocco
grasso di maiale
grasso di manzo
grasso di palma
grasso di pollo
grasso vegetale
grongo
gruviera
guaiave
guaranà
halibut della groenlandia
halloumi
havarti
hummus
impasto
indivia riccia
indivia scarola
insalata
insalata iceberg
kamut
katsuobushi
kaša
kefir
ketchup
kirsch
kiwi
kumquat
lamponi
lasagne al forno
latte
latte acido
latte bufalino
latte concentrato zuccherato
latte d'avena
latte di capra
latte di mucca
latte di noce di cocco
latte di pecora
latte di soia
latte evaporato
latte in polvere
latte intero
latte intero in polvere
latte magro condensato zuccherato
latte magro pastorizzato
latte parzialmente scremato
latte scremato
latte scremato in polvere
latticello
latticini
latticini fermentati
lattuga
lattuga di mare
lattuga romana
lavanda
leguminose
lenticchie
lenticchie rosse
lenticchie verdi
lievito
lievito alimentare
lievito chimico
lievito di birra
lievito in polvere
lievito madre di frumento
lievito per panificazione
limetta
limonata
limone
limone in polvere
limone kaffir
linguine
lino
liquirizia
liquore
litchi
lonza di maiale
lupini
lupo atlantico
luppolo
maasdam
macadamia
macis
madeira
maggiorana
maionese
mais
mais crudo
mais dolce
mais giallo
malto
malto d'orzo
malto di frumento
malto di segale
malvasia
mandarino
mandarino satsuma
mandorla
mandorle a scaglie
mango
manioca
manzo
maraschino
margarina
margarina vegetale
marinata
marzapane
mascarpone
mate
mela
melagrana
melanzana
melassa
melassa di canna da zucchero
mele cotogne
mele secche
melissa
melone
melone di cantalupo
melone verde
melù
menta
menta piperita
menta spicata
meringa
merlango
merluzzetto bruno
merluzzo atlantico
merluzzo bianco
merluzzo carbonaro
merluzzo d'alaska
merluzzo del pacifico
miele
miglio
mirepoix
mirin
mirtillo
mirtillo rosso
mirtillo rosso americano
miso
mitilo mediterraneo
monterey jack
more
mosto
mosto d'uva
mozzarella
muesli
nachos
nameko
nasello
nasello argentino
nasello azzurro
nasello del pacifico
nasello europeo
nasello sudafricano
nettarina
nigari
nocciola
noce
noce di cocco essiccata
noce moscata
noce moscata in polvere
noci del brasile
noci di acagiù
noci pecan
noodles
nori
olio
olio d'oliva
olio d'oliva extra vergine
olio d'oliva vergine
olio di argan
olio di avocado
olio di canola
olio di chia
olio di cocco
olio di girasole
olio di girasole spremuto a freddo
olio di lino
olio di menta piperita
olio di noci
olio di palma
olio di pesce
olio di riso
olio di salmone
olio di semi di arachide
olio di semi di cotone
olio di semi di mais
olio di semi di soia
olio di semi di zucca
olio di sesamo
olio di sesamo vergine
olio di vinaccioli
olio vegetale
olive
olive nere
olive verdi
olivello spinoso
olmaria
omaro
omelette
orata nera
orecchie di giuda
orecchione
origano
ortiche
orzo
orzo germogliato
orzo integrale
orzo perlato
ostrica del pacifico
ottavianello
palmito
pan di zenzero
pancetta
pancetta di maiale
pane
pangrattato
panna
panna acida
panna montata
papaia
pappa reale
paprica
parmigiano reggiano
passata di pomodoro
passera di mare
pasta
pasta acida
pasta di cacao
pasta di curry
pasta di mandorle
pasta di nocciole
pasta di semola di grano duro
pasta di sesamo
pasta madre di segale
pastinaca
patata
patata dolce
pecorino
pectina di frutta
pelle di pollo
penne
pepe
pepe bianco
pepe di cayenna
pepe di giamaica
pepe nero
pepe rosa
peperoncini jalapeños
peperoncini rossi
peperoncino
peperoncino di espelette
peperoncino thailandese
peperoncino verde
peperone
peperone del piquillo
peperone giallo
peperone verde
peperoni rossi
peperoni verdi
pera
pera conference
pera williams
persico del nilo
pesca
pesca tabacchiera
pesce
pesce bianco
pesce di mare
pesce persico
pesce scorpione
pesce spada
pesci di acqua dolce
pesto alla genovese
petto di pollo
pezzi di cioccolato
piantaggine lanciuola
piccolo farro
pimento
pinoli
pinot
piselli spezzati
piselli verdi
pisello
pistacchio
pita
platessa
pollame
polli
polpa d'arancia
polpa di albicocca
polpa di mango
polpa di pomodoro
polpa di soia
polpetta
polpo
polpo comune
pomelo
pomo di acagiù
pomodori datterino
pomodori tritati
pomodorini
pomodoro
pomodoro a cubetti
pompelmo
porro
porto
prezzemolo
primitivo
prosciutto
provolone
prugna
prugna mirabelle
prugne secche
psillio
purea di ciliegie
purea di fragola
purea di mele
purea di patate
purea di pesche
purè
purè d'aglio
quark
quinoa
rabarbaro
radicchio
radice di prezzemolo
rafano
rana pescatrice
rape
ravanello
ravioli
red leicester
ribes nero
ribes rosso
ricotta
riso
riso a chicco lungo
riso basmati
riso bianco
riso glutinoso
riso integrale
riso nero
riso rosso
riso rosso fermentato
riso selvatico
riso soffiato
rooibos
roquefort
rosmarino
ruchetta
rum scuro
rutilo
sago
salame
salame piccante
salamoia
sale
sale dell'himalaya
sale fine
sale grosso
sale iodato
sale kosher
sale marino
sale marino integrale
sale marino iodato
salmerino alpino
salmone
salmone atlantico
salmone keta
salmone rosa
salmone rosso
salsa
salsa agrodolce
salsa al caramello
salsa bernese
salsa chili
salsa di panna
salsa di pesce
salsa di pomodoro
salsa di soia
salsa remoulade
salsa spagnola
salsa worcestershire
salvia
sambuco
santoreggia
sardina
sauternes
scalogno
scampi
scarola
sciroppo
sciroppo d'acero
sciroppo d'agave
sciroppo di ananas
sciroppo di caramello
sciroppo di mais
sciroppo di malto d'orzo
sciroppo di riso
sciroppo di sambuco
sciroppo di zucchero
sciroppo di zucchero caramellato
scorfano di acque profonde
scorza d'arancia
scorza di limone
scorze di mandarino
scorzonera
sedano
sedano di montagna
sedano rapa
segale
seitan
seme
seme di cumino
seme di fieno greco
seme di finocchio
semi di aneto
semi di chia
semi di coriandolo
semi di girasole
semi di lino
semi di lino scuro
semi di papavero
semi di sedano
semi di senape
semi di sesamo
semi di soia
semi di zucca
semola di grano duro
semola di grano duro integrale
semolino
semolino di frumento
senape
senape di digione
senape in polvere
seppia
seppia comune
sesamo
sgombro
sgombro dell'atlantico
sherry
shiitake
sidro
siero di latte
siero di latte dolce
siero di latte dolce in polvere
siero di latte in polvere
smetana
sogliola
sogliola comune
soia
sommacco
songino
sorbe
spaghetti
speculaas
spezie
spezie miste
spezzato di mais
spigola
spinaci
spirulina
spratto
spugnola comune
spugnole
strutto
succhi di frutta
succo
succo d'arancia
succo d'uva
succo di agave
succo di ananas
succo di barbabietola
succo di carota
succo di carote nere
succo di fragola
succo di lamponi
succo di lime
succo di limone
succo di mela
succo di pera
succo di pomodoro
succo di pompelmo
succo di sambuco
succo di verdura
sugo alla bolognese
suino
sultanina
surimi
susine regina claudia
tacchino
taccole
tagliatelle
tahina
tamarindo
tapioca
taro
tartufo
tartufo bianco
tartufo nero
tartufo scorzone
tequila
tilsiter
timo
tofu
tonnetto striato
tonno
tonno a pinna gialla
tonno bianco
topinambur
torrone
torta
totano gigante
tracina
trombetta dei morti
trota
trota iridea
tuorli in polvere
tuorlo d'uovo
tè
tè nero
tè verde
uova
uova di gallina
uova di quaglia
uova fresche
uova in polvere
uova intere
uovo d'anatra
uovo sodo
uva
uva passa
uva rossa
uva secca di corinto
uva spina
vaniglia
verbena
verdura a foglia
vermut
verza
vinaigrette
vino
vino bianco
vino bianco secco
vino liquoroso
vino marsala
vino rosato
vino rosso
vino spumante
vongola
wafer
wakame
wasabi
yogurt
zagara
zenzero
zenzero macinato
zibibbo
zucca
zucca butternut
zucca cerosa
zucca gigante
zucca rossa kuri
zucchero
zucchero a velo
zucchero bianco
zucchero bruno
zucchero caramellato
zucchero d'uva
zucchero di barbabietola
zucchero di canna
zucchero di canna grezzo
zucchero di fiori di cocco
zucchero di palma
zucchero fondente
zucchero muscovado
zucchero non raffinato
zucchero vanigliato
zucchina$names$),
    ('ja', $names$あひる卵
うずら卵
えび入り天かす
おから
かぼちゃの種
かんすい
かんずり
きび糖
くりパウダー
くん液
こめ油
ごま油
じゃがいも
たまり
だし巻き玉子
にがり
にんにく
ひまわりの種
ひまわり油
ぶどうジュース
みりん
もち米
もも
ゆで卵
りんご
りんごパルプ
アイオリソース
アイスクリーム
アイスバーグレタス
アオサ
アオジソ
アカジソ
アカハツタケ
アガベシロップ
アザミ
アシタバ
アシュワガンダ
アジ
アジアーゴ・チーズ
アスパラガス
アスピック
アズキ
アップル・サイダー・ヴィネガー
アニス油
アブサン
アブラナ
アボカド
アボカド油
アボンダンス
アマレット
アミガサタケ
アメリカオオアカイカ
アメリカザリガニ
アメリカンロブスター
アラビカコーヒー
アルガン油
アルゼンチンメルルーサ
アルファルファ
アルマニャック
アロエベラ
アロニア
アワビ
アンズタケ
アンチョビ
アンチョビペースト
アーティチョーク
アーモンド
アーモンドパウダー
アーモンドペースト
イセエビ
イタヤガイ
イチゴ
イチジク
イトヨリダイ
イノンド
イラクサ
イワシ
インゲンマメ
インスタントコーヒー
イーストフード
ウコン
ウサギ肉
ウシエビ
ウシノシタ
ウスターソース
ウリ
ウンシュウミカン
エクストラ・ヴァージン・オリーヴ・オイル
エシャロット
エスパニョールソース
エスプレット唐辛子
エダムチーズ
エビ
エビパウダー
エメンタールチーズ
エルブ・ド・プロヴァンス
エンダイブ
エンドウ
エンバク
エンマーコムギ
オオバアオサ
オオムギ
オクラ
オッソー・イラティ
オムレツ
オランダガラシ
オリーブ
オリーブ・オイル
オレガノ
オレンジ
オレンジの花
オレンジジュース
オレンジ花水
オーツ・ミルク
オート麦粉
オールスパイス
カイエンペッパー
カイラン
カカオニブ
カカオマス
カカオ豆
カキ
カシス
カシューナッツ
カタツムリ
カツオ
カニ
カブ
カベルネ・ソーヴィニヨン
カベルネ・フラン
カボチャ
カマンベールチーズ
カモミール
カラシナ
カラスガレイ
カラフトシシャモ
カラフトマス
カラメルソース
カリニエナ
カリフラワー
カルダモン
カルドン
カルナローリ
カレイ類
カレー
カレー粉
カワメンタイ
カンタル
カンタロープ
カーシャ
ガメ
ガラナ
ガランガル
キウイフルーツ
キクイモ
キクラゲ
キヌア
キノコ
キハダマグロ
キャッサバ
キャノーラ油
キャベツ
キャラウェイ
キャラウェイシード
キャラメルシロップ
キルシュヴァッサー
キンカン
キンセンカ
ギー
クイーンホタテ
クコ
クスクス
クッキー生地
クネル
クマツヅラ
クミン
クミンシード
クラム
クランベリー
クランベリービーン
クリーム
クリームソース
クルトン
クルマエビ
クルミ
クレメンタイン
クレープ
クレームフレーシュ
クロアミメセイヨウショウロ
クロタン・ドゥ・シャヴィニョール
クロホシフエダイ
クロラッパタケ
クロレラ
クローブ
クワルク
グアバ
グラナ・パダーノ
グリュイエールチーズ
グリーンオリーブ
グリーンゲージ
グリーンピース
グルコース
グルテン
グルテンミート
グルナッシュ
グレーズ
グレープシードオイル
グレープフルーツ
グレープフルーツジュース
グロロ
グロ・マンサン
ケシの実
ケチャップ
ケッパー
ケフィア
ケンサキイカ
ケーキ
ケール
コウイカ
ココア
ココアバター
ココアパウダー
ココナッツ
ココナッツクリーム
ココナッツシュガー
ココナッツジュース
ココナッツミルク
コショウソウ
コダラ
コッド
コテハ・チーズ
コブミカン
コムギ
コリアンダー
コリアンダー・シード
コルビーチーズ
コンテチーズ
コンブ
コーシャソルト
コーヒー
コーヒー豆
コールラビ
コーングリッツ
コーンシロップ
コーンスターチ
コーンフラワー
コーン油
ゴマ
ゴルゴンゾーラ
ゴーダチーズ
ゴーヤ
サイリウム
サクランボ
サケ
サゴでん粉
ササゲ
サツマイモ
サトイモ
サトウキビ
サニーレタス
サバ
サフラワー油
サボイキャベツ
サボテン
サラミ
サルタナ
サレール
サワードウ
サワーミルク
サンソー
サン＝ネクテール
ザキントス・カラント
ザクロ
ザリガニ
ザルガイ
ザワークラウト
シアバター
シェリー
シェーブルチーズ
シソ
シトロン
シナニッケイ
シナモン
シナモン粉末
シバフタケ
シマツナソ
シャセラ
シャルドネ
シャンパン
ショウガ
ショートブレッド
シラントロ
シラー
シルヴァーナー
シロイトダラ
シロガネダラ
シロキクラゲ
シログワイ
シロセイヨウショウロ
シロップ
シースパゲッティ
シードル
ジャガイモ
ジャスミン米
ジン
ジンファンデル
スイカ
スイバ
スイートコーン
スケトウダラ
スターフルーツ
ストライプドバス
スナップエンドウ
スパゲッティ
スピルリナ
スペアミント
スペインカンゾウ
スペキュラース
スペルトコムギ
スペルト小麦粉
スマック
スメタナ
スライスアーモンド
ズッキーニ
セイヨウカボチャ
セイヨウスグリ
セイヨウナツユキソウ
セイヨウノコギリソウ
セイヨウミザクラ
セイロンニッケイ
セミヨン
セモリナ
セロリ
セロリアック
セロリシード
セージ
ソバ
ソラマメ
ソース
ソーテルヌ
タイ
タイセイヨウサケ
タイセイヨウサバ
タイセイヨウダラ
タイセイヨウニシン
タイム
タケノコ
タピオカ
タブ・ガーナード
タマネギ
タマリンド
タラゴン
タリアテッレ
タレッジョ
タンポポ
ダイコン
ダイズ
ダイダイ
ダルス
ダークラム
チアオイル
チアシード
チェダーチーズ
チキンスープ
チコリー
チチアワタケ
チポトレ
チャイブ
チャービル
チョコレート
チョリソ
チリソース
チンゲンサイ
チーズ
ティルジットチーズ
テキーラ
テンサイ
テンサイ糖
ディジョンマスタード
デュラムコムギ
デュラム小麦セモリナ
デンプン
デーツ
トウガン
トウシキミ
トウモロコシ
トウモロコシの実
トマト
トマトジュース
トマトソース
トマトピューレ
トリュフ
ドゥルセ・デ・レチェ
ドライトマト
ドライフルーツ
ナイルパーチ
ナガイモ
ナス
ナチョス
ナッツ
ナツメグ
ナメコ
ニシアンコウ
ニシン
ニジマス
ニホンカボチャ
ニラ
ニワトコ
ニンジン
ニンジンジュース
ニンニク
ヌガー
ヌクマム
ヌシャテル
ヌメリイグチ
ネギ
ネクタリン
ノザワナ
ノヂシャ
ノルマンディー産生クリーム
ハクサイ
ハスアボカド
ハタ
ハッカ
ハネデューメロン
ハバーティ
ハム
ハラペーニョ
ハリッサ
ハルーミ
ハート・オブ・パーム
ハーブ
バジリコ
バスタルド
バスマティ
バター
バターミルク
バナナ
バナメイエビ
バニラアイスクリーム
バニラシュガー
バルサミコ酢
バントウ
バートレット
パイナップル
パイナップルジュース
パスタ
パスチャライズ牛乳
パセリ
パッションフルーツ
パパイア
パプリカ
パルメザン
パン
パンの実
パンナ・コッタ
パンプキン・シード・オイル
パン・デピス
パン生地
パン粉
パースニップ
パームシュガー
パーム油
ヒオウギガイ
ヒトツブコムギ
ヒヨコマメ
ヒラタケ
ビスケット
ビターチョコレート
ビルベリー
ビンナガ
ビーツ
ビートジュース
ビーフ
ピキーリョ
ピザクラスト
ピザソース
ピスタチオ
ピタ
ピノ・ノワール
ピノ・ムニエ
ピメント
ピュレ
ピンクペッパー
ピーナッツオイル
ピーナッツバター
ピーマン
フィールミョルク
フェタチーズ
フェヌグリーク
フェンネル
フェンネルシード
フォンダン
フォンティーナ
フクロタケ
フダンソウ
フムス
フランスパン
フリーカ
フルム・ダンベール
フルム・ド・モンブリゾン
フルール・ド・セル
フレッシュチーズ
フロマージュ・ブラン
ブイヨン
ブッソウゲ
ブドウ
ブラウン・シュガー
ブラジルナッツ
ブラックカルダモン
ブラックベリー
ブランデー
ブリオッシュ
ブリトル
ブリーム
ブリー・チーズ
ブリー・ド・モー
ブルグル
ブルーチーズ
ブルーホワイティング
ブルー・ドーヴェルニュ
ブレス・ブルー
ブロッコリー
プチブール
プチ・マンサン
プチ・ヴェルド
プラム
プリッキーヌ
プルーン
プレイス
プロヴォローネ
ヘイワードキウイ
ヘラオオバコ
ヘーゼルナッツ
ベアルネーズソース
ベサン
ベシャメルソース
ベニザケ
ベニバナ
ベニバナインゲン
ベルモット
ベーキングパウダー
ベーコン
ペカン
ペコリーノ
ペスト・ジェノヴェーゼ
ペパロニ
ペパーミント
ペンネ
ホウボウ
ホウレンソウ
ホエイパウダー
ホキ
ホソヒラアジ
ホッカイドウカボチャ
ホッコクアカエビ
ホップ
ホヤ
ホラーサーンコムギ
ホロムイイチゴ
ホワイティング
ホワイトオニオン
ホワイトチョコレート
ホワイト・ラム
ホースラディッシュ
ボイセンベリー
ボグー
ボストンバット
ボーフォール
ポマース・ブランデー
ポン・レヴェック
ポークテンダーロイン
ポークブイヨン
ポークベリー
ポーク・スクラッチング
ポートワイン
マカ
マカダミアナッツ
マガキ
マグロ
マジョラム
マス
マスカット・オブ・アレキサンドリア
マスカルポーネ
マスタード
マスタードパウダー
マダコ
マダラ
マッシュポテト
マッシュルーム
マッセル
マテ茶
マデイラ・ワイン
マトン肉
マヨネーズ
マラスキーノ
マリネ液
マルチパン
マルベック
マルメロ
マルヴァジーア
マンゴー
マンステール
マンダリンオレンジ
マーガリン
マースダムチーズ
ミカン
ミズナ
ミツバ
ミニトマト
ミモレット
ミュスカデ
ミュスカデル
ミューズリー
ミラベル
ミルクチョコレート
ミルポワ
ミートソース
ミートボール
ムスト
ムラサキイガイ
ムラサキイモ
ムールヴェードル
メカジキ
メキャベツ
メジナモドキ
メルゲーズ
メルルーサ
メルロー
メレンゲ
メース
メープルシュガー
モッツァレッラ
モルビエ
モントレー・ジャック
ヤギ乳
ヤギ肉
ヤグルマギク
ヤシ油
ヤマドリタケ
ヤーコン
ヨウ素添加塩
ヨモギ
ヨーグルト
ヨーロッパアカザエビ
ヨーロッパアナゴ
ヨーロッパイガイ
ヨーロッパイチョウガニ
ヨーロッパウミザリガニ
ヨーロッパエビジャコ
ヨーロッパキダイ
ヨーロッパコウイカ
ヨーロッパソール
ヨーロッパホタテガイ
ヨーロピアンシーバス
ヨーロピアンスプラット
ヨーロピアンパーチ
ライスヌードル
ライスフレーク
ライマメ
ライム
ライムギ
ライムジュース
ライ麦フレーク
ライ麦粉
ラクレット
ラザニア
ラズベリー
ラッカセイ
ラディッキオ
ラディッシュ
ラビオリ
ラベンダー
ラベージ
ラム
ラムソン
ラム肉
ラム酒
ラード
ラードン
リキュール
リコッタ
リモンチェッロ
リョクトウ
リングイネ
リンゴジュース
リンゴンベリー・ジャム
リンゴ酢
リヴァロ
リーキ
ルイボス
ルタバガ
ルッコラ
ルバーブ
ルピナス豆
ルブロション
ルリジサ
レイシ
レイリョウコウ
レッド・レスター
レムラード・ソース
レモネード
レモン
レモンの皮
レモングラス
レモンジュース
レモンバーベナ
レモンバーム
レンコン
レンズマメ
レンネット
レーズン
ロゼワイン
ロックフォール
ロブスタコーヒー
ロブスター
ロマネスコ
ロメインレタス
ローストピーナッツ
ローズウォーター
ローズヒップ
ローズマリー
ローゼル
ローチ
ローマンカモミール
ローヤルゼリー
ローリエ
ロールド・オーツ
ワイン
ワインビネガー
ワカメ
ワケギ
ワサビ
ワッフル
ワヒーヨ
ヴィネグレットソース
ヴェステルボッテン・チーズ
七面鳥肉
乳清
乳脂肪
乳製品
亜麻仁
亜麻仁油
全乳
全卵
全粉乳
加糖練乳
動物性脂肪
北極イワナ
卵
卵パスタ
卵白
卵黄
味噌
唐辛子
塩
塩バター
塩水
塩漬け玉ねぎ
大豆
大豆油
天かす
家禽肉
小松菜
小麦ふすま
小麦フレーク
小麦全粒粉
小麦粉
山椒
強化ワイン
抹茶
文旦
日本酒
昆布出汁
春雨
杏仁
杏子
杜松果
松の実
果汁
果物
枝豆
柚子
柿
栗
根菜
根魚
梨
梨ジュース
植物性脂肪
植物油
椎茸
水
水牛の乳
氷
氷砂糖
油
海塩
海水魚
海老ペースト
海苔
海藻
液卵
淡水魚
湧水
澄ましバター
炭酸水
無糖練乳
無脂肪牛乳
煎茶
片栗粉
牛ハツ
牛乳
牛肉
牛蒡
玄米
玉ねぎ
玉ねぎパウダー
発泡性ワイン
発酵乳製品
白ごま
白だし
白ワイン
白ワインビネガー
白砂糖
白米
白胡椒
砂糖
碾茶
種子
種実
穀物粉
穀粉
米
米こうじ
米ぬか
米粉
米酢
粉乳
粉砂糖
粗糖
精白大麦
糖蜜
糖酢醤
糸もやし
紅茶
紅麹
純正ごま油
絹さや
綿実油
緑茶
緑豆スプラウト
羊乳
羊乳チーズ
肉
肉スープ
胡椒
胡瓜
胡麻ペースト
脱脂ココアパウダー
脱脂粉乳
芝麻醤
花椒
苺ジュース
茶
菜種
菜種油
蒲鉾
蒸留水
蕎麦粉
藻類
蜂蜜
角叉
調味料
豆
豆乳
豆腐
豚タン
豚レバー
豚肉
豚脂
赤たまねぎ
赤キャベツ
赤スグリ
赤ビーツ
赤ピーマン
赤レンズ豆
赤ワイン
赤米
酒精強化ワイン
酢
酵母
醤油
野菜
野菜汁
金時豆
金柑ジュース
雑穀
餡
香辛料
馬肉
魚
魚油
魚肉練り製品
魚醤
鰹節
鳥肉
鴨脂
鶏卵
鶏油
鶏肉
鶏肉スープ
鹿肉
麦水飴
麦汁
麦芽
麦芽シロップ
麹菌
麺
黄ピーマン
黒いんげん豆
黒ごま
黒サルシファイ
黒人参
黒大豆
黒目豆
黒砂糖
黒米
黒糖
黒胡椒$names$),
    ('ka', $names$აბსენტი
ავოკადო
ალაო
ალისარჩული
ალისარჩულის ზეთი
ალუბალი
ამერიკული ასთაკვი
აჟანის უნგრულა
არაჟანი
არაქისი
არტიშოკი
არქტიკული გოჭალა
ასლი
ატრია
ბაგეტი
ბადრიჯანი
ბალი
ბამბის ზეთი
ბანანი
ბარამბო
ბარდა
ბასმატი
ბატატი
ბატკნის ხორცი
ბეარნის სოუსი
ბეზე
ბეკონი
ბერე ბოსკი
ბოლოკი
ბოლონეზეს სოუსი
ბოსტნის ისპანახი
ბოსტნის რეჰანი
ბოცვრის ხორცი
ბრენდი
ბრი
ბრინჯი
ბრიოში
ბრიუსელის ვარდკაჭაჭა
ბრიუსელის კომბოსტო
ბროკოლი
გაზიანი წყალი
გარგარი
გვაწა ზანდური
გვირილა
გლუკოზა
გოგრა
გოჯი ბერი
გრეიპფრუტი
გუავა
გუარანა
დათვისსოკო
დარიჩინი
დიდგულა
დიდი კამა
დუმასოკო
ემენტალი
ერბო
ვანილის ნაყინი
ვაფლი
ვაშლატამა
ვაშლი
ვერბენა ლიმონისა
ვერმუტი
ვილიამსის მსხალი
ვირთევზა
ზარდანჩო
ზაფხულის მანჭკვალა
ზეთი
ზეითუნის ზეთი
ზღვის ეშმაკი
ზღვის მარილი
თამარინდი
თაფლი
თევზი
თეთრი ღვინო
თეთრი შაქარი
თეთრი შოკოლადი
თესლი
თინუსი
თირკმელა სოკო
თხის ყველი
ინდაურის ხორცი
კაკალი
კალე
კალმარი
კალმახი
კამა
კაპარჭინა
კარაქი
კარი
კარტოფილი
კარტოფილის პიურე
კეჟერა
კეტა
კეტჩუპი
კეფირი
კვერცხი
კივი
კინკანი
კინოა
კირშვასერი
კიტრისუნა
კომბოსტო
კულტურული ქამა
კუსკუსი
ლავანდი
ლავრაკი
ლაზანია
ლაიმი
ლანგუსტი
ლიმონათი
ლიმონი
ლიმონის ბალახი
ლიმონჩელო
ლიქიორი
ლიჩი
მაასდამი
მაგარი ხორბალი
მადერა
მაიონეზი
მაკარონი
მანგო
მანდარინი
მარასკინო
მარგარინი
მარციპანი
მასკარპონე
მატე
მაყვალი
მდოგვი
მდოგვის თესლი
მერლანგი
მზესუმზირის ზეთი
მზესუმზირის თესლი
მინტაი
მირაბელი
მიქლიო
მიწავაშლა
მიწამაყვალა
მიხაკი
მოივა
მოცარელა
მოცვი
მჟავე კომბოსტო
მჟაუნა
მსხალი
მწვანე ჩაი
მჭადა სოკო
ნარინჯი
ნაღები
ნაყინი
ნაჩო
ნერკა
ნიახური
ნიორი
ნორი
ომლეტი
ოროვანდი
ოხრახუში
პალმის ზეთი
პანა კოტა
პაპრიკა
პარმეზანი
პეკორინო
პესტო
პილპილი
პირშუშხა
პიტა
პიტნა
პიურე
პიქშა
პომიდვრის სოუსი
პომიდორი
პორტვაინი
პრასი
პური
რავიოლი
რაფსი
რაფსის ზეთი
რენკლოდი
რვაფეხა
რიკოტა
როზმარინი
რუკოლა
რძე
რძიანა სოკოები
რძიანი შოკოლადი
რძის პროდუქტი
საზამთრო
სალიამი
სამკურნალო გვირილა
სარდინი
სატაცური
საფუარი
საწებელი
საჭმელი თირკმელა-სოკო
საჭმელი სოკო
სახამებელი
სელის ზეთი
სელის თესლი
სიდრი
სიმინდი
სკუმბრია
სოიას სოუსი
სოიის ზეთი
სპაგეტი
სტავრიდა
სტაფილო
სუფრის მარილი
ტარო
ტარხუნა
ტეკილა
ტეფტელი
ტოფუ
ტურნეფსი
ულუმბო
უცხო სუნელი
ფეტა
ფლერდორანჟი
ფორთოხალი
ფორთოხლის წვენი
ფრინველის ხორცი
ფუტკრის რძე
ფქვილი
ქათამი
ქაფშია
ქერი
ქინძი
ქორჭილა
ქოქოსი
ღანძილი
ღვიის კენკრა
ღვინო
ღიღილო
ღლაბუტა
ღორისქადა
ღურკანა
ყავა
ყველი
ყინული
ყურა სოკო
ყურძენი
ყურძნის წვენი
შავი შოკოლადი
შავქლიავი
შალგი
შამპანური
შაქარი
შაქრის ლერწამი
შაქრის ჭარხალი
შვრია
შოკოლადი
შტოში
ჩაი
ჩამიჩი
ჩედერი
ჩვეულებრივი დუმასოკო
ჩვეულებრივი ხურტკმელი
ჩრდილოეთის ორაგული
ჩრდილოური პუტასუ
ცერცვი
ცისარტყელა კალმახი
ციტრუსი
ცომი
ცქრიალა ღვინო
ცხვრის რძე
ძაძა
ძირა
ძირთეთრა
ძირტკბილა
ძირხვენა
წითელი კომბოსტო
წითელი ღვინო
წითელი ხახვი
წიწაკა
წიწმატი
წყალი
წყალმცენარეები
წყლის წიწმატი
წყნარი ოკეანის ვირთევზა
ჭვავი
ჭინჭარი
ჭლაკვი
ხანჭკოლა
ხარისფაშვა
ხაჭო
ხახვი
ხახვის მწნილი
ხეთამხალი
ხერესი
ხილი
ხმელი ქინძი
ხორბალი
ხორბლის ფქვილი
ხსნადი ყავა
ჯავზი
ჯანჯაფილი
ჯანჯაფილის თაფლაკვერი
ჯიმლა
ჯინი
ჰალუმი
ჰარისა
ჰომარი
ჰუმუსი$names$),
    ('ko', $names$가금육
가다랑어
가루 설탕
가마보코
가메
가쓰오부시
가이란
가재
가지
간장
갈파래
감
감자
감자 녹말
갑오징어
강낭콩
강화 포도주
건포도
검은눈콩
검은쇠채
게
겨기름
겨자 소스
겨자무
겨자씨
견과
계피
고구마
고기 국물
고기완자
고기풀
고등어
고량강
고르곤졸라
고수
고추
고추냉이
곡물 가루
곰보버섯
곱사연어
과라나
과일
구기자
구아바
구즈베리
국수
굴
귀리
귀리유
그라나 파다노
그레이프프루트
그레이프프루트 주스
그뤼예르
그르나쉬
그물버섯
근대
글레이즈
글루코스
금귤
기름
기버터
김
김치
까리냥
깟씨
꼬막
꽃상추
꾀꼬리버섯
나도팽나무버섯
나일농어
나초
낙지
날개다랑어
남방개
납작 복숭아
납작귀리
노른자
녹두
녹말
녹차
뇌샤텔 치즈
누가
누룩곰팡이
누에콩
느타리
다랑어
다시마
다크 초콜릿
단고추
달걀
달걀 파스타
달팽이
닭고기
닭기름
닭새우
담치류
당근
당근 주스
당면
당밀
대구
대구류
대서양고등어
대서양대구
대서양연어
대서양청어
대파
도미
동물성 기름
동아
동양계 호박
돼지 껍데기
두부
두송자
두유
둘세 데 레체
듀럼밀
등심
디종 머스터드
딜
딸기
땅콩
땅콩가루
땅콩기름
땅콩버터
뚱딴지
라구 볼로녜세
라드
라디키오
라벤더
라비올리
라임
라자냐
라즈베리
라클레트
램슨
러비지
레닛
레모네이드
레몬
레몬 껍질
레몬그래스
레몬밤
레몬버베나
레물라드
렌즈콩
로메인상추
로부스타 커피
로열젤리
로제 와인
로젤
로즈메리
로즈힙
로치
로크포르
루바브
루이보스
루콜라
르블로숑
리마콩
리몬첼로
리바로
리치
리코타
리큐어
링귀네
마
마가린
마늘
마데이라 포도주
마라스키노
마루아유
마리네이드
마스카르포네
마요네즈
마저럼
마지팬
마카
마테차
마편초
말고기
말벡
말차
맛젖버섯
망고
매시트 포테이토
매실
머랭
머스캣 오브 알렉산드리아
머스코바도 설탕
머스트
메도스위트
메를로
메밀
메이스
메추리알
면실유
멸치
명태
모르비에
모차렐라
목살
목이버섯
몬터레이 잭
묑스테르
무
무당연유
무르베드르
무지개송어
무화과
물
물냉이
물소젖
뮈슬리
미국가재
미국바닷가재
미라솔고추
미르푸아
미림
미몰레트
미소된장
미역
민감초
민물고기
밀
밀가루
밀고기
밀기울
밀크 초콜릿
바게트
바나나
바닐라
바닐라 아이스크림
바닷가재
바닷말
바닷물고기
바스마티
바질
박하
발사믹 식초
발포성 포도주
발효유
밤
방울다다기
방울토마토
배
배추
백리향
백미
백설콩
백양파
백포도주
버섯
버찌
버터
버터기름
벌꿀
베르무트
베산
베샤멜 소스
베아르네즈 소스
베이컨
베이킹파우더
병아리콩
보구도미
보리
보리새우
보리쌀
보리지
보이즌베리
보포르
복숭아
부상화
북대서양대구
분유
불구르
브랜디
브로스
브로콜리
브리
브리 드 모
브리오슈
브리틀
블랙 코린트
블랙베리
블랙올리브
블랙타이거 새우
블뢰 도베르뉴
블루 치즈
블루베리
비네그레트
비단그물버섯
비스킷
비지
빵
빵가루
빵열매
빵효모
뿌리채소
사고
사과
사과 주스
사과식초
사과주
사보이양배추
사슴고기
사워도
사워크림
사탕무
사탕무당
사탕수수
사탕수수당
산갈치
산유
살구
살구씨
살라미
삶은 달걀
삼겹살
새눈고추
새우
생강
생강가루
생선
생선기름
샤르도네
샤슬라
샴페인
서양민들레
서양송로
서양접골목
서양톱풀
서양호박
석류
설탕
설탕당근
설태너
섭조개
세몰리나
세미용
세이지
셀러리
셀러리악
셜롯
셰리
소금
소금물
소스
송어류
쇠고기 육수
쇼트브레드
수레국화
수박
수영
숙주나물
순무
순참기름
슈가스냅완두
스메타나
스캄피
스파게티
스페퀼로스
스펠트밀
스피룰리나
스피어민트
시금치
시라
시럽
시어 버터
식물성 기름
식초
실론계피
실바너
쌀
쌀가루
쌀겨
쌀국수
쌀식초
쐐기풀
쓴귤
씨
아로니아
아르간기름
아마레토
아마씨
아마인유
아메리카대왕오징어
아보카도유
아봉당스
아슈와간다
아스파라거스
아스픽
아시아고
아욜리
아이스크림
아이오딘 첨가 소금
아티초크
안초비 페이스트
알로에 베라
압생트
야자당
야자심
야자유
양귀비 씨
양배추
양송이
양젖
양젖 치즈
양파
양파가루
어린양고기
얼음
에담 치즈
에르브 드 프로방스
에머밀
에멘탈 치즈
에스플레트고추
연어
열빙어
염소고기
염소젖
염소젖 치즈
엿기름
영양효모
오렌지
오렌지 주스
오렌지꽃물
오리기름
오리알
오믈렛
오소이라티
옥수수
옥수수 녹말
옥수수 시럽
옥수수 알
옥수수기름
온주귤
올리브
올리브유
올스파이스
와플
완두
완두 짜개
외알밀
우락유
우스터셔 소스
우유
울금
월계수 잎
월귤잼
유라시아민물농어
유럽농어
유제품
유지방
유채
유채유
유청
육두구
인스턴트커피
잇꽃
자우어크라우트
잣
장미수
재스민쌀
저먼캐모마일
저지방 우유
적채
적포도주
정어리
정제수
정향
조개
조미료
주키니호박
죽순
줄농어
증류수
진
진들딸기
진저브레드
진판델
차
차이브
참굴
참기름
참깨
참깨 소스
참다래
참문어
찹쌀
창질경이
채소 국물
천일염
청경채
청호로파
체더 치즈
체리
체리고추
초리소
초콜릿
초피
치아씨
치즈
치폴레
칠면조고기
카다멈
카람볼라
카렌듈라
카르나롤리
카르둔
카망베르
카베르네 소비뇽
카베르네 프랑
카사바
카샤
카옌고추
카카오 매스
카카오 버터
카피르라임
칼라마타 올리브
캉탈
캐러웨이
캐모마일
캐슈넛
캔털루프
커리 가루
커리 페이스트
커리가루
커피
커피원두
케이크
케일
케첩
케피르
코코넛
코코넛 밀크
코코넛워터
코코아
코코아 가루
코코야자당
코티하 치즈
콘샐러드
콜라비
콜비 치즈
콩
콩기름
콩소
콩테
쿠민
쿠스쿠스
퀴노아
크넬
크랜베리
크레프
크렘 프레슈
크루통
크림
크림 소스
크바르크
큰노랑꽃자리풀
큰다닥냉이
클로렐라
키르시바서
타라곤
타마린드
타피오카
탄산수
탈레조
탈리아텔레
탈지유
테킬라
토끼고기
토란
토마토
토마토 소스
토마토 퓌레
틸지터
파
파류
파르미자노 레자노
파스타
파슬리
파파야
파프리카
판나 코타
팔각
팜유
팥
패티
페셀
페스토
페코리노
페타
페퍼로니
펜네
포도
포도 주스
포도박 브랜디
포도씨유
포도주
포르투 포도주
포크 커틀릿
폰티나
퐁당
퐁레베크
푸름 당베르
풋강낭콩
퓌레
프로마주 블랑
프로마주 프레
프로볼로네
프룬
프리케
플레이크 소금
피노 누아르
피키요고추
피타
필미엘크
핑크페퍼
하리사
하바르티
하스 아보카도
하우다 치즈
할라페뇨
할루미
핫소스
해덕대구
해바라기 기름
해바라기 씨
향두구
헤이즐넛
현미
호두
호두기름
호라산밀
호랑이콩
호밀
호박
호박씨
호박씨유
홍국
홍미
홍연어
홍차
홍화기름
화이트 초콜릿
화자오
황다랑어
황새치
회향
효모
훔무스
흑미
흑설탕
흰 설탕
흰다리새우
흰목이
흰자$names$),
    ('lt', $names$abrikosas
absentas
actas
agrastas
aguonos
agurkai
agurkvaisis
akmens druska
alaus mielės
aliaskinė rudagalvė menkė
aliejus
alyvpalmių aliejus
alyvuogių aliejus
amaretas
amerikinis omaras
anakardžiai
ankštis
ančiuviai
apelsinas
apelsinų žievelė
apyniai
arabikos kava
arbata
arbūzas
argentininė jūrinė lydeka
aronija
askaloniniai česnakai
atlantinė lašiša
atlantinė menkė
atlantinė skumbrė
augaliniai aliejai
augaliniai riebalai
auksaspalvis sirupas
avies pienas
avietė
avinžirniai
avižiniai dribsniai
avižų aliejus
avokadas
avokadų aliejus
baklažanas
baltas šokoladas
baltasis cukrus
baltojo vyno actas
balzaminis actas
bambuko ūglis
bananai
basmati ryžiai
batatas
batatinė dioskorėja
bedyglė gervuogė
bičių pienelis
bolivinė balanda
bolonijos padažas
braziliniai riešutai
braškė
brendis
bri
briedžiukas
brijošė
briuselio kopūstas
brokolis
bruknė
bulvių košė
bulvių krakmolas
bulvė
burokas
burokėlių mišrainė
ceiloninis cinamonas
cheresas
ciberžolė
cidonija
cinamonas
citrina
citrinų aliejus
citrinų pektinas
citrusinių vaisių pektinas
cukinija
cukranendrė
cukraus pudra
cukraus sirupas
cukriniai žirniai
cukrinis runkelis
cukrus
daržinis špinatas
daržinė pupelė
datulė
dašis
dažinis dygminas
didysis greipfrutas
didysis moliūgas
didysis nilinis ešerys
dilgėlė
druska
dryžasis tunas
dumbliai
duona
durklažuvė
dvigrūdis kvietys
dvisporis pievagrybis
dygliuotasis šaltalankis
dygusis artišokas
džinas
džiovinti persikų gabalėliai
edamas
elniena
ementalio sūris
erškėtuogė
estragonas
europinis ančiuvis
europinis omaras
ešerys
feta sūris
figa
garstyčios
garstyčių milteliai
garstyčių sėklos
gaudos sūris
gauruotoji soja
gazuotas vanduo
geltonoji slyva
geltonpelekis tunas
gervuogė
ghi
glaistas
glitimas
gliukozė
gluosninė kreivabudė
graikiniai riešutai
graikinių riešutų aliejus
greipfrutas
greipfrutų sultys
grietinė
grietinėlė
grikių košė
griliažas
grujer
grynas sezamų aliejus
grūdų miltai
guarana
gvazdikėliai
gėlavandenės žuvys
gūžinis kopūstas
humusas
išrūgos
išrūgų milteliai
išspaudų brendis
jamaikinė kinrožė
japoninis pipirkrienis
japoninė pupuolė
jautiena
jautienos želatina
joduota druska
juodadėmė menkė
juodieji pipirai
juodieji serbentai
juodoji arbata
juodoji ceilono arbata
juoduogis šeivamedis
jūriniai karosai
jūrinis ungurys
jūrinė plekšnė
jūros druska
jūržolės
kadagio uogos
kakava
kakavos glaistas
kakavos masė
kakavos milteliai
kakavos sviestas
kalakutiena
kalendra
kaliaropė
kalmarai
kamamberas
kamutas
kantarai
karambola
karamelizuotas cukraus sirupas
karamelizuotas sirupas
karis
kartusis apelsinas
kava
kefyras
kepimo mielės
keta
kečupas
kiauliena
kiaulienos kumpis
kiaulienos lašiniai
kiaulienos mentė
kiaulienos mėsa
kiaulienos nugarinė
kiaulienos želatina
kiaulpienė
kiaušinio trynio milteliai
kiaušinio trynys
kiaušinis
kiaušinių milteliai
kietasis kvietys
kietųjų kviečių kruopmilčiai
kietųjų kviečių manų kruopos
kilnioji blezdingūnė
kininis cinamonas
kinkanas
kivis
klementinai
kmynas
kmynų sėklos
kokosas
kokoso riebalai
kokosų aliejus
kokosų pienas
kokosų vanduo
kombu
kopūstai
korėjietiški porai
krabas
krakmolas
krapas
kriaušė
kukurūzai
kukurūzų aliejus
kukurūzų dribsniai
kukurūzų krakmolas
kukurūzų kruopos
kukurūzų miltai
kukurūzų sirupas
kuminas
kuprė
kuskusas
kvapusis bazilikas
kvapusis pipiras
kvietinė mėsa
kviečiai
kviečių dribsniai
kviečių glitimas
kviečių krakmolas
kviečių manų kruopos
kviečių raugas
kviečių salyklas
kviečių sėlenos
laiškinis česnakas
lapiniai kopūstai
lapinis burokėlis
lauminis mažūnis
lazanija
lazdynų riešutai
ledai
ledas
ledjūrio menkė
levanda
liesi kakavos milteliai
likeris
limonadas
limončelas
lingviniai
linų sėmenys
ličis
lubinai
lydytas sviestas
mairūnas
majonezas
makadamijų riešutai
makaronai
malti džiūvėsiai
mandarinas
mandarinų žievelės
mangai
manų kruopos
marcipanas
margarinas
marinatas
marsala
maskarponė
matė
medus
melasa
menkė
merlangas
meškinis česnakas
mielės
miežiai
miežių salyklas
migdolai
migdomoji vitanija
miltai
miuslis
mocarela
moliūgas
moliūgų sėklų aliejus
morkos
muskato riešutas
mėta
natūralūs ryžiai
načios
nektarinas
nenugriebtas pienas
nenugriebto pieno milteliai
nesaldintas kondensuotas pienas
nuga
nugriebtas pienas
nugriebto pieno milteliai
obuolių pektinas
obuolių sultys
obuolių tyrė
obuolys
omaras
omletas
ožkos pienas
ožkos sūris
padažas
pagardas
pagelai
palmių riebalai
palmės šerdis
papaja
paprastasis aštuonkojis
paprastasis kadagys
paprastasis karšis
paprastasis pankolis
paprastasis pastarnokas
paprastasis rėžiukas
paprastasis saldymedis
paprastasis trimitėlis
paprastasis vilkešeris
paprastieji tunai
paprastoji kelmiukė
paprastoji kraujažolė
paprastoji kuoja
paprastoji tekšė
paprastoji vilkžuvė
paprastoji šiaurinė krevetė
paprastosios stauridės
paprika
parmezanas
pasta
pasterizuotas nugriebtas pienas
pasukos
paukštiena
pekininis kopūstas
pelinkovacas
pelkinė vingiorykštė
persimonas
peruvinė pipirnė
pesto padažas
petražolė
pienas
piengrybis
pieniško šokolado glaistas
pieno milteliai
pieno produktas
pieno riebalai
pilno grūdo avižiniai dribsniai
pilno grūdo kviečių dribsniai
pipirai
pipirmečių aliejus
pipirmėtė
pistacijos
pomidoras
pomidorų milteliai
poras
portveinas
prieskoniai
provanso žolės
pupa
putojantis vynas
pušyninė rudmėsė
pyragas
rabarbaras
rapsas
rapsų aliejus
raudona paprika
raudonasis pipiras
raudonieji burokėliai
raudonieji serbentai
raudonoji lašiša
raudonėlis
raudonžiedė pupelė
raugas
rauginti kopūstai
raukšlėtasis melionas
ravioliai
razina
riešutas
rokforas
rooibos
ropė
rozmarinas
rožinis vynas
rudasis cukrus
rugiagėlė
ruginiai dribsniai
ruginiai miltai
rugys
rukola
ryžiai
ryžių krakmolas
ryžių miltai
ryžių sėlenų aliejus
rūgpienis
sagas
saldintas kondensuotas pienas
saldintas sutirštintas nugriebtas pienas
saldžioji paprika
saldžiųjų bulvių makaronai
saldžiųjų išrūgų milteliai
salota
salotinė trūkažolė
salyklas
salykliniai kviečių miltai
salyklo actas
saulėgrąža
saulėgrąžų aliejus
saulėgrąžų branduoliai
saulėgrąžų riebalai
savojinis kopūstas
sepijos
sezamas
sezamo sėklos
sezamų aliejus
siauralapis gyslotis
sidras
sirupas
siūlauodegiai jūrkaršiai
skrebučiai
skrudinti žemės riešutai
skrudintų sezamų aliejus
slyva
smulkiavaisiai slyviniai pomidorai
soja
sojų aliejus
sojų išspaudos
sojų padažas
sojų pasta
sojų pienas
sojų varškė
soros
spagečiai
spanguolė
spelta
spindulinė pupuolė
spirgai
spirito actas
spirituotas vynas
spirulina
sraigė
stambiauogė spanguolė
stintenė
strimelė
sultinys
sviestas
sviestinis moliūgas
sviestmedžių aliejus
sviestmedžių riebalai
svogūnai
svogūnas
svogūnų milteliai
sėjamasis grikis
sėjamoji aviža
sėjamoji pipirnė
sėkla
sėmenų aliejus
sūrio milteliai
sūris
sūrymas
tahinis
taljateliai
tamsusis sirupas
tekila
tešla
tikrasis artišokas
tikrasis imbieras
tikrasis kazlėkas
tikrinis baravykas
tilžės sūris
tirpi kava
topinambas
trešnė
triušiai
trumas
upėtakis
vaisius
vaisių pektinas
vaistinis smidras
vaistinė agurklė
vaistinė gelsvė
vaistinė medetka
vaistinė melisa
vaistinė ožragė
vaistinė ramunė
vaistinė verbena
vaivorykštinis upėtakis
valgomasis briedžiukas
valgomasis krienas
valgomasis lęšis
valgomasis manijokas
valgomasis ridikas
valgomasis salieras
valgomasis česnakas
valgomieji grybai
valgomoji gelteklė
valgomoji kolokazija
valgomoji pasiflora
valgomoji rūgštynė
valgomoji voveraitė
vanduo
vanilinis cukrus
vanilė
vanilės milteliai
varnalėša
varškės sūris
vasarinis trumas
vermutas
vienagrūdis kvietys
visų grūdo dalių avižiniai miltai
visų grūdo dalių kviečių miltai
visų grūdo dalių ruginiai miltai
višta
vištos krūtinėlė
vynas
vynuogių sėklų aliejus
vynuogė
vyšnia
vėgėlė
ylalapis kardamonaitis
čederis
česnakas
česnakų milteliai
čiobrelis
čipotlė
šakniavaisis
šalavijas
šaltiena
šaltinio vanduo
šaltmėtė
šampanas
šermukšnių uogos
šilauogė
šilinis kazlėkas
širdutės
šliužo fermentas
šokoladas
šokoladinis glaistas
šokoladinis padažas
šokolado gabaliukai
šoninė
šparaginė pupelė
šparaginės pupelės
šprotas
šukutės
žagrenis
žalieji žirneliai
žalioji arbata
žalioji citrina
žemės riešutai
žemės riešutų aliejus
žemės riešutų sviestas
žirnis
žuvies želatina
žuvis
žuvų taukai$names$),
    ('lv', $names$absints
acerolas milti
agaves sula
agaves sīrups
aitas piens
aitas siers
alveja
ananāss
ananāsu sula
apelsīna miziņas
apelsīns
apelsīnu sula
apiņi
aprikoze
arbūzs
aronijas
artišoks
asaris
astoņkājis
atlantijas lasis
atlantijas makrele
augu eļļas
augu tauki
augļi
augļu dārzeņi
augļu sula
auna zirņi
austeru sānause
auzu milti
auzu pārslas
avenes
aveņu sula
aļģes
baklažāns
baltais cukurs
baltie pipari
baltvīns
baltā šokolāde
balzametiķis
bambusa dzinumi
banāni
basmati
batāte
baziliks
bearnaise mērce
bekons
bezē
bešamela mērce
bietes
biezenis
biezpiens
biešu cukurs
biskvīta cepums
brazīlijas rieksti
brendijs
brieža gaļa
briseles kāposti
brokoļi
brētliņa
brūnais cukurs
bulgurs
buljons
bumbieris
burkāns
cepamais pulveris
ceratonijas pupiņas
cidonija
cietais kviesis
ciete
cieto kviešu manna
cigoriņi
citronmētra
citronpipari
citrons
citronu pulveris
citronu sula
citrusaugļi
cukura sīrups
cukurbietes
cukurniedres
cukurniedru cukurs
cukurniedru melase
cukurs
cukurzirņi
cāļa ādas
cūkgaļa
cūkpiene
cūku tauki
destilēts ūdens
diedzētas pupiņas
dilles
divgraudkvieši
diždadži
dzirkstošais vīns
dzērvene
dārza atmatene
dārza zemene
dārza zirņi
dārzeņi
džins
egļu baravika
ementāles siers
estragons
etiķis
eļļa
fenhelis
feta
forele
frikadeles
galerts
galviņkāposti
garšviela
garšvielas
gaudas siers
gaļa
glazūra
gliemezis
glikoze
graudainā sviestbeka
graudaugi
graudu milti
grauzdēti zemesrieksti
greipfrūts
greipfrūtu sula
grieķu trigonella
griķi
griķu biezputra
guarana
gurķi
gāzēts ūdens
gī
hlorella
ierauga kultūra
iesala kviešu milti
iesals
indijas rieksti
ingvers
jodētais sāls
jogurta pulveris
jogurts
jēra gaļa
jērs
jūras aļģes
jūras sāls
kafija
kajēnas pipari
kakao
kakao ar samazinātu tauku saturu
kakao masa
kakao pulveris
kakao pulveris ar zemu tauku saturu
kakao pupiņa
kakao sviests
kalmāri
kamambērs
kanēlis
kaperi
karambola
karamelizēts cukura sīrups
kardamons
karijs
kartupelis
kartupeļi
kartupeļu biezenis
kartupeļu ciete
kartupeļu pārslas
kazas siers
kazene
kefīrs
kečups
kinoja
kivi
kliņģerīte
kokosrieksts
kokosriekstu cukurs
kokosriekstu eļļa
kokosriekstu piens
kokosriekstu sula
kokosriekstu tauki
kolokāzija
kolrābis
kombu
koriandrs
krabji
kressalāti
krils
krokainā endīvija
krustnagliņas
krāsu saflors
krējums
kukurūza
kukurūzas ciete
kukurūzas milti
kukurūzas sīrups
kumīns
kurkuma
kuskuss
kvieši
kviešu ciete
kviešu ieraugs
kviešu klijas
kviešu lipeklis
kviešu milti
kāposti
kārvele
kūka
laims
lakrica
laksis
lapu dārzeņi
lapu kāposti
lasis
lauka pupa
lauru lapas
lavanda
lazanja
lazdu rieksti
laša eļļa
ledus
ledus salāti
liellopa gaļa
liellopa tauki
lielogu dzērvene
limonāde
limončello
lingvīne
lini
linu sēklas
lipeklis
lipīgie rīsi
liķieris
lupīna
lācene
lāčpurni
lēcas
līčija
maize
maizes ieraugs
maizes raugs
maizeskoka auglis
majonēze
majorāns
makadāmijas rieksti
makrele
mandarīna miziņas
mandarīns
mandeles
mandeļu skaidiņas
mango
manioka
manna
marakuja
marcipāns
margarīns
matē
maurloks
mača
medus
melase
mellenes
melnais burkāns
melnais plūškoks
melnie pipari
melno burkānu sula
melnsakne
melnā tēja
menca
mencu aknas
merlangs
mežrozīšu augļi
mieži
miežu iesals
miežu putraimi
milti
mocarella
muskatrieksti
mājputns
mārrutks
mērce
mētras
mīdija
mīkla
neapstrādāta olīveļļa
nektarīns
nuga
nātres
nūdeles
ogas
ola
olas baltums
olas dzeltenums
olu dzeltenuma pulveris
olu pulveris
olīva
olīveļļa
omlete
omāri
palmu cukurs
palmu eļļa
palmu tauki
paniņas
papaja
paprika
parastais kadiķis
parastais ķirbis
parastā gailene
parastā sviestbeka
parastā vīgrieze
parastās pupiņas
parmezāns
pasta
pastinaks
pekanrieksti
pekorīno
pelašķis
pelēkie zirņi
persiks
peru pieniņš
pesto
piena produkti
piena pulveris
piena tauki
piena šokolāde
piens
pikša
pilngraudu auzu pārslas
pilngraudu kviešu milti
pilngraudu milti
pilnpiena pulveris
pilnpiens
pipari
piparkūka
piparmētra
pistāciju rieksti
pita
platlapu endīvija
plaudis
plūme
portvīns
priežu rudmiese
prosa
puravi
pākšaugi
pētersīļi
pīlādžogas
pļavas skābene
pūdercukurs
rabarbers
rapšu eļļa
rauda
raudene
raugs
redīsi
reņģe
rieksts
rietumindijas citronzāle
rokfors
romiešu salāti
rooibos tēja
rozmarīns
rozīnes
rudzi
rudzu ieraugs
rudzu iesala milti
rudzu iesals
rudzu milti
rudzu pilngraudu milti
rudzu pārslas
rudzupuķe
rīsi
rīsu ciete
rīsu milti
rīvmaize
rūgtais apelsīns
rūgušpiens
sakņaugs
salami
saldais ķirsis
saldas sūkalas
saldināts iebiezinātais piens
saldināts iebiezināts vājpiens
saldkrējuma sviests
saldo sūkalu pulveris
saldā kukurūza
saldējums
salvija
salātlapas
sardīne
sarkanais galviņkāposts
sarkanie asie pipari
sarkanvīns
sarkanā paprika
sarkanās jāņogas
sarkanās pupiņas
saulespuķes
saulespuķu eļļa
saulespuķu sēklas
saulespuķu tauki
savojas kāposti
selerija
selerijas sakne
sezama sēklas
sezams
sidrs
siera pulveris
siers
sinepes
sinepju pulveris
sinepju sēklas
skābais krējums
skābpiena produkti
skābēti kāposti
smaržīgie pipari
smaržīgā kumelīte
smiltsērkšķis
soja
sojas mērce
sojas piens
sojas pupas
sojas pupiņu milti
spageti
sparģeļi
speltas kvieši
spināti
spirta etiķis
strimala
sula
svaigais siers
sviesta ķirbis
sviests
sāls
sējas auzas
sējas melnsēklīte
sēkla
sēne
sēpijas
sēņu pulveris
sīpoli
sīpols
sīpolu pulveris
sīrups
sūkalas
sūkalu pulveris
tahini
taljatelle
tamarinds
tekila
tilzītes siers
timiāns
tofu
tomāts
tomātu mērce
tomātu pasta
tomātu pulveris
topinambūrs
trekna zivs
truši
tumšais sīrups
tumšā šokolāde
tuncis
turnepsis
tēja
tītari
upene
vafele
valrieksts
vaniļa
vaniļas cukurs
varavīksnes forele
vaska pupiņas
vista
vistas gaļa
vistas krūtiņas fileja
vājpiena pulveris
vājpiens
vārīta ola
vīnogas
vīns
vīģe
zaļie zirnīši
zaļā olīva
zaļā tēja
zaļās pupiņas
zeltainais sīrups
zeltainās pupiņas
zemesrieksti
zemesriekstu sviests
zemeņu biezenis
ziedkāposti
zilmuguras lasis
zirga gaļa
zirņi
zirņu ciete
zivis
zivju eļļa
zobenzivs
zvaigžņu anīss
ābols
ābolu biezenis
ābolu sula
ārstniecības gurķene
ārstniecības kumelīte
ārstniecības lupstājs
ārstniecības verbēna
čedars
čia sēklas
čili pipari
ērkšķogas
ķimenes
ķimeņu sēklas
ķiploks
ķiploku pulveris
ķirbis
ķirbju sēklas
ķirši
ķīnas jamss
ķīnas kāposti
ķīnas kāposts
šalotes sīpoli
šampanietis
šaurlapu ceļteka
šokolāde
šī sviests
šķiņķis
ūdens
ūdenskrese
žāvēta plūme
žāvēti pākšaugi
žāvēts ķiploks$names$),
    ('mk', $names$spirulina
авокадо
авокадово масло
алги
алое вера
амарето
ананас
апсинт
аронија
артичока
атлантска харинга
атлантски лосос
ашваганда
ајдучка трева
бабиќ
бабура
багет
бакалар
бакла
бамбус
банана
бел шеќер
белка
бело вино
бело сирење
бешамел
бибер
бисквит
блитва
бозел
бок чој
болоњезе сос
боранија
боровница
босилек
брашно
брашно од житарки
бри
бриош
брокула
брусница
буковка
булгур
бујон
ванила
ванилин шеќер
варено јајце
васаби
вафла
вермут
вино
вињак
власец
вода
воден костен
восочна тиква
вранец
врбинка
ги
гликоза
гопа
горгонѕола
гоџи
грав
грашок
гриз
гроздов сок
гроздово масло
грозје
гуарана
деверика
диња
домат
доматен сос
доматно пире
едамер
езерска златница
елда
ементалер
еспаљол
естрагон
жалфија
живина
забатец
зајак
зајакнато вино
згуснато млеко
зелен чај
зелена салата
зелка
зинфандел
изворска вода
каберне совињон
кадраво нане
какао во прав
какаово зрно
какаово масло
калифорниска пастрмка
камамбер
камилица
капелин
капина
каранфилче
кардамон
кари
кафе
кафе арабика
кајсија
квасец
келераба
кефир
кечап
кељ
киви
кикиритка
кикириткино масло
ким
кинеска зелка
кинеска слезовина
киноја
кирш
кисел кромид
кисела зелка
киселец
кисело млеко
киселомлечни производи
козји лук
козјо млеко
кокосов орев
кокосова вода
кокосово млеко
кокошка
колач
компир
компиров скроб
копар
коприва
коренест зеленчук
коријандер
костреш
краба
кромид
крупник
круша
куркума
кускус
лаванда
лаврак
лазањи
лангусти
леб
лебен квасец
леблебија
ленено масло
ленено семе
летен вргањ
лешник
леќа
ликер
лимета
лимон
лимонада
лисичарка
лисичинка
личи
лубеница
лук
лута пиперка
лушпарка
магдонос
малвазија
малина
манго
маракуја
маргарин
маринада
марципан
маскарпоне
маслинка
маслиново масло
масло
масло од памучно семе
масло од репка
маслодајна репка
матеница
матичен млеч
маточина
мача
мајонез
мајоран
мајчина душичка
мед
меден колач
медуника
меласа
меренга
мечкин лук
мешунка
мидија
мирин
мисирка
младо сирење
млеко
млечен производ
млечна маст
млечно чоколадо
модар патлиџан
морач
морков
морска марула
морска риба
морска сол
морска трева
морски волк
морско оревче
моцарела
мошусна тиква
мраз
нане
невен
нилски костреш
нори
обична смрека
обрано млеко
овес
овошје
овчо млеко
огрозд
омлет
орев
оревест плод
ориз
оризово брашно
оризово масло
оцет
павлака
палмино масло
панада
панакота
папуда
пармезан
пашканат
пеканов орев
пекорино
пелинковец
пенливо вино
пенушлика
песто
печурка
пире
пискавица
пита
питомо нане
пишмол
плавец мал
порто
портокал
поточарка
пошип
праз
прашок за печива
проволон
прокељ
путер
путер од кикиритки
пченица
пченка
пченкарен сируп
равиоли
радич
ракчиња
расолница
рен
репа
речни ракови
риба
рибино масло
рикота
римска брокула
розе вино
розова вода
рокфор
ротквичка
рузмарин
рујница
сабјарка
салама
самовилско каранфилче
сардели
сардина
свинска маст
семе
семе од синап
сенф
сечуански бибер
сина пискавица
сино сирење
сипи
сирење
скроб
скуша
слад
сладок компир
сладок корен
сладолед
сланина
слива
смрекинка
смрчка
сода-вода
соино масло
соино млеко
сок од морков
сок од портокал
сок од јаболко
сол
сончоглед
сончогледова семка
сончогледово масло
сос
соја
соја-сос
спанаќ
срнечко месо
срцевитки
суво грозје
сурими
сусам
таан
таро
тартуф
таљатели
текила
темно чоколадо
теснолистен тегавец
тестенина
тесто
тиква
тиквичка
тихоокеанска острига
тихоокеански бакалар
тофу
туна
угор
халапењо
хумус
целеров корен
цимет
цитрус
црвен лосос
црвен пипер
црвена зелка
црвено вино
црвеноперка
цреша
црешов домат
црн летен тартуф
црн чај
црна рибизла
црна труба
чај
чедар
чичок
чија семе
чоколадо
шампањ
шампињон
шардоне
шарлаган
шарун
шафраника
шери
шеќер
шеќерна репка
шеќерна трска
шира
школка
шпагети
шпанска змијавка
ѓумбир
јаболко
јаболков оцет
јаболковина
јагода
јапонско јаболко
јастози
јачмен
јајце
јодирана сол
јудино уво
џимиринки
џин
џиновска тиква$names$),
    ('ms', $names$adas
air
air berkarbonat
air kacang soya
air kelapa
air mawar
air suling
ais
aising fondant
aiskrim
akar manis
akar saderi
alga
anggur
aprikot
articok
asam belanda
asam jawa
asparagus
avokado
aya sirip kuning
ayam
baguette
bakon
barli
bawang
bawang besar
bawang jeruk
bawang merah
bawang perai
bawang putih
bayam jepun
bebola daging
belimbing besi
bepang
beras
beras basmati
beras melur
beras perang
beri biru
beri hitam
betik
bijan
biji bunga matahari
biji koko
biji sawi
biji sesawi
biskut
bok choy
brandi
brie
brokoli
buah
buah kiwi
buah markisa
buah pala
buah pelaga
bumbu
bunga lawang
bunga raya
capelin
cendawan
cendawan butang
cendawan jerami
cendawan telinga kera
cendawan tiram
cengkih
ceri
ceri manis
champagne
cili
cili jalapeño
cili padi
coklat
coklat hitam
coklat putih
cuka
cuka balsamik
daging arnab
daging ayam belanda
daging kambing
daging kuda
daging unggas
dandelion
daun bawang
daun saderi
daun salam
daun serai
doh
emping oat
epal
feta
fromage blanc
gandum
gandum durum
gandum kuda
garam
garam kosher
garam laut
gin
glukosa
goji
guarana
gula
gula melaka
gula perang
gula putih
gula serbuk
gusberi
halba
halia
halibut greenland
hop
hummus
ikan
ikan air tawar
ikan aya
ikan bilis
ikan hering
ikan kembung
ikan sebelah
ikan todak
ikan trout
jagung
jauzah
jintan
jintan manis
jintan putih
jus anggur
kacang buncis
kacang dal
kacang hazel
kacang hijau
kacang kuda
kacang merah
kacang parang
kacang putih
kacang serinding
kacang soya
kacang tanah
kacang tunggak
kailan
kaktus
kaldu
kale
kamaboko
kanji
kanji kentang
kanji ubi
kaskas
katsuobushi
kayu manis
kefir
keju
keju biru
keju cheddar
keju edam
keju emmental
keju gouda
keju kambing
keju munster
keju neufchâtel
keju susu kambing
kek
kekacang
kekapis
kekeras
keladi cina
kelapa
kentang
kentang lecek
kepah
kerakap nil
kerang
kerang-kerangan
kerapu
kesumba
ketam
ketumbar
kicap
kismis
kohlrabi
kombu
kopi
kopi segera
kranberi
krim
krim masam
kubis brussels
kubis bulat
kubis cina
kubis merah
kuinoa
kulit babi
kumkuat
kundur
kuning telur
kunyit
kurma
kuskus
labu
labu besar
labu mentega
lada
lada benggala
lada cayenne
lada sichuan
laici
lasagna
lemak haiwan
lemak mentega
lemonade
lentil
lidah buaya
likuor coklat
limau
limau gedang
limau purut
linguine
linsid
lobak merah
madu
madu ratu lebah
malt
mangga
marjoram
marzipan
matcha
mate
mayonis
mentega
mentega jernihan
mentega kacang
mentega koko
mentega syea
meringue
mi
minyak
minyak argan
minyak avokado
minyak bijan
minyak bijan tulen
minyak biji anggur
minyak biji rami
minyak bunga matahari
minyak ikan
minyak kacang
minyak kacang soya
minyak kelapa
minyak kelapa sawit
minyak rapeseed
minyak sapi
minyak sayur
minyak zaitun
mirin
miso
molases
mozarela
muesli
muscovado
mustard
nachos
nanas
nori
oat
oren
paprika
parmesan
pasli
pasta
penne
pepejal koko
peperoni
pes kacang manis
pesto
pisang
pisang kaki
plum
pollock alaska
produk tenusu
prun kering
pudina
pulut
puri tomato
putih telur
raclette
rai
raspberi
ravioli
rebung buluh
rempah tiga rasa
renet
ricotta
rooibos
roquefort
rosmari
roti
roti pita
rubarb
rumpai laut
sagu
salad
salami
salmon
salmon atlantik
santan
sauerkraut
seitan
sekoi
selasih
semolina
sengkuang cina
serbuk bawang
serbuk kari
serbuk penaik
serbuk roti
siakap eropah
sider
siput
siput sudu
sirap
sirap jagung
smetana
sos
sos béchamel
sos espagnole
sos tomato
sos worcestershire
sotong
sotong katak
soya
spaghetti
speculaas
spelt
strawberi
sukun
sultana
surimi
susu
susu kambing
susu mentega
susu sejat
susu skim
syeri
tahini
taim
taragon
tauge halus
tauhu
tebu
teh
teh hijau
telur
telur dadar
telur rebus
tembikai
tembikai susu
tepung
tepung beras
tepung bijirin
tepung gandum
tepung jagung
terung
timun
tiram
tomato
trufel
turnip
ubi
ubi bit merah
ubi cina
ubi kayu
ubi keledek
ubi kentang
udang harimau
udang karang
udang krai
umbut
vanila
vinaigrette
wafel
wain
wain putih
wasabi
whey
yis
yis roti
zukini$names$),
    ('nb', $names$abbor
abondance
absint
agavesirup
agurk
agurkurt
aioli
alaskasei
albakor
alge
allehånde
amerikahummer
amerikansk sennep
amerikansk tranebær
ananas
ananasjuice
animalsk fett
animalsk løpe
anis
anisolje
ansjos
appelsin
appelsinjuice
appelsinjuice med fruktkjøtt
appelsinjuice uten fruktkjøtt
appelsinskall
aprikos
aprikoskjerner
artisjokk
ashwagandha
asparges
atlantisk laks
aubergine
avokado
avokadoolje
bacon
baguette
bakegjær
bakepulver
balsamico
bambus
bambusskudd
banan
basilikum
basmatiris
belgfrukt
betesukker
bjørnebær
bladbete
blomkål
blåbær
blågrå østerssopp
blåkveite
blåmuggost
blåskjell
bokhvete
bokhvetemel
bomullsfrøolje
boysenbær
brandy
brasme
breiflabb
brekkbønne
brennesler
brie
bringebær
brioche
brokkoli
brune bønner
brunt sukker
brød
brødfrukt
brønnkarse
bukkehornkløver
bukstripet bonitt
bulgur
buljong
buljongpulver av oksebein
bygg
byggflak
bær
béarnaisesaus
cantaloupe
cashewnøtter
champagne
chardonnay
cheddarost
chiafrø
chilipepper
chilisaus
chipotle
chorizo
cinsault
comté
couscous
crêpe
daddel
deig
destillert eddik
destillert vann
dijonsennep
dill
dillfrø
dronninggelé
drue
druekjerneolje
druesaft
druesukker
durumhvete
dypvannsreke
edamerost
eddik
egg
eggehvite
eggeplomme
eggepulver
einerbær
einkorn
ekstra virgin olivenolje
ekte morkler
ekte trøfler
emmentaler
endivie
engelsk sennep
engsyre
eple
eplemost
eplepuré
ert
eskaroll
estragon
europeisk hummer
feit fisk
fennikel
fennikelfrø
fersken
ferskenjuice
ferskost
ferskvannsfisk
ferskvannskreps
feta
fettfattig kakao
fettredusert kakaopulver
fiken
fisk
fiskeolje
fjesinger
fjærkre
fleskesvor
flytende røyk
fløte
fontina
friséesalat
frukt
fruktjuice
frø
fullkornshvetemel
fullkornsrugmel
fullkornsspeltflak
furumatriske
fårekjøtt
gai-lan
galanga
geitemelk
geitost
ghi
gin
gjær
glassnudler
gluten
goudaost
grahamsmel
granateple
granateplekjerner
grapefrukt
grasløk
grenache
gresskar
grå sliresopp
gråsteinbit
grønn chili
grønn oliven
grønn paprika
grønn pepper
grønn te
grønnkål
grønnmynte
grønnsak
grønnsaksjuice
grønnsakskraft
guarana
guava
gul løk
gulfinnetun
gulrot
gult maismel
gurkemeie
hagebønne
hakkede tomater
halloumi
hasselnøtt
hasselnøttpasta
havabbor
havarti
havkaruss
havre
havredrikk
havregryn
havrekli
havremel
havsalat
havsalt
havål
helmelk
helmelkpulver
hestebønne
hestekjøtt
hibiskusblomst
hirse
hjerteskjell
hjortekjøtt
hokkaidogresskar
honning
humboldtblekksprut
humle
hummere
hummus
hvete
hveteflak
hvetegluten
hvetekim
hvetekli
hvetemalt
hvetemaltmel
hvetemel
hvetestivelse
hvit fisk
hvit mais
hvit pepper
hvit saus
hvit sjokolade
hvite bønner
hvitkål
hvitløk
hvitløkspulver
hvitløkspuré
hvitt maismel
hvitting
hvitvin
hvitvinseddik
hyll
hylleblomst
hyllebærjuice
hyse
høns
ingefær
is
isbergsalat
iskrem
jalapeño
jernurt
jodisert salt
jomfru sesamolje
jordbær
jordbærpuré
jordskokk
judasøre
jødekaker
kabaret
kaffe
kaffirlime
kajennepepper
kakao
kakaobønne
kakaomasse
kakaopulver
kakaosmør
kake
kaki
kalkun
kalkunkjøtt
kamaboko
kamille
kamilleblomst
kamskjell
kanel
kanin
kaninkjøtt
kantarell
kapers
kardemomme
karri
karripasta
karrisaus
karse
karve
karveessens
kassiakanel
kastanje
katsuobushi
kefir
ketalaks
ketchup
kikert
kildevann
kirschwasser
kirsebær
kirsebærpuré
kiwi
kjeks
kjempegresskar
kjernemelk
kjøtt
kjøtt av storfe
kjøttkake
kjøttkraft
kjøttsaus
kleberis
klementin
knapptang
knekkebrød
knust tomat
knutekål
kokos
kokosfett
kokosflak
kokosmelk
kokosolje
kokosvann
kokt egg
kolmule
kombu
kongetrøffel
koreansk purre
koriander
korianderblad
korianderfrø
korinter
kornblom
koshersalt
krabber
kremfløte
krokan
krutong
krydder
krydderimix
kryddernellik
kullsyreholdig vann
kulturmelk
kumelk
kumquat
kvarg
kyllingfilet
kyllingkjøtt
kyllinglår
kyllingskinn
kål
kålrot
lake
lakrisrot
lam
lammekjøtt
lardon
lasagne
laurbærblad
lavendel
lavendelblomst
lettmelk
likør
limabønne
lime
limonade
limoncello
linfrø
linfrøolje
linguini
linse
litchi
lodde
lupin
lys sirup
løk
løkpulver
løpe
løpstikke
madeira
mais
maisgryn
maiskorn
maismel
maisolje
maisstivelse
majones
makadamianøtt
makaroni
makrell
makrellfilet
malt
malt bygg
malt ingefær
maltekstrakt
mandarin
mandel
mango
mangopuré
maniok
marengs
margarin
marinade
markjordbær
marsala
marsipan
mascarpone
matcha
mate
matsopp
meieriprodukter
mel
melasse
melis
melk
melkefett
melkepulver
melkesjokolade
melkesjokoladedråper
melon
merian
mikrobiell løpe
mirepoix
mirin
miso
mjødurt
monterey jack
morell
mort
moskusgresskar
most
mozzarella
multe
mungbønne
munster
muskat
muskatblomme
muskatnøtt
musserende vin
mynte
myse
mysepulver
mørk sirup
mørk sjokolade
müsli
nachos
napakål
nektarin
nelliksopp
nilabbor
nori
nougat
nudler
nuoc mam
nype
nøtt
oksefett
okseøyefisk
oliven
olivenolje
olje
omelett
ost
ostekløver
ostepulver
pak choi
palmefett
palmeolje
papaya
paprika
paprikapasta
paranøtter
parmesan
pasjonsfrukt
pasjonsfruktjuice
pasta
pasteurisert skummet melk
pastinakk
peanøtter
peanøttolje
peanøttsmør
pecorino
pekannøtt
penne
pepper
peppermynte
pepperoni
pepperrot
perlebygg
persille
persillerot
pesto
petit pois
pinjekjerne
pinot noir
pistasjnøtter
pistasjnøtter med skall
pita
plomme
pomelo
pomerans
portvin
potet
potetflak
potetmel
potetmos
potetstivelse
provolone
prydbønne
pukkellaks
pulverkaffe
purre
puré
pære
quinoa
rabarbra
raclette
ramsløk
raps
rapsolje
ravioli
reddik
regnbueørret
rein
reker
remulade
revet sitronskall
ricotta
ringblom
ringløs smørsopp
rips
ris
rismel
risnudler
risstivelse
romanesco
romanosalat
rooibos
roquefort
rosenkål
rosenvann
rosin
rosmarin
rosévin
rotfrukt
ruccola
rug
rugflak
rugmel
rybs
rybsolje
ryllik
rårørsukker
rød chilipepper
rød karripasta
rød paprika
rødbete
rødbetsaft
rødkål
rødlaks
rødløk
rødspette
rødvin
røkt paprika
rømme
rørsukker
røye
safrantistel
sago
salami
salater
salfett
salolje
salt
saltlake
salvie
sammalt hvete
sammalt rug
sandreke
sardin
sauemelk
sauemelksost
sauerkraut
saus
sauternes
savoikål
sei
selleri
sellerifrø
sellerirot
semule
semulegryn
semulegryn av durumhvete
sennep
sennepsfrø
sennepsmel
sepiablekkspruter
sesam
sesamfrø
sesamolje
sesamolje av ristede sesamfrø
sheaolje
sheasmør
sherry
sichuanpepper
sideflesk av svin
sider
sikorirot
siktet rugmel
sild
sirup
sitron
sitrongress
sitronjuice
sitronmelisse
sitrusfrukt
sjalottløk
sjampinjong
sjasminris
sjokolade
sjøkreps
skalldyr
skinke
skjeggtorsk
skorpionfisker
skummet melk
skummetmelkepulver
smalkjempe
smetana
smult
smør
smørsopp
snabeluer
snegl
solbær
solsikke
solsikkefrø
solsikkeolje
sommertrøffel
sort gulrot
sort oliven
sort trompetsopp
soya
soyabønne
soyamelk
soyaolje
soyasaus
spagetti
spekulatius
spelt
spinat
spisskummen
spisskummenfrø
spriteddik
squash
steinsopp
sterkvin
stikkelsbær
stillehavstorsk
stillehavsøsters
stivelse
stivelserik rotfrukt
stjerneanis
stjernefrukt
storfekjøtt
stripet havabbor
strøkavring
stubbskjellsopp
sukatsitron
sukker
sukkerbete
sukkerrør
sukkersirup
surdeig
surdeig av hvete
surimi
sursøt saus
svart kardemomme
svart pepper
svart te
svartkummen
svartrot
sverdfisk
svin
svinefett
svinekjøtt
svinelever
sviske
syrnet melkeprodukt
søtet kondensert melk
søtpotet
søtpotetnudler
tagliatelle
tahini
taleggio
tang
tapioka
taro
taskekrabbe
te
tequila
tilsiter
timian
tindved
tofu
tomat
tomatjuice
tomatpuré
tomatsaus
torsk
torskelever
tranebær
trenøtt
tunge
tyttebær
tyttebærsyltetøy
tørket hvitløk
tørr hvitvin
tørrgjær
tørristede pinjekjerner
urt
vaffel
valmuefrø
valnøtt
valnøttkjerner
valnøttolje
vanilje
vaniljestang
vaniljesukker
vanlig nepe
vann
vannfritt melkefett
vannkastanje
vannmelon
vassild
vegetabilsk fett
vegetabilsk olje
vermut
vin
vinaigrette
voksagurk
vårløk
vårsalat
wakame
wasabi
worcestersaus
yoghurt
ørret
østers
øyebønne$names$),
    ('nl', $names$aalbes
aardappel
aardappelpuree
aardappelvlokken
aardappelzetmeel
aardbei
aardbeienpuree
aardbeiensap
aardpeer
aarmunt
abondance aoc
abrikoos
abrikozenpit
abrikozenpuree
absint
acerola-extract
acerolapoeder
adukiboon
agavesap
agavesiroop
aioli
alaskakoolvis
algen
aloe vera
amandel
amandelbloem
amandelschilfers
amarantmeel
amaretto
amerikaanse zeekreeft
ananas
ananassap
ananassiroop
andijvie
anijszaad
ansjovis
appel
appelbes
appelciderazijn
appelmoes
appelsap
arabicakoffie
arganolie
argentijnse heek
artisjok
asafoetida
asperge
aspic
atlantische kabeljauw
atlantische makreel
atlantische zalm
aubergine
augurken
avocado
avocado-olie
azijn
baars
bakkersgist
bakpoeder
balsamico
bamboe
bamboescheuten
banaan
basilicum
basmatirijst
basterdsuiker
beaufort aoc
bechamelsaus
bernagie
bessen
bier
biergist
bieslook
biet
bietensap
bindsla
biologische sesamolie
biscuit
bladgroente
blankvoorn
blauwe wijting
blauwschimmelkaas
bloemkool
boekweit
boekweitmeel
boekweitvlokken
boerenkool
bokvis
bolognesesaus
bonen
bonenkruid
borlottibonen
bosaardbei
bosbes
bot
boter
boterconcentraat
bouillon
boysenbes
braam
brandewijn
brandewijnazijn
brandnetel
brasem
brie
brioches
broccoli
bronwater
brood
broodvrucht
bruin lijnzaad
bruine boleten
bruine rietsuiker
bruine suiker
buffelmelk
bulgur
butternutpompoen
béarnaisesaus
cacao
cacaobonen
cacaoboter
cacaomassa
cacaopoeder
canolaolie
cantaloupemeloen
cantharel
carob
cashewappelen
cashewnoot
cayennepeper
champagne
champignons
chardonnay
cheddarkaas
chia-olie
chiazaad
chilisaus
chinese kool
chipotle
chlorella
chocola
chocoladepoeder
chocostukjes
chorizo
chumzalm
cichorei
cider
ciderazijn
cinsault
citroen
citroengras
citroenmelisse
citroenolie
citroensap
citroenschil
citrusvrucht
clementine
cognac
comté aoc
condiment
conferencepeer
courgette
couscous
cranberry
croûton
crèmesaus
crêpe
dadel
dadel-cherrytomaten
daslook
deeg
diepwatermossel
diepzeeroodbaars
dierlijk stremsel
dierlijk vet
dikmelk
dille
dillezaad
doerian
donkere rum
doodstrompet
dragon
droge witte wijn
druif
druivenmost
druivenpitolie
druivensap
duindoorn
dulse
durumtarwe
durumtarwemeel
echte kamille
edam
edelgist
eekhoorntjesbrood
eend
eendenei
eendenlever
eendenvet
eenkoren
ei
ei-eiwit
eigeel
eigeelpoeder
eipoeder
emmertarwe
erwt
erwtenmeel
erwtenzetmeel
esdoornsiroop
espelettepeper
europese kreeft
europese zeebaars
fenegriek
fenegriekzaad
feta
fijn zout
fleur de sel
foelie
fondant
fontina
forel
framboos
frambozensap
galanga
ganzenlever
garnaal
gecondenseerde gesuikerde melk
gedestilleerd water
gedroogd citroensap
gedroogde appel
gedroogde knoflook
gedroogde kokosnoot
geel maïsmeel
geelgestreepte horsmakreel
geelvintonijn
gehaktbal
gehakte tomaten
geitenkaas
geitenmelk
geitenvlees
gejodeerd zout
gekarameliseerde suiker
gekarameliseerde suikerstroop
gekiemde gerst
geklaarde boter
gekookt ei
gele maïs
gele paprika
gember
gemberpoeder
gemengde specerijen
gemout tarwemeel
gepasteuriseerde halfvolle melk
gepasteuriseerde magere melk
gepasteuriseerde melk en room
gepofte rijst
geraspte emmentaler
gerookt spek
gerookt zout
geroosterde pinda's
gerst
gerstemeel
gerstemout
gerstemoutmeel
gerstemoutstroop
gerstvlokken
gestreepte tonijn
gestreepte zeebaars
gesuikerde gecondenseerde magere melk
gevogeltebouillon
gewone braam
gewone heek
gewone morielje
gewone octopus
gewone zeekat
gezeefde tomaten
gezouten boter
gezuiverd water
ghee
gierst
gin
gist
gistpoeder
glacering
glasmie
gluten
gojibes
gort
goudsbloem
graanvlokken
grana padano
granaatappel
granen
granenmeel
grapefruit
grapefruitsap
grenache noir
gries
griesmeel van harde tarwe
grijze garnalen
groene chilipepers
groene erwt
groene linzen
groene olijven
groene paprika
groene peper
groene thee
groenlandse heilbot
groente
groentebouillon
groentesap
grote mantel
grote zilversmelt
guarana
guava
halfvolle melk
halloumi
ham
harde kaas
haring
havarti
haver
havermeel
havermelk
havermoutvlokken
haverzemelen
hazelnoot
hazelnootpasta
heek
hele eieren
hertenvlees
hibiscusbloem
hokkaido-pompoen
honing
hop
hummus
ijs
ijsbergsla
ijzerhard
jalapeñopepers
jamaicaanse peper
japanse oester
jeneverbes
jeneverbessen
johannesbroodpitmeel
judasoor
kaas
kabeljauw
kailan
kaki
kalfsvlees
kalkoen
kalkoenfilet
kalkoenvlees
kamille
kaneel
kaneelpoeder
kappertjes
karamelsaus
karamelsiroop
kardemom
kardoen
karnemelk
karwij
karwijzaad
kasha
kastanje
katoenzaadolie
katsuobushi
kefir
kerrie
kerriepoeder
kers
kerstomaatjes
kervel
ketchup
keukenzout
khorasantarwe
kikkererwt
kikkererwtenmeel
kip
kipfilet
kippenborst
kippenborstfilet
kippenbouillon
kippeneieren
kippenlever
kippenvel
kippenvet
kippenvlees
kirsch
kiwi
kliswortel
knoflook
knoflookpoeder
knoflookpuree
knolselderij
koemelk
koemelkkaas
koffie
koffiemelk
kokosbloesemsuiker
kokoscrème
kokosmelk
kokosnoot
kokosolie
kokosschilfers
kokosvet
kokoswater
kombu
komijn
komijnzaad
komkommer
konijn
konijnenvlees
koninginnengelei
kool
koolvis
koolzaad
korenbloem
koriander
korianderblad
korianderzaad
koudgeperste zonnebloemolie
krab
krent
kropandijvie
kruiden
kruiden en specerijen
kruidnagel
kruimeldeeg
kruipbraam
kruisbes
krulandijvie
kumquat
kurkuma
kwabaal
kwark
kwartelei
kweepeer
lam
lamsvlees
langkorrelige rijst
langoesten
lasagne
laurierblad
lavas
lavendel
lente-ui
lijnzaad
lijnzaadolie
lijsterbessen
likeur
likeurwijn
limaboon
limoen
limoensap
limonade
linguine
linzen
linzenmeel
lodde
lupine
lychee
maanzaad
maasdammer
macadamianoot
madeira
mager cacaopoeder
mager melkpoeder
magere melk
magere schapenmelk
makreel
makreelfilet
makrutlimoen
malvasia
mandarijn
mandarijnschilletjes
mango
mangopuree
maniok
maraskino
margarine
marinade
marjolein
marsala
marsepein
mascarpone
maté
mayonaise
maïs
maïsgrits
maïskiemolie
maïskorrels
maïsmeel
maïsstroop
maïsvlokken
maïszetmeel
meel
meiraap
melasse
melk
melkchocola
melkpoeder
melkvet
meloen
meringue
microbieel stremsel
mierikswortel
mirabelle
mirepoix
mirin
miso
moerasspirea
morellen
morielje
mossel
mosselen
most
mosterd
mosterd van dijon
mosterdpoeder
mosterdzaad
mousserende wijn
mout
moutazijn
moutmeel
mozzarella
muesli
mungboon
munster
munt
muskaatdruif
muskusachtarm
nacho's
napolitaanse wafel
nectarine
neufchâtel aoc
nigari
nijlbaars
noedels
noga
noordzeekrab
noorse kreeft
noot
nootmuskaat
nori
nougatine
nuoc mam-saus
oester
oesterzwam
okara
olie
olijfolie
olijfolie extra vierge
olijfolie van de eerste persing
olijven
omelet
ongeraffineerd zeezout
ongeraffineerde rietsuiker
ongeraffineerde suiker
oploskoffie
oranjebloesem
oranjebloesemwater
oranjegroene melkzwam
oregano
paardenbloem
paardenvlees
pacifische heek
pacifische kabeljauw
paddenstoel
paksoi
palmharten
palmolie
palmsuiker
palmvet
paneermeel
papaja
paprika
paprikapoeder
paranoot
parboiled rijst
parelgort
parmezaanse kaas
passievrucht
pasta uit durumtarwe
pasta's
pastinaak
patagonische grenadier
pecannoot
pecorino
peer
pekel
penne
peper
peperkoek
pepermunt
pepermuntolie
pepers
pepperoni
perenpuree
perensap
perziken
perzikenpuree
pesto
peterselie
peterseliewortel
petit beurre
peultje
peulvruchten
pietermannen
pijlinktvissen
pijnboompitten
piment
pinda
pindabloem
pindakaas
pindaolie
pinot noir
pistachenoten
pitabroodje
plakrijst
plantaardige margarine
plantaardige olie
plantaardige vetten
platte perzik
pluimvee
poedersuiker
pomelo
pompoen
pompoenpitten
pompoenzaadolie
ponen
port
prei
pronkboon
provençaalse kruiden
provolone
pruim
pruimedant
pure chocola
puree
quinoa
raapolie
rabarber
radijs
ravioli
rawit
red leicester
regenboogforel
reine claude
remouladesaus
reuzel
reuzenpompoen
ricotta
riemwier
rietsuiker
rietsuikermelasse
rijst
rijstazijn
rijstebloem
rijstolie
rijststroop
rijstzemelen
rijstzetmeel
rivierkreeft
robustakoffie
rode biet
rode bonen
rode cargo rijst
rode druif
rode kool
rode linzen
rode paprika
rode peper
rode poon
rode rijst
rode rivierkreeft
rode ui
rode wijn
rode wijnazijn
rode zalm
rogge
roggedesem
roggemeel
roggemout
roggevlokken
roggezemelen
romanesco
rood druivensap
roodlof
rooibos
room
roomijs
roquefort
roséwijn
roze bessen
roze zalm
rozemarijn
rozenbottel
rozenwater
rozijn
rucola
runderbouillon
rundergelatine
runderhamburger
rundvet
rundvlees
saffloer
saffloerolie
sago
salade
salami
salie
sap
sardine
satsuma
saus
saus espagnole
sauternes
savooikool
schaapsvlees
schapenkaas
schapenmelk
schelpdier
schelvis
schol
schorseneren
seitan
selderij
selderijzaad
sesam
sesamolie
sesampasta
sesamzaad
sheaboter
sherry
shiitake
sinaasappel
sinaasappelpulp
sinaasappelsap
sinaasappelschil
sjalot
sla
slagroom
slak
smalle weegbree
smetana
snijbiet
sodawater
soja
sojabloem
sojaboon
sojamelk
sojaolie
sojasaus
spaghetti
specerijen
speculaas
spek
spelt
speltmeel
sperzieboon
spinazie
spirulina
spliterwt
sprot
spruitjes
steenbolk
steenzout
stengelui
steranijs
stervrucht
stobbezwammetje
stokbrood
stremsel
stroop
suiker
suikerbiet
suikerbietsuiker
suikermaïs
suikermeloen
suikerriet
suikerstroop
sultana
sumak
surimi
taart
tagliatelle
tahin
tamarinde
tandbrasem
tapiocameel
tapiocazetmeel
taro
tarwe
tarwegluten
tarwegries
tarwekiem
tarwemeel
tarwemout
tarwevlokken
tarwezemelen
tarwezetmeel
tarwezuurdesem
taugé
tequila
thaise rijst
thee
tijm
tofu
tomaat
tomatenblokjes
tomatenpulp
tomatenpuree
tomatensap
tomatensaus
tong
tonijn
tonijn in olie
tropische beurszwam
truffel
tuinboon
tuinkers
ui
uienpoeder
vanille
vanille-ijs
vanillepoeder
vanillestokje
vanillesuiker
varken
varkensbuik
varkensgelatine
varkenshaas
varkenslever
varkenstong
varkensvet
varkensvlees
veenbessen
veldsla
venkel
venkelzaad
venusschelp
vermout
verse eieren
verse kaas
verse room
vetarme cacao
vijg
vinaigrette
vis
visolie
vissaus
vlees
vlees van gevogelte
vlier
vlierbes
vlierbessap
vlierbloesem
vliersiroop
vol melkpoeder
volkoren gerstemeel
volkoren graan
volkoren griesmeel van harde tarwe
volkoren haver
volkoren havermout
volkoren rijstmeel
volkoren roggemeel
volkoren speltmeel
volkoren tarwevlokken
volkorengerst
volkorenhavermeel
volkorenmeel
volkorenrogge
volkorentarwe
volkorentarwemeel
volle melk
voorgefrituurde uitjes
vossenbes
vruchten
vruchtenpectine
vruchtensap
wafel
wakame
walnoot
walnootolie
waspompoen
water
waterkastanje
waterkers
watermeloen
wei
weidekringzwam
weipoeder
wijde mantel
wijn
wijnazijn
wijting
wilde rijst
williamsperen
wit maïsmeel
witlof
witpootgarnaal
witte bonen
witte chocolade
witte druif
witte kool
witte maïs
witte peper
witte rijst
witte suiker
witte tonijn
witte truffel
witte vis
witte wijn
witte wijnazijn
worcestersaus
wortel
wortelgewas
wortelsap
yoghurt
zaad
zachte witte kaas
zalm
zalmolie
zeebrasems
zeeduivel
zeekarper
zeekatten
zeekreeften
zeepaling
zeesla
zeewier
zeewolf
zeezout
zetmeel
zilvervliesrijst
zoet weipoeder
zoete aardappel
zoete kers
zoete wei
zoethout
zoetwatervis
zoetzure saus
zomertruffel
zonnebloem
zonnebloemolie
zonnebloempitten
zout
zoutwatervis
zuid-afrikaanse heek
zuivel
zure room
zure sinaasappel
zuring
zuurdesem
zuurkool
zwaardvis
zwart wortelsap
zwarte bes
zwarte bonen
zwarte kardemom
zwarte komijn
zwarte olijven
zwarte peper
zwarte thee
zwarte truffel
zwarte wortel
zwartoogbonen
zwoerd$names$),
    ('pl', $names$abondance
absynt
acerola
acerola w proszku
agrest
aioli
algi morskie dulse
aloes zwyczajny
amaretto
ananas
anyż
arbuz
argentyna wielka
aronia
asafetyda
awokado
babka
babka lancetowata
bagietka
bakłażan
banan
batat
bazylia
bera boska
beszamel
beza
bezwodny tłuszcz mleczny
biała czekolada
biała rzodkiew
białe szparagi
białe wino
białe winogrona
białka jaj
biały cukier
biały ocet balsamiczny
bita śmietana
boczek
boczniak ostrygowaty
bonito
bonkreta williamsa
bops
borowik szlachetny
borówka
borówka brusznica
boysenberry
boćwina
brandy
brie
brioche
brokuł
brukselka
brzoskwinia
brązowy cukier
brązowy cukier trzcinowy
bulion drobiowy
bulion warzywny
bulion wołowy
burak
burak cukrowy
burak czerwony
bułka tarta
bób
błękitek
camembert
całe jajo
cebula
cebula w proszku
cebulka zielona
chaber bławatek
chardonnay
cheddar
chleb
chlorella
chmiel
chorizo
chrzan japoński
chrzan pospolity
chude mleko w proszku
ciasto
ciecierzyca
ciemny rum
cinsault
cukier
cukier buraczany
cukier gronowy
cukier karmelizowany
cukier kokosowy
cukier nierafinowany
cukier palmowy
cukier puder
cukier trzcinowy
cukier trzcinowy nierafinowany
cukier waniliowy
cukinia
curry
cydr
cykoria
cykoria sałatowa
cynamon
cynamon cejloński
cynamon chiński
cytrusy
cytryna
czarna herbata
czarna marchew
czarna porzeczka
czarne oliwki
czarniak
czarnuszka
czarny bez
czarny kardamon
czarny pieprz
czarny ryż
czekolada
czekolada mleczna
czereśnia
czereśnie
czerwona cebula
czerwona kapusta
czerwona papryka chili
czerwona pasta curry
czerwona porzeczka
czerwone winogrona
czosnek
czosnek dęty
czosnek niedźwiedzi
czosnek sproszkowany
cząber
daktyle
dorsz
dorsz atlantycki
dorsz pacyficzny
drożdże
drożdże nieaktywne
drożdże odżywcze
drożdże piekarskie
drożdże w proszku
drób
dynia
dynia olbrzymia
dynia piżmowa
dynia woskowa
edam
ementaler
endywia
endywia kędzierzawa
endywia szerokolistna
estragon
fasola adzuki
fasola biała
fasola czarna
fasola czerwona
fasola półksiężycowata
fasola wielokwiatowa
fasola zwykła
fasola złota
fasolka szparagowa zielona
fenkuł włoski
fermentowany czerwony ryż
figa
filet z kurczaka
filet z makreli
filet z mintaja
filet z piersi kurczaka
flądra
fontina
frikeh
galangal
gałka muszkatołowa
ghi
gin
glony
gluten
gluten pszenny
gofr
goji
golec zwyczajny
gorbusza
gorgonzola
gorzka czekolada
gouda
goździki
granat
grejpfrut
grenache
groch zwyczajny
groch łuskany
gromadnik
groszek zielony
gruszka
gruszka konferencja
gryka
grys kukurydziany
grzanka
grzyby jadalne
grzyby nameko
guarana
gujawa
gładzica
halibut czarny
halloumi
harissa
havarti
herbata
herbatnik
homar amerykański
homar europejski
homary
homarzec
hummus
imbir
indyk
jabłko
jagnię
jagnięcina
jaja gotowane
jaja w proszku
jaja z chowu ściółkowego
jaja świeże
jajko kurze
jajo
jarmuż
jałowiec
jeżyna
jeżyna krzewiasta
jogurt
jogurt grecki
jogurt w proszku
jęczmień
jęczmień kiełkowany
jęczmień z pełnego przemiału
kaczka
kajmak
kakao
kakao w proszku
kaki
kalafior
kantalupa
kapary
kapusta
kapusta biała
kapusta kwaszona
kapusta pekińska
kapusta włoska
karambola
karczoch
kard
kardamon
karkówka
karmelizowany syrop cukrowy
karob
kartamus
kassawa
kasza bulgur
kasza gryczana
kasza jęczmienna
kasza perłowa
kasza z pszenicy durum
kasztan wodny
kasztany
kawa
kawa arabska
kawa kongijska
kawa rozpuszczalna
kawałki czekolady
kałamarnica humboldta
kałamarnice
keczup
kefir
keta
ketmia szczawiowa
kielec
kiełki fasoli mung
kiełki pszenicy
kirsch
kiwi
klops
kmin rzymski
kminek
kokos
kolendra
kolokazja jadalna
kombu
komosa ryżowa
komosa ryżowa biała
komosa ryżowa czarna
konger
konina
koper
korniszon
korzeń cykorii
korzeń pietruszki
korzeń selera
kozie mleko
kozieradka
kozieradka błękitna
kraby
krewetka
krewetka białonoga
krewetka północna
krewetka tygrysia
krojane pomidory
krokant
krowie mleko
krwawnik pospolity
królik
kukurydza
kukurydza słodka
kumkwat
kurczak
kurek czerwony
kurki
kurkuma
kuskus
kwaśna śmietana
kwiat muszkatołowy
labraks
langusta
lasagne
laski wanilii
lawenda
lejkowiec dęty
lemoniada
len
leszcz
liczi
likier
limonka
limonka kaffir
linguine
liofilizowane jabłka
liście kolendry
liść laurowy
lody
lubczyk
lukrecja
lód
maasdam
madera
majeranek
majonez
mak
makaron
makaron jajeczny
makaron ryżowy
makrela
makrela atlantycka
malina
malina moroszka
mandarynka
mandarynka satsuma
mango
marakuja
maraskino
marc
marcepan
marchew
margaryna
margaryna roślinna
marsala
marynata
masa cukrowa
mascarpone
masło
masło kakaowe
masło klarowane
masło shea
masło z orzeszków ziemnych
matcha
małmazja
maślak ziarnisty
maślak zwyczajny
maślanka
melasa
melasa trzcinowa
melisa
melon
melon galia
miazga kakaowa
mielony imbir
mieszanka przypraw
mieszanka warzyw
migdały
migdały w płatkach
migdały łuskane
mintaj
mirin
miruna
miso
miód
miąższ pomarańczy
mięso
mięso cielęce
mięso drobiowe
mięso indyka
mięso wieprzowe
mięso wieprzowe z łopatki
mięso wołowe
mięso z jelenia
mięso z kaczki
mięso z kurczaka
mięta
mięta pieprzowa
mięta zielona
miętus pospolity
mleczaj czerwieniejący
mleczaj rydz
mleczko pszczele
mleko
mleko kokosowe
mleko owcze
mleko owsiane
mleko pełne
mleko półtłuste
mleko sojowe
mleko w proszku
mleko zagęszczone słodzone
monterey jack
morela
morszczuk argentyński
morszczuk chilijski
morszczuk głębokowodny
morszczuk oregoński
morszczuk przylądkowy
morszczuk zwyczajny
morszczyn
moszcz
moszcz winogronowy
mozzarella
munster
muscovado
musli
musztarda
musztarda dijon
mączka chleba świętojańskiego
mąka
mąka arachidowa
mąka grochowa
mąka gryczana
mąka jęczmienna
mąka jęczmienna pełnoziarnista
mąka kokosowa
mąka kukurydziana
mąka lniana
mąka migdałowa
mąka orkiszowa
mąka owsiana
mąka owsiana pełnoziarnista
mąka pełnoziarnista
mąka pełnoziarnista z pszenicy orkisz
mąka pszenna
mąka pszenna pełnoziarnista
mąka ryżowa
mąka sojowa
mąka słodowa pszenna
mąka tapiokowa
mąka z amarantusa
mąka z ciecierzycy
mąka z gorczycy
mąka z komosy ryżowej
mąka z manioku
mąka z pszenicy durum
mąka zbożowa
mąka ze słodu jęczmiennego
mąka ziemniaczana
mąka żytnia
mąka żytnia pełnoziarnista
mątwa zwyczajna
mątwy
nachos
nagietek lekarski
naleśnik
nasiona chia
nasiona dyni
nasiona kminku
nasiona kminu rzymskiego
nasiona kozieradki
nasiona maku
nasiona selera
nasiona sezamu
nasiona słonecznika
nasiono
nektarynka
nerka
neufchâtel
nigari
niskotłuszczowe kakao w proszku
nori
nudle
nugat
ocet
ocet balsamiczny
ocet cydrowy
ocet destylowany
ocet jabłkowy
ocet ryżowy
ocet spirytusowy
ocet słodowy
ocet winny
ocet winny biały
ocet winny czerwony
ocet z cydru jabłkowego
odtłuszczone kakao
odtłuszczone mleko
ogórecznik lekarski
ogórek
okara
okoń europejski
okoń nilowy
olej arachidowy
olej arganowy
olej kokosowy
olej kukurydziany
olej lniany
olej oliwkowy
olej palmowy
olej roślinny
olej roślinny rzepakowy
olej ryżowy
olej sezamowy
olej shea
olej sojowy
olej słonecznikowy
olej słonecznikowy tłoczony na zimno
olej z awokado
olej z krokosza barwierskiego
olej z nasion bawełny
olej z orzecha włoskiego
olej z pestek dyni
olej z pestek winogron
olej z pierwszego tłoczenia z sezamu
oleje
olejek anyżowy
olejek cytrynowy
olejek z mięty pieprzowej
oliwa z oliwek extra virgin
oliwa z oliwek z pierwszego tłoczenia
oliwki
omlet
omułek jadalny
omułek śródziemnomorski
oregano
orkisz
orzech
orzech włoski
orzechy brazylijskie
orzechy laskowe
orzechy makadamia
orzechy nerkowca
orzechy pistacjowe
orzeszki
orzeszki pekan
orzeszki piniowe
oset
otręby owsiane
otręby pszenne
otręby żytnie
owoc
owoc czarnego bzu
owoc jałowca
owoc kolendry
owoce jagodowe
owoce jarzębiny
owoce morza
owoce nerkowca
owoce suszone
ośmiornica zwyczajna
pak choi
papaja
papryczka bird’s eye
papryczki jalapeño
papryka
papryka chili
papryka chipotle
papryka czerwona
papryka słodka
papryka w proszku
papryka wiśniowa
parmezan
passata
pasta curry
pasta sezamowa
pasta z anchois
pasta z migdałów
pasta z orzechów arachidowych
pasta z orzechów laskowych
pasternak
pecorino
pektyna owocowa
penne
pepperoni
pesto
pełne mleko w proszku
pełnoziarnista mąka z pszenicy durum
pełnoziarnisty owies
pieczarki
pieprz
pieprz biały
pieprz cayenne
pieprz cytrynowy
pieprz z espelette
pieprznik jadalny
pieprzyca siewna
piernik
pierś indyka
pierś z kurczaka
pietruszka
pigwa
pinot noir
pita
piwo
plamiak
pochrzyn chiński
pochwiak wielkopochwowy
podpuszczka
podpuszczka mikrobiologiczna
podpuszczka zwierzęca
pokrzywa
polewa
polewa czekoladowa
polędwiczka
pomarańcza
pomarańcza gorzka
pomelo
pomidor
pomidor koktajlowy
pomidory truskawkowe
pomidory w kostkach
por
porto
poziomka
primitivo
proso
proszek do pieczenia
przecier gruszkowy
przecier jabłkowy
przecier pomidorowy
przecier truskawkowy
przecier z czosnku
przecier z mango
przecier z wiśni
przegrzebek zwyczajny
przetwory mleczne
przyprawa
pstrąg
pstrąg tęczowy
pszenica
pszenica płaskurka
pszenica samopsza
pszenica twarda
pszenica z pełnego przemiału
pulpa pomidorowa
puree z moreli
purée
purée ziemniaczane
pęd bambusa
płatki gryczane
płatki jęczmienne
płatki kukurydziane
płatki owsiane
płatki owsiane z pełnego przemiału
płatki pszenne
płatki ryżowe
płatki zbożowe
płatki ziemniaczane
płatki żytnie
płoć
płynne żółtko jaja
rabarbar
rak
rak luizjański
ravioli
red leicester
remulada
renkloda ulena
ricotta
rodzynki
rodzynki sułtańskie
rokietta siewna
rokitnik zwyczajny
rooibos
roquefort
rosół z kurczaka
rozmaryn
rośliny strączkowe
rukiew wodna
rumian rzymski
rumianek
rumianek pospolity
ryba
ryba morska
ryba słodkowodna
ryby białe
ryż
ryż basmati
ryż biały
ryż brązowy
ryż czerwony
ryż dziki
ryż długoziarnisty
ryż kleisty
ryż preparowany termicznie
ryż włoski
rzepa biała
rzepak
rzodkiew
sago
salami
sardela europejska
sardynka europejska
sałata
sałata lodowa
sałata rzymska
schab wieprzowy
seitan
seler zwyczajny
semolina
ser
ser kozi
ser krowi
ser pleśniowy niebieski
ser raclette
ser szopski
ser twardy
ser tylżycki
ser z mleka owczego
serca wołowe
serca z kurcząt
serce palmy
sercówka pospolita
serek wiejski
serwatka
serwatka w proszku
sezam
sherry
shiitake
siemię lniane
siemię lniane brązowe
siemię lniane złote
skalnik prążkowany
skrobia
skrobia grochowa
skrobia kukurydziana
skrobia pszenna
skrobia ryżowa
skrobia ziemniaczana
skwarki
skóra z kurczaka
skórka cytryny
skórka mandarynki
skórka pomarańczowa
smalec
smardz
smardz jadalny
soczewica
soczewica czerwona
soczewica zielona
soja
soja warzywna
sok
sok aloesowy
sok ananasowy
sok cytrynowy
sok grejpfrutowy
sok gruszkowy
sok jabłkowy
sok limonkowy
sok malinowy
sok marchwiowy
sok owocowy
sok pomarańczowy
sok pomarańczowy z miąższem
sok pomidorowy
sok truskawkowy
sok warzywny
sok wiśniowy
sok z aceroli
sok z agawy
sok z buraka
sok z czarnego bzu
sok z czarnej marchwi
sok z czerwonych winogron
sok z winogron
sola zwyczajna
solanka
sorgo
sos
sos bearneński
sos boloński
sos chili
sos hiszpański
sos karmelowy
sos pomidorowy
sos rybny
sos sojowy
sos słodko-kwaśny
sos worcestershire
sos śmietanowy
spaghetti
speculaas
spirulina
sumak
surimi
surowe ciasto
suszony czosnek
syrop
syrop ananasowy
syrop cukrowy
syrop jęczmienny
syrop karmelowy
syrop klonowy
syrop kukurydziany
syrop ryżowy
syrop z agawy
syrop z czarnego bzu
szalotka
szampan
szałwia
szczaw zwyczajny
szczypior
szparag
szpinak warzywny
szprot
szynka
sól
sól himalajska
sól jodowana
sól kamienna
sól morska
sól morska jodowana
słodka serwatka
słodka serwatka w proszku
słonecznik
słonecznik bulwiasty
słód
słód jęczmienny
słód pszenny
słód żytni
tagliatelle
tahini
tamari
tamarynd
tapioka
tequila
tofu
tran
trawa cytrynowa
trufla
trufla biała
trufla czarnozarodnikowa
trufla letnia
truskawka
trybula
trzcina cukrowa
tuńczyk
tuńczyk albakora
tuńczyk żółtopłetwy
twardzioszek przydrożny
twarożek
twaróg
tymianek
tłuszcz gęsi
tłuszcz kokosowy
tłuszcz mleczny
tłuszcz palmowy
tłuszcz roślinny
tłuszcz słonecznikowy
tłuszcz wieprzowy
tłuszcz wołowy
tłuszcz z kurczaka
tłuszcz zwierzęcy
ulwa sałatowa
uszak bzowy
wakame
wanilia
wanilia w proszku
warzywo
warzywo korzeniowe
warzywo liściaste
werbena
wermut
wieprzowina
winegret
wino
wino czerwone
wino musujące
wino różowe
wino wzmacniane
winogrono
witania ospała
witlinek
wiórki kokosowe
wiązówka błotna
wiśnia
woda
woda destylowana
woda filtrowana
woda gazowana
woda kokosowa
woda różana
woda z kwiatów pomarańczy
woda źródlana
wodorosty
wołowina
wspięga wężowata
wywar
wywar mięsny
wątroba kaczki
wątroba wieprzowa
wątroba wołowa
wątroba z kurczaka
wężymord czarny korzeń
włoszczyzna
włócznik
yerba mate
zakwas chlebowy
zakwas pszenny
zakwas żytni
zboża
zboża pełnoziarniste
ziarna kukurydzy
ziarno gorczycy
ziarno kakaowca
ziele angielskie
zielona herbata
zielona papryka
zielona papryka chili
zielone oliwki
zielone szparagi
zielony pieprz
ziemniak
zioła i przyprawy
zioła prowansalskie
zioło
zsiadłe mleko
zębacz pasiasty
łopian
łosoś
łosoś szlachetny
łubin
łuskwiak zmienny
śledź
śledź atlantycki
ślimak
śliwa mirabelka
śliwka
śliwki suszone
śmietana
śmietanka
śmietanka kokosowa
świeża śmietana
żabnica
żelatyna wieprzowa
żelatyna wołowa
żurawina
żurawina wielkoowocowa
żyto
żółta kukurydza
żółta papryka
żółtko jaja
żółtko jaja w proszku$names$),
    ('pt', $names$abacate
abacate hass
absinto
abóbora
abóbora-d'água
abóbora-gigante
acelga
agrião
agrião-mouro
aioli
aipo
alcachofra
alcaparras
alcaravia
alcaçuz
alecrim
alface
alface americana
alface romana
alface-do-mar
alfarroba
alga
alho
alho em pó
alho-dos-ursos
alho-porro
almôndega
amaretto
ameixa
ameixa seca
amendoim
amendoim com casca
amendoim sem casca
amendoim torrado
amendoim torrado com mel
amendoim torrado moído
amido
amido de arroz
amido de batata
amido de ervilha
amido de milho
amido de trigo
amora
amora-silvestre
amêijoa
amêndoa
amêndoa amarga
amêndoa com pele
amêndoa doce
amêndoa em pó
amêndoa inteira
amêndoa laminada
amêndoa sem pele
amêndoa torrada
ananás
anis-estrelado
arandos
arenque
arenque-do-atlântico
arroz
arroz basmati
arroz branco
arroz carnaroli
arroz de sushi
arroz fermentado vermelho
arroz glutinoso
arroz integral
arroz para risoto
arroz parboilizado
arroz selvagem
arroz tufado
arroz vermelho
aspic
assafétida
atum
atum albacora
atum em óleo
ave de capoeira
aveia
avelã
avelã inteira
azeda
azeite
azeite de oliva virgem
azeite extra virgem
azeitona verde
azeitonas
azeitonas pretas
açúcar
açúcar branco
açúcar caramelizado
açúcar cândi
açúcar de baunilha
açúcar de beterraba
açúcar de cana
açúcar de cana invertido
açúcar de cana não refinado
açúcar de coco
açúcar de uva
açúcar em pó
açúcar granulado
açúcar líquido
açúcar mascavado
açúcar mascavo
açúcar não refinado
babosa
bacalhau
bacalhau-do-atlântico
bacalhau-do-pacífico
bagaceira
bagas
bagas de zimbro
baguete
bambu
banana
banha
batata
batata-doce
baunilha
baunilha em pó
bebida de aveia
beringela
beterraba
beterraba vermelha
beterraba-sacarina
biscoitos
biscoitos de manteiga
boga
bolo
bonito
borragem
boysenberry
brie
brioche
brócolos
bulgur
cacau
cacau em pó
cacau magro
cacau magro em pó
café
café arábica
café robusta
café solúvel
café torrado
café torrado moído
caju
caldo
caldo de carne
camarão
camarão-de-patas-brancas
camarão-tigre-gigante
camomila
camomila-romana
camomila-vulgar
cana-de-açúcar
canela
canela em pó
canela-do-ceilão
canónigos
caracol
carambola
caramelo aromático
caranguejo
caranguejola
cardamomo
cardo
caril
caril em pó
carne
carne bovina
carne de bovino
carne de cabra
carne de cordeiro
carne de frango
carne de peru
carne de suíno
carne de vaca alimentada com capim
carne de veado
carne equina
casca de laranja
casca de limão
casca de tangerina
castanha-do-brasil
castanhas
castanhas de caju
cavala
cebola
cebola em conserva
cebola em pó
cebola vermelha
cebolas pré-fritas
cebolinha
cebolinho
cenoura
cenoura negra
centeio
cepe
cereais
cerefólio
cereja
cevada
cevada germinada
cevada integral
cevada perolizada
cevadinha
chalota
champanhe
chardonnay
cheddar
chicharro
chicória
chicória frisada
chicória solúvel
chili
chimarrão
chipotle
chlorella
choco
chocolate
chocolate amargo
chocolate branco
chocolate de cobertura
chocolate de leite
chocolate em pó
chouriço
chucrute
chá
chá preto
chá preto descafeinado
chá verde
chá verde descafeinado
chícharo
cinsault
cinórrodo
clara do ovo
coalho
coalho animal
coalho de ovelha
coalho microbiano
coco ralado
cocos
coelho
coentro
cogumelo
cogumelo juba de leão
cogumelos-de-paris
colby
colza
combava
cominho
condimento
conhaque
cordeiro
couve
couve-da-china
couve-de-bruxelas
couve-flor
couve-lombarda
couve-roxa
cravo-da-índia
creme azedo
creme de arroz
creme de cacau
creme de castanha
creme de coco
crepe
croûton
cunquate
curgete
cuscuz
cártamo
cássia-chinesa
cítricos
cúrcuma
damasco
dente-de-leão
dióspiro
durião
edam
eglefino
einkorn
emmental
endro
endívia
entremeada de suíno
erva-cidreira
erva-príncipe
ervas de provença
ervas e especiarias
ervilha
escamudo
escorcioneira
espadarte
espadilha
espaguete
espargo
espargos brancos
espargos verdes
espelta
espinafres
estragão
faneca
farelo de arroz
farelo de aveia
farelo de trigo
farinha
farinha de amendoim
farinha de amêndoa
farinha de arroz
farinha de aveia
farinha de aveia integral
farinha de centeio
farinha de cereais
farinha de cevada
farinha de espelta
farinha de malte
farinha de malte de trigo
farinha de milho
farinha de semente de alfarroba
farinha de soja
farinha de tapioca
farinha de trigo
farinha de trigo integral
farinha de trigo mourisco
farinha integral de centeio
farinha integral de espelta
farro
fava
fava tonka
feijão
feijão de lima
feijão manteiga
feijão preto
feijão-azuqui
feijão-da-espanha
feijão-frade
feijão-verde
feijões vermelhos
feno-grego
fermento em pó
flocos de arroz
flocos de aveia
flocos de aveia integral
flocos de centeio
flocos de cereais
flocos de milho
flocos de trigo
flocos de trigo integral
flocos integrais de centeio
flor de laranjeira
flor de sal
fondant
framboesas
freekeh
fruta
fruta-pão
frutas vermelhas
fumaça líquida
funcho
galangal
galinha
garapau
garoupa
gelado
gelado de baunilha
gelado de chocolate
gelatina de porco
gelatina kosher
geleia de maçã
geleia real
gelo
gema de ovo
gemas de ovo em pó
gengibre
gengibre em pó
ghi
gim
ginjas
girassol
glúten
glúten de trigo
goiaba
goji
gordura animal
gordura butírica
gordura de coco
gordura de palma
gordura de pato
gordura de porco
gordura do leite
gordura vegetal
grenache
groselha
groselha negra
grão de cacau
grão de milho
grão de soja
grão-de-bico
grãos de milho
guaraná
gérmen de trigo
halloumi
hortelã-comum
hortelã-pimenta
hortelã-verde
húmus
iogurte
kamaboko
kasha
katsuobushi
kefir
ketchup
kirsch
kiwi
kombu
lacticínios
lagosta
lagostim
lagostim vermelho da luisiana
laranja
laranja-azeda
lasanha
lavagante
lavanda
legume
leite
leite de búfala
leite de cabra
leite de coco
leite de ovelha
leite de soja
leite de vaca
leite desnatado
leite e natas pasteurizados
leite em pó
leite evaporado
leite fermentado
leite integral
leite integral em pó
leite magro condensado açucarado
leite magro em pó
leite meio gordo
leite meio gordo em pó
leite pasteurizado desnatado
leitelho
lentilha
lentilhas pardina
lentilhas secas
lentilhas verdes
levedura
levedura de cerveja
levedura em pó
levedura nutricional
levedura para panificação
levístico
licor
lima
limonada
limoncello
limão
linguado
linguine
linguiça de alho
linhaça
linho
litchi
lombo
louro
lula
língua de porco
língua de vaca
lúcia-lima
lúpulo
maasdam
macadâmia
macis
maionese
malte
malte de caramelo
malte de cevada
malte de milho
malte de trigo
malvasia
mamão
mandarina
mandioca
manga
manjericão
manjerona
manteiga
manteiga clarificada
manteiga com sal
manteiga de amendoim
manteiga de amendoim crocante
manteiga de cacau
manteiga fresca
manteiga sem sal
maracujá
marasquino
margarina
margarina vegetal
marinada
marisco
marmelos
marzipã
mascarpone
massa
massa alimentícia
massa de alho
massa de biscoito
massa de pimentão
massa feita de farinha de trigo
massa fresca
massa lêveda
massa quebrada
matcha
maçã
maçãs desidratadas
mel
melancia
melaço
melaço de cana
melão
melão-cantalupo
menta
merluza-do-alasca
mexilhão
mexilhão azul
mikan
milefólio
milhete
milho
milho amarelo
milho branco
milho doce
miolo de noz
mirepoix
mirin
mirtilo
missô
molho
molho agridoce
molho béarnaise
molho béchamel
molho de caramelo
molho de soja
molho de tomate
molho espanhol
molho inglês
molho picante
molho à bolonhesa
morango
morangos silvestres
mortadela
mostarda
mostarda dijon
mosto
moyashi
mozzarella
muesli
munster
murici
nabo
nachos
nata
nectarina
nigari
nori
nougat
noz
noz de cola
noz-moscada
nozes
nozes pécan
omelete
orégãos
ostra
ostra-do-pacífico
ovo
ovo cozido
ovo em pó
ovo inteiro
ovo líquido
ovos frescos
ovos inteiros frescos
pak-choi
palmito
papoila
paprica
pardelha-dos-alpes
parmesão
passa de uva
pasta de amendoim
pasta de amêndoa
pasta de avelã
pasta de cacau
pastinaca
pato
pecorino
peito de frango
peito de peru
peixe
peixe branco
peixe de água doce
peixe de água salgada
peixe-pescador
penne
pepino
pepperoni
perca do nilo
perna de suíno
peru
pescada
pescada-do-atlântico
pesto
pimenta
pimenta da jamaica
pimenta e limão
pimenta olho-de-pássaro
pimenta preta
pimenta rosa
pimenta verde
pimenta-branca
pimenta-caiena
pimenta-de-sichuan
pimenta-jalapenho
pimento do piquillo
pimento vermelho
pimentos amarelos
pimentos verdes
pimentão
pinhão
pinot noir
pistácios
pistácios torrados
pita
plantas aromáticas
polpa de amêndoa
polpa de laranja
polpa de limão
polpa de pêssego
polpa de soja
polpa de tomate
polvo
pomelo
porco
pota gigante
presunto
provolone
psílio
puré
puré de damasco
puré de limão
puré de manga
puré de maçã
puré de morango
puré de pêra
puré de pêssego
puré de tomate
purê de batata
pão
pão de mel
pão especial
pão ralado
pão ralado integral
pé de moleque
pêra
pêra conferência
pêssego seco
pêssegos
quark
queijo
queijo azul
queijo branco
queijo de cabra
queijo de ovelha
queijo de pasta dura
queijo grana padano dop
quiabo
quinoa
quinoa branca
quinoa preta
rabanete
radicchio
raiz de maca preta
raiz-forte
raspas de chocolate
ravioli
rebento de bambu
remoulade
repolho
requeijão
robalo
robalo riscado
romanesco
romã
rooibos
roquefort
ruibarbo
rum branco
rum escuro
rúcula
sabugueiro
safio
sagu
sal
sal fino
sal grosso
sal iodado
sal marinho
salame
salmoura
salmão
salmão atlântico
salmão atlântico defumado
salsa
salva
sangue
sardinha
sauternes
seitan
semente
semente de coentro
semente de cominho
semente de cominhos
semente de girassol
semente de mostarda
sementes de abóbora
sementes de chia
sementes de linho amarelo
sementes de papoila
sementes de sésamo
shiitake
shimeji-preto
sidra
sirene
soja
soro de leite
soro de leite em pó
sorvas
spekulaas
spirulina
suco
suco de agave
suco de ananás
suco de cenoura
suco de damasco
suco de fruta
suco de kumquat
suco de laranja
suco de lima
suco de limão
suco de limão desidratado
suco de manga
suco de maracujá
suco de maçã
suco de morango
suco de sabugueiro
suco de tomate
suco de toranja
suco de uva tinta
suco de vegetais
suco e polpa de pera
sultanina
sumo de uva
surimi
suspiro
sésamo
sêmea de centeio
sêmola
sêmola de arroz
sêmola de trigo
sêmola de trigo duro
sêmola integral de trigo duro
tagliatelle
tahine
talharim
tamarindo
tapioca
taro
tempero
tequila
tilsit
tofu
tomate
tomate cherry pêra
tomate em cubos
tomate pelado
tomates cortados
tomates passados
tomates-cereja
tomilho
toranja
torresmo
toucinho
toucinho fumado
tremoço
trigo
trigo integral
trigo mourisco
trigo-duro
trombeta-dos-mortos
trufa
truta
truta-arco-íris
tubérculos
tâmara
tâmaras deglet nour
tâmaras medjool
uva
uva vermelha
vagem de baunilha
vegetal
vegetal folhoso
vermute
vieira
vinagre
vinagre balsâmico
vinagre de malte
vinagre de sidra
vinagre de vinho
vinagre de vinho branco
vinagreira
vinagrete
vinho
vinho branco
vinho da madeira
vinho do porto
vinho espumante
vinho fortificado
vinho marsala
vinho rosé
vinho tinto
västerbottensost
waffle
wakame
wasabi
xarope
xarope de abacaxi
xarope de agave
xarope de arroz caramelizado
xarope de açúcar
xarope de açúcar caramelizado
xarope de caramelo
xarope de malte
xarope de maltose
xarope de milho
xerez
zimbro
zinfandel
água
água de coco
água de nascente
água de nascente gaseificada
água de rosas
água destilada
água filtrada
água gaseificada
água-de-flor-de-laranjeira
óleo
óleo de abacate
óleo de algodão
óleo de amendoim
óleo de argão
óleo de coco
óleo de colza
óleo de cártamo
óleo de farelo de arroz
óleo de girassol
óleo de girassol prensado a frio
óleo de hortelã-pimenta
óleo de limão
óleo de linhaça
óleo de milho
óleo de noz
óleo de palma
óleo de peixe
óleo de salmão
óleo de semente de abóbora
óleo de sementes de uva
óleo de soja
óleo de sésamo
óleo de sésamo virgem
óleo vegetal$names$),
    ('ro', $names$abondance
absint
afine
agrișe
alac
albuș de ou
albăstrea
alge
allioli
alune
alune de caju
alune de pădure
amestec de condimente
amidon
amidon de orez
amidon de porumb
amidon de tapioca
amidon din cartofi
amidon din grâu
ananas
andivă
anghilă de mare
anghinare
apă
apă de izvor
apă de trandafiri
apă distilată
apă purificată
arahide coapte
ardei gras
ardei gras roșu
ardei iute thailandez
arpacș de orz
arpagic
asmățui
avocado
babușcă
bacon
bambus
banane
batat
beaufort
bere
bezea
beșamel
biban de mare european
biban european
biscuiți
blat
boabe de cacao
boabe de muștar
boabe de soia
boabă de ienupăr
bob
boia
boia de ardei
boia de ardei iute
broccoli
brânză
brânză brie
brânză cu mucegai
brânză de capră
brânză de vaci
brânză din lapte de oaie
brânză gorgonzola
brânză proaspătă de vacă
brânză västerbotten
bulgur
burete de rouă
busuioc
cacao
cacao cu conținut redus de grăsime
cacao pudră degresată
cafea
cafea arabica
cafea măcinată
cafea robusta
cafea solubilă
caisă
calmar
cantalup
capere
carambola
cardamom
cardon
carne
carne de curcan
carne de oaie
carne de pasăre
carne de porc
carne de pui
carne de vită
cartof
cartofi preprăjiți
castană
castravete
castraveți murați
castraveți în oțet
cașcaval pudră
cașă
ceai
ceai negru
ceai verde
ceapă
ceapă albă
ceapă prăjită
ceapă pudră
ceapă roșie
ceapă verde
cereale
cheag
cheag microbian
chefir
chili
chimen
chimion
cidru
cimbru
cimbru de câmp
ciocolată
ciocolată albă
ciocolată belgiană
ciocolată cu lapte
ciocolată neagră
ciocolată pudră
cireașă
citrice
ciuperci champignon
ciupercă
clementină
clătită
coacăze negre
coacăze roșii
coada șoricelului
coajă de lămâie
coajă de mandarină
cod de pacific
comté
condiment pentru pizza
conopidă romanesco
coriandru
crab
creson
crevete
crevete nordic
crețușcă
crutoane
cuișoare
curcan
curcumă
curmală
cuș cuș
căpșună
cătină albă
dovleac
dovlecel
dracul de mare
drojdie
drojdie de bere
drojdie de panificație
eglefin
fasole
fasole boabe romano
fasole păstăi verzi
fenicul
feta
fetică
ficat de gâscă
ficat de porc
ficat de pui
fidea
file de cod alaska
fistic
floare de hibiscus
floarea-soarelui
foi de dafin
fondant
fourme d’ambert
fragă
frișcă
fructe
fructe de mare
fructe de pădure
fructul pasiunii
fulgi de cartofi
fulgi de cereale
fulgi de cereale integrale
fulgi de grâu
fulgi de orz
fulgi de ovăz
fulgi de porumb
fulgi de secară
făină
făină albă de grâu
făină de grâu
făină de grâu moale
făină de malț din grâu
făină de mazăre
făină de muștar
făină de năut
făină de orez
făină de orz
făină de porumb
făină de secară
făină de soia
făină de soia degresată
făină din cereale
făină din grâu dur
făină din semințe de in
făină graham
făină integrală
făină integrală de grâu
germeni de grâu
gheață
gheba ciobanilor
ghee
ghimbir
gin
glazură
glucoză
gluten
gluten de grâu
gofră
grepfrut
griș
griș din grâu
griș integral de grâu dur
grâu
grâu dur
grăsime animală
grăsime de cocos
grăsime de găină
grăsime de palmier
grăsime din lapte
grăsime vegetală
grăsimi din unt
guarana
gulie
gutui
gălbenele
gălbenuș de ou
gălbior
halloumi
hamei
havarti
hașmă
hering
homar
homar european
hrean
hrib
hrișcă
hummus
iarbă de lămâie
iaurt
ienibahar
ienupăr
iepure
ierburi
inimă de pui
izmă bună
jalapeño
kaki
katsuobushi
ketchup
kiwi
kumquat
langustină
langustă
lapte
lapte acru
lapte bătut
lapte condensat îndulcit
lapte de capră
lapte de cocos
lapte de oaie
lapte de vacă
lapte degresat
lapte degresat condensat îndulcit
lapte din soia
lapte integral
lapte praf
lapte praf degresat
lapte praf integral
lapte semidegresat
lasagna
lavandă
legume
leguminoasă
lemn dulce
leurdă
leuștean
lichior
lici
limba mielului
limonadă
limoncello
linte
livarot
lostriță
lupin
lămâie
lămâie verde
lăptișor de matcă
macaroane
maghiran
maia
maioneză
malț
malț din grâu
malț din orz
mandarină
mangold
margarină
marțipan
mascarpone
masă de cacao
mate
mazăre
mei
melasă
melasă din trestie de zahăr
melc
mentă
merișoare
merlan
midie
miel
miere
migdale
migdale coapte
mikan
mirepoix
mirodenie
mix de piper
morcov
mozzarella
mură
must
must de struguri
mușețel
muștar
müsli
măceșe
măcriș
măr
mărar
măsline verzi
măslină
nachos
nap
napolitană
nectarină
negrilică
nuci
nuci caju
nuci de brazilia
nuci de macadamia
nuci pecan
nucă
nucă de cocos
nucă de cocos deshidratată
nucșoară
nuoc-mâm
năsturel
năut
orez
orez expandat
orez italian
orz
orz perlat
ou
ou fiert
ou praf
ouă de găină
ovăz
oțet
oțet de mere
oțet din vin
papaya
parmezan
pară
paste făinoase
pastă de alune de pădure
pastă de arahide
pastă de migdale
pastă de susan
penne
pepene
pepene galben
pepene galben honeydew
pepperoni
pesmet
pesto
petale de trandafiri
pește
pește de apă dulce
pește spadă
piele de pui
piept de porc
piept de pui
piersici
piftie
pinot noir
piper
piper alb
piper cayenne
piper negru
piper negru măcinat
piper roșu
pita
pitoașcă
piure
piure de caise
piure de cartofi
piure de căpșuni
piure de mere
piure de pere
piure de piersici
piure de roșii
plătică
porc
portocală
porumb
porumb boabe
praf de copt
praz
produse lactate
prună
prăjitură
pudră de cacao
pudră de căpșuni
pudră de gălbenuș de ou
pudră de sfeclă roșie
pudră de usturoi
pui
pâine
pârjoală
păpădie
păstrăv
păstrăv curcubeu
păstrăv de fag
păstârnac
păsări de casă
pătrunjel
radicchio
rapiță
ravioli
remoulade
revent
ricotta
ridiche
rodie
roiniță
rom
rooibos
roquefort
rozmarin
roșcove
roșie
roșii cherry prunișoare
roșii pudră
râșcov de brad
rădăcină de țelină
salam
salată
salată romană
salvie
saramură
sardea
sare
sare afumată
sare de himalaya
sare de mare
sare de mare iodată
sare gemă
sare iodată
sauternes
schinduf
scoică st. jacques
scorușe
scorțișoară
scorțoneră
scrob
scrumbia albastră
scrumbie
secară
semințe de chia
semințe de chimen
semințe de coriandru
semințe de dovleac
semințe de floarea-soarelui
semințe de in
semințe de mac
semințe de susan
sfeclă de zahăr
sfeclă roșie
shiraz
sifon
sirop
sirop de agave
sirop de arțar
sirop de caramel
sirop de porumb
sirop de zahăr
sirop de zahăr caramelizat
slănină
smântână
smântână dulce
smântână fermentată
soc negru
soia
somon
sos
sos bearnez
sos de roșii
sos de soia
spaghete
spanac
sparanghel
spirulină
stafidă
stridie
strugure
suc de agave
suc de ananas
suc de fructe
suc de grepfrut
suc de lămâie
suc de portocale
sultanină
supă
supă de vită
susan
sămânță
tahină
tarhon
tequila
tofu
ton
ton dungat
topinambur
trestie de zahăr
tribidrag
trufă
trufă albă
trufă neagră de vară
trufă neagră franceză
trâmbița morților
turtă dulce
tărâțe de grâu
ulei
ulei de argan
ulei de cimbru
ulei de cocos
ulei de floarea-soarelui
ulei de in
ulei de măsline
ulei de măsline extravirgin
ulei de palmier
ulei de pește
ulei de porumb
ulei de rapiță
ulei de semințe de bumbac
ulei de shea
ulei de susan
ulei de susan virgin
ulei de șofrănel
ulei vegetal
ulei vegetal de soia
unt
unt de arahide
unt de cacao
unt de cocos
unt de shea
unt din smântână dulce
untură
urechea lui iuda
usturoi
vanilie
varză
varză acră
varză albă
varză creață
varză de bruxelles
varză roșie
verbină parfumată
verdețuri de provence
vermut
vin
vin alb
vin de madeira
vin de marsala
vin de porto
vin de sherry
vin fortificat
vin rosé
vin roșu
vin spumant
vinars
vită
vișine
voinicică
vânătă
wasabi
zahăr
zahăr alb
zahăr brun
zahăr caramelizat
zahăr din trestie de zahăr
zahăr pudră
zbârciog
zbârciog galben
zer
zer praf
zer pudră îndulcit
zmeură
înghețată
șampanie
șorici
șprot
șuncă
țelină$names$),
    ('ru', $names$абонданс
абрикос
абрикосовое пюре
абрикосовое ядро
абсент
авокадо
авокадо хасс
адзуки
азиаго
айва
айоли
алоэ вера
амаретто
американский омар
ананас
ананасовый сироп
ананасовый сок
анис звёздчатый
анисовое масло
анчоусы
апельсин
апельсиновый сок
арахис
арахис обжаренный
арахисовая паста
арахисовое масло
арбуз
аргановое масло
аргентинская мерлуза
арктический голец
арония
артишок
атлантическая сельдь
атлантическая скумбрия
аурикулярия уховидная
ацерола
базилик душистый
баклажан
балтийская сельдь
бальзамический уксус
бамбуковые побеги
банан
баранина
басмати
бастардо
батат
беарнский соус
безе
бекон
белая рыба
белое вино
белый гриб
белый кишмиш
белый шоколад
бесуги
бешамель
бисквит
блё д'овернь
блё де жекс
боб садовый
бобы
бойзенова ягода
бок-чой
болоньезе
большой гребешок
большой сухопутный краб
бопс
бофор
бразильский орех
бренди
бресс блё
бри
бриошь
брокколи
брункресс
брусника
брусничный соус
брюссельская капуста
бузина чёрная
буйволиное молоко
булгур
бульон
вакамэ
ваниль
ванильное мороженое
ванильный сахар
варёные яйца
васаби
василёк синий
вафля
вербена лекарственная
вермут
ветчина
винегретная заправка
винный уксус
вино
виноград
виноградное сусло
виноградный сок
вишневый сок
вишня
вода
водка
водоросли
водяной каштан
вороночник рожковидный
восковая тыква
вранац
вустерский соус
вёшенка обыкновенная
газированная вода
гаме
гауда
гвоздика
гималайская соль
глазурь
глюкоза
глютен
глютен пшеничный
говядина
голубые сыры
горбуша
горгондзола
горох
гороховый крахмал
горчица
горчичное зерно
горчичное масло
горчичный порошок
горький шоколад
грана падано
гранат
грейпфрут
грейпфрутовый сок
гренаш
гренки
грецкий орех
гречневая каша
гриб
грильяж
груперы
груша
груша вильямс
груша конференц
грюйер
гуайява
гуарана
гусиная печень
гусиный жир
гхи
двузернянка
джем
джин
дижонская горчица
диоскорея многокистевая
дистиллированная вода
добричич
домашняя птица
дрожжевой порошок
дрожжи
дульсе де лече
европейская солея
европейский анчоус
европейский омар
европейский удильщик
европейский шпрот
ежевика
жасминовый рис
желток
желтополосый селар
желтопёрый тунец
животные жиры
жидкий дым
жёлтая тригла
жёлтый лук
западно-индийское лимонное сорго
зеленый горошек
зелень
зелёные оливки
зелёный чай
зерновая мука
зерновые культуры
зинфандель
зира
зубан
зёрна кумина
игристое вино
изюм
имбирный пряник
имбирь
имбирь молотый
индейка
индюшатина
инжир
инжирный персик
йогурт
йодированная поваренная соль
кабачок
каберне совиньон
каберне фран
какао
какао тертое
какао-бобы
какао-порошок
калган
кале
кальмар гумбольдта
кальмары
камабоко
камамбер
камбала
камут
канталупа
канталь
каперсы
капская мерлуза
капуста
капуста белокочанная
капуста полевая
каракатицы
карамбола
карамелизованный сахар
карамельный сироп
карамельный соус
кардамон
кардон
кариньян
карнароли
карри
картофель
картофельное пюре
картофельные хлопья
картофельный крахмал
кафир-лайм
кацуобуси
каштан
квасное сусло
квашеная капуста
квашеный лук
кедровый орех
кервель
кета
кетчуп
кефир
кешью
киви
кимчхи
киноа
киршвассер
кисломолочные продукты
китайская корица
клейкий рис
клементин
кленовый сироп
клубника
клубничное пюре
клюква
клюква крупноплодная
кнели
козелец испанский
козий сыр
козлятина
козье молоко
кокос
кокосовая вода
кокосовая стружка
кокосовое масло
кокосовое молоко
кокосовый сахар
кольраби
комбу
конгер
конина
консервированный тунец в масле
конте
концентрированное молоко
коньяк
корейка
корень сельдерея
кориандр
коринка
корица
корица молотая
коричневый рис
коричневый сахар
корнеплод
коровий горох
коровье молоко
котиха
кофе
кофе аравийский
кофе робуста
крабы
крапива
красная смородина
красное вино
красный дрожжевой рис
красный лестер
красный лук
красный перец
крахмал
креветки
крем-фреш
креплёное вино
кресс-салат
криль
кроличья печень
крольчатина
кротен-де-шавиньоль
крупа кукурузная
крупа пшеничная
крупа рисовая
крыжовник
кукуруза
кукурузная мука
кукурузное масло
кукурузное ядро
кукурузный крахмал
кукурузный сироп
кумкват
кунжутное масло
курага
куриная печень
куриное мясо
куриное филе
куриный жир
курица
куркума
кускус
лаванда
лаврак
лавровый лист
лазанья
лайм
лаймовый сок
лакрица
лангр
лангусты
лапша
лесной орех
лещ
ливаро
ликёр
лимон
лимонад
лимонная вербена
лимонный сок
лимончелло
лингуине
лисичка обыкновенная
листовые овощи
личи
лопух
лососевый жир
лосось
лук
лук жареный
лук зелёный
лук свежий
лук скорода
лук-батун
лук-порей
лук-шалот
луковый порошок
лущеный горох
льняное масло
любисток
люпин
лёд
маасдам
мадера
майонез
майоран
мак
мака перуанская
макадамия
макаронные изделия
малина
малиновый сок
мальбек
мальвазия
манго
манговое пюре
манговый сок
мангольд
мандарин
мандарин уншиу
маниок
манная крупа
маракуйя
мараскин
маргарин
маринад
марой
марсала
марципан
маскарпоне
маслины
масло
масло авокадо
масло виноградных косточек
масло дерева ши
масло какао
масло мяты перечной
масло рисовых отрубей
масло чиа
маслёнок зернистый
маслёнок обыкновенный
мате
маточное молочко
маття
мацис
маш
меласса
мелисса лекарственная
мелкая соль
мерланг
мерло
мерлуза
меч-рыба
мидия
мидия съедобная
микижа
мимолет
миндаль
минтай
мирабель
мирин
мирпуа
мисо
можжевельник
можжевельник обыкновенный
мойва
моллюск
молоко
молоко коровье цельное
молоко цельное сгущенное с сахаром
молочная сыворотка
молочные продукты
молочный жир
молочный шоколад
монтерей джек
морбье
морковный сок
морковь
морковь сушёная
мороженое
морошка
морская камбала
морская рыба
морская соль
морские водоросли
морские гребешки
морской салат
моцарелла
мука
мука гречневая
мука зелёных бананов
мука из твердой пшеницы высшего сорта
мука миндальная
мука пшеничная цельнозерновая
мука ржаная хлебопекарная обдирная
мурведр
мускат александрийский
мускатный орех
мюнстер
мюскаде
мюсли
мясной бульон
мясо
мята
мята колосистая
мята перечная
налим
намибийская мерлуза
начос
неаполитанские вафли
нектарин
нерафинированное кунжутное масло
нерка
нильский окунь
нитритно-посолочная смесь
новозеландский макруронус
ноготки лекарственные
норвежский омар
нори
нуга
нут
нутовая мука
нёшатель
обезжиренное молоко
обезжиренное сухое молоко
обезжиренный какао-порошок
облепиха крушиновидная
обыкновенная плотва
овечье молоко
овощ
овощи
овощной бульон
овощной сок
овсяная мука
овсяное молоко
овсяные хлопья
овёс
огурец
огуречная трава
однозернянка
одуванчик
окара
окра
оленина
оливковое масло
омары
омлет
опёнок летний
опёнок луговой
орегано
орегонская мерлуза
орех
орех мускатный
орехи фисташковые неочищенные
ореховое масло
оссо-ирати
острый соус
осьминог обыкновенный
осьминоги
отруби овсяные
отруби пшеничные
пажитник голубой
пажитник сенной
пальмовое масло
пальмовый жир
пальмовый сахар
панировочные сухари
панко
панна котта
папайя
паприка
пармезан
пастернак
пахта
пашина
пекан
пекарский порошок
пекинская капуста
пекорино
пелинковац
пенне
пеперони
перепелиные яйца
перец
перец белый
перец душистый
перец кайенский
перец овощной
перец птичий глаз
перец сладкий зеленый
перец черный молотый
перец чили
перловая крупа
персик
персиковое пюре
песто
петрушка корневая
петрушка кудрявая
печень индейки
печень трески
пиво
пикодон
пикша
пино менье
пино-нуар
пирожное
пита
пищевые дрожжи
плавац мали
плод фенхеля
плод хлебного дерева
повидло яблочное
подорожник
подорожник ланцетолистный
подсолнечник
подсолнечное масло
полевой салат
полосатая зубатка
полосатый лаврак
полосатый тунец
помадка
помело
померанец
помидор
пон-л'эвек
порошок из моркови
портвейн
пошип
пресноводные рыбы
приправы
прованские травы
проволоне
простокваша
пти вердо
пчелиный мёд
пшеница
пшеница твёрдая
пшеничная мука
пшеничный крахмал
пшено
пшённая каша
пюре
равиоли
радиккьо
раклет
рапс
рапсовое масло
рассол
растворимый кофе
растительные жиры
растительные масла
реблошон
ревень
редис
ремулад
ренклод
репей
речной окунь
речные раки
ржаная мука
ржаные отруби
рикотта
римский салат
рис
рис ферментированный
рисовая лапша
рисовая мука
рисовое вино
рисовый уксус
родниковая вода
рожь
розелла
розмарин
розовая вода
розовое вино
розовый перец
ройбос
рокамадур
рокфор
ром
романеско
ромашка
ромашка аптечная
ромашка римская
ростки маша
руккола
рыба
рыбий жир
рыжик красный
рыжик настоящий
савойская капуста
саго
сайда
салака
салат
салер
салями
сардина
сафлор
сафлоровое масло
сахар
сахар белый
сахарная пудра
сахарная свёкла
сахарный сироп
сахарный тростник
свежий сыр
свекольный сахар
свекольный сок
светлый ром
свиная вырезка
свиная печень
свинина
свёкла
северная креветка
сезам
сейтан
сельдерей пахучий
семена аниса
семена кориандра
семена льна
семена подсолнечника
семена тмина
семечки сельдерея
семильон
семя
семя тыквы
семя чиа
сен-нектер
сенсо
сент-мор-де-турен
сердцевидки
сердцевина пальмы
сидр
сильванер
сира
сироп
сироп агавы
скумбрия
слива
сливки
сливочное масло
сливочный соус
смалец
сметана
сморчок
сморчок съедобный
соевая мука
соевое масло
соевое молоко
соевые бобы
соевый соус
сок
сок агавы
сок ацеролы
сок грушевый
солод
солод ржаной
солод ржаной ферментированный
солодовый ячмень
соль
сотерн
соус
соя
спагетти
спаржа
спекулос
спельта
специи
спирулина
ставриды
сумак
сурими
сухая молочная сыворотка
сухое белое вино
сухое молоко
сухой яичный белок
сушеное яблоко
сушеные овощи и зелень
сыр
сыр из овечьего молока
сырная корочка
сырный порошок
сычуаньский перец
сычужный фермент
сёмга
таволга вязолистная
таледжо
тальятелле
тамаринд
тапиока
таро
тахини
творог
текила
темный ром
тесто
тесто для печенья
тефтели
тильзитер
тимьян
тихоокеанская треска
тмин обыкновенный
томат
томат черри
томатное пюре
томатный сок
томатный соус
томаты свежие
тонкие блинчики
топинамбур
топлёное масло
тофу
треска
тростниковый сахар
трюфели
трюфель итальянский
трюфель летний
трюфель чёрный
тунцы
турнепс
тыква
тыква гигантская
тыква мускатная
тыквенное масло
тысячелистник обыкновенный
тёмный сироп
укроп
уксус
уксус из пищевого сырья
уксус спиртовой
улитка
ульва
устрица
утиная печень
утиный жир
фасоль белая
фасоль красная
фасоль луновидная
фасоль многоцветковая
фасоль обыкновенная
фасоль стручковая
фенхель обыкновенный
фета
филе куриной грудки
фильтрованная вода
финик
финики деглет нур
финики меджул
фисташки
флёрдоранж
флёрдоранжевая вода
фонтина
форель
французский багет
фрике
фромаж блан
фрукт
фруктовый сок
фукус
фунчоза
фурм-д'амбер
фурм-де-монбризон
хаварти
халапеньо
халлуми
харисса
херес
хлеб
хлебная закваска
хлебопекарные дрожжи
хлопковое масло
хлопья из зерна
хлопья ячменные
хлорелла
хмель
холодец
хрен обыкновенный
хумус
хурма
цветная капуста
цедра лимона
цельное сухое молоко
цитрон
цитрус
чабер
чай
чеддер
черемша
черешня
черника
черноморская мидия
чернослив
черный перец
чеснок
чеснок сушеный
чесночный порошок
чечевица пищевая
чешуйчатка съедобная
чилийско-перуанская мерлуза
чипотле
чоризо
чёрная смородина
чёрный чай
шалфей
шампанское
шампиньон двуспоровый
шардоне
шиповник
шкварки
шкурка свиная
шоколад
шоколадная глазурь
шоколадный порошок
шпик
шпинат огородный
щавель кислый
эдам
эмменталь
эндивий
эспаньоль
эспелетский перец
эстрагон
яблоко
яблочное пюре
яблочный сок
яблочный уксус
ягнятина
ягнёнок
ягоды
ягоды годжи
ядрица
ядро ореха фундука дробленое
яичная лапша
яичный белок
яичный порошок
яйцо
яйцо куриное
яйцо утки
ячменная мука
ячмень$names$),
    ('sk', $names$absint
aloa pravá
amaretto
ananás
arašidové maslo
arašidy
arganový olej
artičoka
arónia
avokádo
badián
bageta
baklažán
balzamikový ocot
bambucké maslo
bambus
banán
batat
bavlníkový olej
baza čierna
bazalka
bešamelová omáčka
biela čokoláda
biele korenie
biele víno
biely cukor
bobkový list
borievka obyčajná
brandy
bravčová koža
bravčová pečeň
bravčové karé
bravčové mäso
brazílske orechy
brie
brioška
brokolica
broskyňa
bryndza
bylina
cejlónska škorica
celozrnná jačmenná múka
celozrnná pšenica
celozrnná pšeničná múka
celozrnná ražná múka
celozrnné ovsené vločky
cesnak
cesnak kuchynský
cesnak medvedí
cesnakový prášok
cesto
cestoviny
chilli paprička
chlieb
chlorela
chmeľ
chren dedinský
chrupka biela
cibuľa
cirok
citrus
citrón
citrónová kôra
citrónová šťava
cmar
cukor
cukrová repa
cukrová trstina
cvikla
cícer
cíder
datľa
destilovaná voda
droždie
dule
eidamský syr
ementálsky syr
estragón
extra panenský olivový olej
fazuľa záhradná
fenikel
fermentovaná ryža
feta
figa
filety sardiniek
gin
goji
granátové jablko
grapefruit
grepová šťava
grécky jogurt
guarana
guava
hliva ustricová
horká čokoláda
horký pomaranč
horčica
horčičné semeno
hrach siaty cukrový
hrozienka
hroznový cukor
hruška
hrášok
hríb smrekový
hummus
hydina
ibištek
instantná káva
jablko
jabĺčka kešu
jahoda
jahodové pyré
jahňacie mäso
jarabina
jarná cibuľka
jačmenné krúpy perličky
jačmenný slad
jačmeň
jedlá soľ
kajenské korenie
kakao
kakaová hmota
kakaové maslo
kakaový prášok
kaleráb
kalmary
kapusta
kapusta čínska
karambola
karamelizovaný cukor
karamelový sirup
kardamóm
kari
kaša
kefír
kel
kečup
kešu oriešky
kivi
klinčeky
kocky rajčín
kokos
kokosová voda
kokosové mlieko
kokosový krém
kokosový olej
kokosový tuk
konbu
konské mäso
korenie kari
korenina
koreň petržlenu
koreňová zelenina
koriander
kozie mlieko
kozák
kozák brezový
kozí syr
krab
krab piesočný
krkovička
krupica z tvrdej pšenice
krájané rajčiny
kukuričná krupica
kukuričná múka
kukuričný olej
kukuričný sirup
kukuričný škrob
kumkvat
kura
kuracie prsia
kuriatko jedlé
kurkuma
kvasný ocot vínny
kvások
kypriaci prášok do pečiva
kyslá kapusta
kyslá smotana
káva
káva arabica
káva robusta
kôpor
kľukva veľkoplodá
kľukvy
lasagne
lepok
lesné jahody
levanduľa
liehový ocot
lieskové oriešky
lievik trúbkovitý
ligurček lekársky
likér
limetka
liči
lopúch
maasdamer
majonéza
majoránka
makadamové orechy
malina
mandarínka
mandarínková kôra
mandľa
mango
marakuja
margarín
marhuľa
marináda
marsala
mascarpone
masliak obyčajný
maslo
maslový tuk
matcha
materská kašička
maté
med
medovka lekárska
melasa
melasa z trstinového cukru
melón
mečiar obyčajný
mikrobiálne syridlo
mirepoix
mirin
mletý cícer
mlieko
mliečny tuk
morka
morská soľ
mozzarella
mrkva
muškátový kvet
muškátový orech
mušt
mäta
mäta klasnatá
mäta pieporná
múka
múka z pšenice špaldy
múka z tvrdej pšenice
müsli
nachos
namočený cícer
nechtík lekársky
nektárinka
nevädza poľná
nugát
obilná múka
ocot
odtučnená sójová múka
odtučnené kakao
odtučnené mlieko
okara
okrúhlica
okúň branzino
olej
oliva
olivový olej
omáčka
oriešková pasta
oriešok
ostriež zelenkastý
ostružina černicová
ovocie
ovos
ovsená múka
ovsené mlieko
ovsené vločky
ovčie mlieko
palacinka
palmový olej
palmový tuk
paprika
paprička jalapeño
papája
paradajka
paradajková omáčka
paradajková šťava
paradajkový pretlak
parmezán
paruman spanilý
paštrnák
pažítka
pecorino
pekanové orechy
pekárske droždie
penne
perník
pesto
petržlen
piepor
pirohy
pistáciové oriešky
pivovarské kvasnice
pohánka jedlá
pohánková múka
pomaranč
pomarančový džús
pomelo
portské víno
potočnica lekárska
požlt farbiarsky
požlťový olej
provensalská zmes
pstruh
pstruh dúhový
pór
púpava lekárska
pŕhľava
pšenica
pšenica tvrdá
pšeničná múka
pšeničný bulgur
pšeničný lepok
pšeničný škrob
raclette
rak
rak americký
rakytník
rasca
rastlinný margarín
rastlinný olej
rastlinný tuk
ravioli
raž
ražná múka
rebríček obyčajný
remuláda
repkový olej
rezance
reďkev siata
riasa
ringlota
rozmarín
rulandské modré
rumanček kamilkový
ružičkový kel
ružové víno
ryby
ryža
ryžová múka
ryžové vločky
ryžový škrob
rímska rasca
rýdzik pravý
saláma
seitan
sekt
semeno
semeno maku
senovka grécka
sezam indický
sezamové semeno
silvánske zelené
sirup
sirup z karamelizovaného cukru
skorocel kopijovitý
skuša
sladovka hladkoplodá
slanina
sleď
slivka
slnečnica
slnečnica hľuznatá
slnečnicové jadierka
slnečnicový olej
smotana
smrčok
smrčok jedlý
soľanka
srvátka
strukoviny
strúhanka
surimi
sušená cibuľa
sušená sladká srvátka
sušená srvátka
sušené jablká
sušené mlieko
sušené odstredené mlieko
sušené plnotučné mlieko
sušený cesnak
syr
sépie
sója fazuľová
sójová múka
sójová omáčka
sójové mlieko
sójový olej
tanečnica poľná
tapiokový škrob
tekvica
tekvica obrovská
tekvica obyčajná
tekvicové semená
tofu
trebuľka voňavá
treska
trstinový cukor
tvaroh
túžobník brestový
uhorka
vafľa
vajce
valeriánka poľná
vanilka pravá
vermut
vlašské orechy
vlčí bôb
voda
víno
víno červené
wasabi
worcestrová omáčka
zelená paprika
zelený čaj
zeler voňavý
zelerové semeno
zemiak
zemiakový škrob
zmes korenín
zmrzlina
zákusok
ústrice
čaj
čakanka štrbáková
čakanka štrbáková pravá kučeravá
čedar
čerešňa
čerešňa vtáčia
černica
čerstvé vajcia
červená kapusta
červená paprika
červená repa
červené ríbezle
čierne korenie
čierne ríbezle
čokoláda
čučoriedky
čínska škorica
ďumbier
ľad
ľanové semienko
ľanový olej
šalvia
šampanské
škorica
škrob
šošovica jedlá
špagety
špalda
špargľa
špenát siaty
štiav lúčny
šípka
železník lekársky
žerucha peruánska
žerucha záhradná
žĺtok$names$),
    ('sl', $names$absint
agavin sirup
agavin sok
aioli
ajda
ajdova moka
alge
amarantova moka
ameriški jastog
ameriški orehi
ananas
arabski kavovec
arašidi
arašidova krema
arašidova moka
arašidovo maslo
arašidovo olje
argentinski oslič
aronija
artičoka
aspik
atlantska trska
atlantski losos
avokado
avokado hass
avokadovo olje
azuki fižol
bambus
banana
barjanska robida
basmati
batata
bazilika
bela riba
bela čokolada
bela žlahtnina
bele kozice
beli poper
beli riž
beli rum
beli sladkor
beli tun
belo vino
belo zelje
beluš
bezgov cvet
bezgov sok
bezgova uhljevka
bešamel
bob
bolonjska omaka
boraga
borovnice
brancin
brazilski oreščki
breskov sok
breskve
brestovolistni oslad
brie
brinova jagoda
brioš
brokoli
brstični ohrovt
brusnice
bujon
bukov ostrigar
bulgur
buča
bučka
bučna semena
bučno olje
cejlonski cimetovec
chardonnay
chlorella
chorizo
cikorija
cimet
citrona
citrus
cvetača
datlji
destilirana voda
deviško sezamovo olje
dijonska gorčica
dišeča sehlica
dolgozrnati riž
drobnjak
droži
dvotrosni kukmak
dvozrna pšenica
edamski sir
ekstra deviško oljčno olje
ementalski sir
endivija
evaporirano mleko
evropski jastog
fermentirani mlečni izdelek
feta
figa
fižol
fižol mungo
fižol češnjevec
fondant
francoski molič
gavda
gazirana voda
ghee
gin
glazura
globokomorski kapski oslič
gluten
goba
godži
golostebelni sladki koren
gomoljika
gomoljna zelena
gomoljnica
gorgonzola
gorčica
gorčično seme
govedina
goveja jušna osnova
goveje meso
grah
grahova moka
granatno jabolko
grbavi losos
grebenasta pokrovača
grenivka
grenki mandljevec
grenki pomarančevec
grilaž
grojer
grozdje
grozdni sok
gruj
grško seno
guarana
gvava
halloumi
hmelj
hokkaido buča
hren
hruška
hruškov sok
humus
indijski oreščki
ingver
instant kava
iverka
izvirska voda
jabolko
jabolčna kaša
jabolčni kis
jabolčni sok
jabolčno vino
jagnje
jagnjetina
jagoda
jagodna kaša
jajca
jajce
jajčevec
jajčne testenine
jajčni beljak
jajčni prah
jajčni rumenjak
jalapeño
janeževo olje
janeževo zrno
jelenje meso
jesenski goban
jetra trske
ječmen
ječmenov slad
ješprenj
jodirana morska sol
jodirana sol
jogurt
jušna zelenjava
kajenski poper
kakav
kakavov prah
kakavova masa
kakavovo maslo
kakavovo zrno
kaki
kalček zlatega fižola
kamamber
kantar
kapra
karambola
karameliziran sladkor
kardij
kari
karijev prašek
karitejevo maslo
kava
kaša
kefir
keks
kečap
kis
kisla smetana
kislo mleko
kislo zelje
kitajski cimet
kitajski kapus
kivi
klapavica
klasasta meta
klementina
kodrasti ohrovt
kokos
kokosov sladkor
kokosova maščoba
kokosova moka
kokosova voda
kokosovi kosmiči
kokosovo mleko
kokosovo olje
kokoš
kokošja maščoba
kolač
komarček
kombava
konjsko meso
koper
kopriva
koprovo seme
korenje
korenčkov sok
koriander
koriandrovi listi
koriandrovo seme
korinta
koruza
koruzna moka
koruzni sirup
koruzni zdrob
koruzni škrob
koruzno olje
koruzno seme
kosmulja
kostanj
kozica
kozje meso
kozje mleko
kozji sir
kozolnjaki
košer sol
krebuljica
kremna omaka
krompir
krompirjev pire
krompirjev škrob
kruh
kruhovec
krušne drobtine
kuhano jajce
kumara
kumarice
kumina
kumkvat
kunčje meso
kurkuma
kuskus
kutine
kvark
kvas
kvinoja
lanena moka
laneno olje
laneno seme
lazanja
laški fižol
led
ledenka
lepljivi riž
leča
lešniki
lešnikova pasta
lignji
liker
likersko vino
limeta
limona
limonada
limonin sok
limonska trava
limski fižol
liči
losos
losos keta
lososovo olje
lovorjev list
lubenica
lupinar
luštrek
luščine svetlega trpotca
majoneza
makadamija
makovo seme
malina
malvazija
mandarina
mandarinina lupina
mandlji
mango
manioka
manj masten kakav
manj masten kakavov prah
marakuja
maraskino
marcipan
marelica
marelična koščica
margarina
mascarpone
masdamer
maslena lupljivka
maslo
mate
matični mleček
matča
mavrah
med
medena melona
medenjaki
mediteranska klapavica
melasa
melona
meringa
merlot
mesne kroglice
meta
mečarica
mikrobno sirilo
mirin
miso
mleko
mleko vodnega bivola
mlečna maščoba
mlečna čokolada
mlečnica
mocarela
modri glavinec
modri pinot
modri sir
moka
mol
morska sol
morska trava
morska žaba
morski list
motovilec
močvirski škarjar
moškatna hobotnica
mošt
muškatovec
nageljnove žbice
napolitanka
naribana limonina lupina
navadna hobotnica
navadna kislica
navadna lisička
navadna melisa
navadna ogrščica
navadna peščena kozica
navadna robida
navadna rukvica
navadna skuša
navadna vodna kreša
navadni brin
navadni rakitovec
navadni rman
navadni sporiš
naši
nejodirana sol
nektarina
nerafinirana morska sol
nugat
ocvirki
okra
oliva
olje
olje grozdnih pečk
olje iz riževih otrobov
olje rumenika
oljna repica
oljčno olje
omaka
omleta
oreh
orehovo olje
orešek
orientalska kumina
origano
orjaška buča
ostra omaka
ostriga
ostriž
oves
ovsena moka
ovseni kosmiči
ovseni polnozrnati kosmiči
ovseno mleko
ovčarska lupljivka
ovčetina
ovčje mleko
ovčji sir
ozkolistni trpotec
pacifiška trska
palačinka
palmina rastlinska maščoba
palmino olje
palmov sladkor
papaja
papalina
paprika
paradižnik
paradižnikov pire
paradižnikova omaka
paradižnikova pulpa
parmezan
pastinak
pecilni prašek
pecorino
pehtran
pekovski kvas
penina
peresniki
perutnina
pesni sladkor
pesto
peteršilj
piment
pinjenec
pira
pire
pistacija
pita
pivo
piščančja jušna osnova
piščančje kožice
piščančje meso
piščančje prsi
plod komarčka
ploščata breskev
ploščič
pokrovače
polnomastno mleko
polnomastno mleko v prahu
polnozrnata pšenična moka
polnozrnata ržena moka
polnozrnati pšenični zdrob durum
polposneto mleko
poltrdi sir
polž
pomaranča
pomarančni cvet
pomarančni sok
pomelo
pomladna čebula
poper
popečeni kruhki
poprova meta
por
portovec
posneto mleko
posneto mleko v prahu
postič
postrv
posušena zelenjava
prava aloja
prava kamilica
pražena čebula
prehrambni kvas
proso
provansalska zelišča
puranje meso
pšenica
pšenična bela moka
pšenična moka
pšenični gluten
pšenični kosmiči
pšenični otrobi
pšenični polnozrnati drobljenec
pšenični slad
pšenični zdrob
pšenični zdrob durum
pšenični škrob
rabarbara
radicchio
rakovice
rastlinska maščoba
rastlinska olja
račja jetra
rdeča blitva
rdeča paprika
rdeča pesa
rdeča pesa v prahu
rdeče vino
rdečemesa barčica
rdečeoka
rdeči fižol
rdeči losos
rdeči ribez
redkvica
regrat
repa
repinec
repično olje
ribani trdi sir grana padano
ribe
ribje olje
rikota
rimska kamilica
ringlo
riž
rižev škrob
riževa moka
riževi otrobi
riževi špageti
rjavi fižol
rjavi riž
rjavi sladkor
robide
rokfor
romanesco
rooibos
rose
rozine
rožič
rožmarin
rožna voda
rožnati poper
rumena koleraba
rumene paprike
rumenoplavuti tun
rž
ržena moka
rženi otrobi
sacuma
sadje
sago
salama
sardele
sejtan
seme navadne kumine
seme zelene
semensko olje salovca
severna kozica
sezam
sezamovo olje
sezamovo seme
sipe
sir
sir asiago
sirilo
sirotka
sirup
sirup karameliziranega sladkorja
sivka
skuša
slad
sladka fižolova krema
sladka koruza
sladka sirotka v prahu
sladkano kondenzirano mleko
sladkano kondenzirano posneto mleko
sladkor
sladkor v prahu
sladkorna pesa
sladkorni trst
sladkovodna riba
sladkovodni rak
sladoled
slanica
slanina
sled
sliva
smetana
smrčki
snežni grah
soja
sojina omaka
sojina pulpa
sojino mleko
sojino olje
sok grenivke
sol
solata
solata vezivka
solni cvet
sončnica
sončnična semena
sončnično olje
spirulina
stekleni rezanci
suhe slive
sultanina
sušeni česen
sveža jajca
sveži sir
svinjska jetra
svinjska mast
svinjska potrebuševina
svinjski hrbet
svinjski kotlet
svinjski vrat
svinjsko meso
tagliatelle
tamarinda
tapioka
taro
tekoči dim
teksturirana sojina moka
temna čokolada
tequila
testenine
testo
tofu
topinambur
trda pšenica
trska
trsni sladkor
tun
užitna sirovka
vafelj
vanilin sladkor
vanilja
vaniljev sladoled
vasabi
velika rakovica
vermut
viljamovka
vinaigrette
vinjak
vino
vinski kis
višnje
višnjev sok
voda
voda cvetov pomaranče
vrtna draguša
vrtni ognjič
vrzina
worcesterska omaka
začimbe
zelena
zeleni fižol
zeleni silvanec
zeleni čaj
zelenjava
zelišča
zelje
zimska čebula
zobatec
zrnje soje
zvezdasti janež
čaj
čebula
čebula v prahu
čedar
čemaž
česen
česen v prahu
češnja
češnjevec
čili
čilska klapavica
čičerika
čičerikina moka
čokolada
črna oljka
črna trobenta
črni bezeg
črni kardamom
črni poper
črni ribez
črni čaj
črnooki fižol
črtasti brancin
črtasti tun
šalotka
šampanjec
šarenka
šeri
šipek
škrob
škrob graha
šnjur
špageti
španska omaka
špari
špinača
žafranika
žajbelj
žajbljevo olje
žitarice
žitna moka$names$),
    ('sq', $names$akulli
akullorja
alga deti
algat
amidoni
ananasi
angjinarja
arra
arra e kokosit
avokado
baguette
bajame
bajamet
bambuja
bananja
bari mijëfletësh
barishte
basmati
bathët
bejkon
biskota
bizelja
brie
brumi
brumë
buka
bullguri
butak
bylmet
dardha
djathi
djathi cantal
djathi i bardhë i deles
djathë i bardhë
djathë livarot
domate
dëllinja
e verdha e vezës
elbi
farat chia
farë
farë luledielli
fruti
gin
gjalpi i kthjelluar
gjalpë
gjalpë kakaoje
gjembaçi
gjiza
goji
gruri
guarana
harrengë
hirrë pluhur
hithëra
hudhra
hudhër
humus
hurma
kafeja
kajsi
kalendula mjekësore
kallam sheqeri
kamaboko
kamembert
kamomili
kanella
karambola
karamel i qumështit
karavidhe amerikane
karrotë
kefiri
kopra
koriandër
krem djathi
krepa
kripa
kumbulla
kërmill
kërpudhat
lajthi
lakra
lakër e kuqe
lakër jeshile
lakër turshi
lardoni
lasanje
lepur
lerthi
limon
limon i athët
limonada
luleshtrydhe
lëkurë derri
lëng karrote
lëngu i mollës
lëngu i rrushit
lëpjeta
majaja
majdanozi
majonezi
makarona celofani
makarona orizi
malto
manaferra e zezë
mango
maraja
margarina
marzipani
mashurka
maskarpon
masë kakaoje
matcha
melasa
midhje
miell drithërash
miell gruri
mielli
mirepoix
mirin
mish gjeldeti
mish qengji
misri
mjalti
mocarela
molla
mullëza
mushti i rrushit
mustarda dijon
mustardë kuzhine
nachos
nenexhik
nori
omleta
orizi
pana
pana cotta
pasta
patate
patatja
patatja e ëmbël
patëllxhani
peshku
piper
piper i kuq
pire
pitja
pluhur kerri
portokalli
presh
pula
pure patatesh
qepë
qepë e kuqe
qepë turshi
qershia
qimnoni
qiqra
qofte me mish
qumësht
qumësht gjysmë i skremuar
qumësht i plotë pluhur
qumësht i skremuar pluhur
qumështi
qumështi i kokosit
ravioli
rozmarina
rrepa
rrush
rrushi
rrënjë perimesh
salca beshamel
salcë
salcë béarnaise
salcë domatesh
salcë e bardhë
salcë soje
sallo
salmoni i atlantikut
selinoja
shalqiri
shampanja
shegë
sheqer i bardhë
sheqeri
sheqeri i vaniljes
sheqeri pluhur
sherebela
sherry
shpargull
shpezët
shtogu
shurup
shurup malti elbi
shurup misri
soja
spageti
spec djegës
spec jalapeño
spinaqi
sulltana
supë
tartuf
tekila
terragoni
tharm
thekra
thjerrëza
tofu
tortë
trofta
tungulli
tërshëra
uji
uji i gazuar
uji i kokosit
ulli
uthulla
vaj repice
vaji i kikirikut
vaji i lulediellit
vaji i misrit
vaji i palmës
vaji i peshkut
vaji i ullirit
vanilja
vera
vermuti
verë molle
vezë
vinagrete
yndyra shtazore
yndyrë bimore
çaji
çaji i gjelbër
çaji i zi
çokollata
çokollatë e bardhë
çokollatë e zezë
çorizo$names$),
    ('sr', $names$acerola u prahu
ananas
ašvaganda
bakalar
bela čokolada
belance jajeta u prahu
beli luk
beli luk u prahu
beli pasulj
biber
biljna mast
brašno
bulgur
crna gomoljača
crni biber
crni luk
crni luk u prahu
crvena paprika
crveni luk
crveni pasulj
cvekla
dulek
durijan
edamer
ekspandirani pirinač
ementaler
gauda
gluten
grijer
guava
harisa
heljda
heljdino brašno
hleb
hmelj
iceberg salata
iglun
instant kafa
integralna krupica durum pšenice
integralna pšenična prekrupa
integralno pšenično brašno
jabuka
jaja
jaja u prahu
jaje
jezgro suncokreta
ječmeni slad
jodirana so
jogurt
kakao masa
kakao maslac
kakao prah
kakao sa redukovanim sadržajem masti
kamamber
kanola ulje
karamelizovani šećer
karanfilić
kokos
kokosova mast
kokosovo ulje
kokošija mast
komadići čokolade
koren celera
koren peršuna
krastavac
krompir
krompirov skrob
krupica durum pšenice
kukuruz šećerac
kukuruzni griz
kukuruzni skrob
kukuruzno brašno
kupina
kurkuma u prahu
kvasac
kvinoja
lan
lešnik
limun
lisičarka
lubin
luk
maltozni sirup
mango
maslac
maslinovo ulje
mažuran
meso
mleko
mleko u prahu
mleveni crni biber
mlečna mast
mlečna čokolada
morska so
musli
obrano mleko
obrano mleko u prahu
ogrozd
orah
origano
ovsene pahuljice
pahuljice od celog zrna ovsa
palmina mast
papaja
paprika u prahu
paradajz
paradajz u prahu
pasta lešnika
pavlaka
pekarski kvasac
penne
penušavo vino
peruanska maka
peršun
pesto
piletina
pileće kožice
pileće meso
pileći file
pire od jagoda
pire od paradajza
pirinač
povrće
praziluk
prezle
punomasno mleko u prahu
pšenične mekinje
pšenični gluten
pšenični griz
pšenični skrob
pšenično brašno
raklet
ražano brašno
repa
roze vino
sardela
seme lana
seme slačice
seme susama
sir
sir u prahu
sirće
slatka surutka u prahu
smeđi šećer
so
soja sos
sojino brašno
sojino mleko
sojino ulje
sok od breskve
suncokretova mast
suncokretovo ulje
surutka u prahu
susamova pasta
svež pekarski kvasac
sveža jaja
sveži sir
svinjska jetra
svinjska mast
svinjsko meso
tapioka
tartuf
testenina
tilsiter
ulje
vinsko sirće
višnja
vlašac
voda
voćni sok od narandže
začini
začinsko bilje
zeleni čaj
čedar sir
čili
čili u prahu
čičoka
čokolada u prahu
šalot
šargarepa
šećer
šećer od šećerne trske
šećer u prahu
šećerna repa
žumance u prahu
агавин сируп
азијаго сир
азуки пасуљ
алге
амарето
америчка брусница
апсинт
аронија
артичока
атлантски лосос
аљма
бабура
бакин колач
бамбус
банана
батат
беланце
бели лук
бели шећер
бешамел сос
бивоље млеко
бисквит
бијело вино
биљно уље
блитва
боб
бодорка
болоњезе сос
боранија
борач
боровнице
боровњача
босиљак
брашно
брашно од житарица
бренди
бриош
броколи
брусница
буковача
ванила
вахња
вермут
вино
вода
воће
вранац
вргањ
гардун
гварана
ги
горгонзола
гоџи
грашак
гргеч
грејпфрут
грожђе
деверика
десертно вино
дестилована вода
ендивија
естрагон
жалфија
живина
жуманце
жуторепа туна
звездасти анис
зелена салата
зова
зубатац
изворска вода
италијански тартуф
каберне совињон
каберне фран
какао
каламата маслина
калифорнијска пастрмка
камилица
карамбола
кардамон
кафа
каша
кајсија
келераба
кефир
кечап
кељ
киви
кикирики
ким
кисела павлака
кисели купус
кисело млеко
кисело тесто
киселомлечни производи
кисељак
клека
кнедла
козје млеко
козји сир
кокосова вода
кокосово млеко
коморач
коренско поврће
коријандар
коњетина
краба
крављи грашак
кромпир
кромпир пире
крупник
крути смрчак
крутони
крушка
кувано јаје
кукуруз
кукурузни сируп
кумин
кумкват
кунић
купус
куркума
кус-кус
лазање
лангуст
ланено уље
леблебија
лед
лепиња
лигње
ликер
лима пасуљ
лимета
лимун-трава
лимунада
лист
личи
лосос
лубеница
малина
манић
маргарин
марципан
маскарпоне
маслачак
маслиново уље
мате чај
матични млеч
матичњак
матовилац
махуна
мача чај
мајонез
мед
медењаци
меласа
мерлот
месо дивљачи
мирођија
мисо
млаћеница
млеко
многоцветни пасуљ
морске траве
морски вук
моцарела
мошт
мрка трубача
мусковадо
мушка боквица
мушкатни орашчић
нана
нар
наранџа
најгвирц
невен
нори
нугат
обична алоја
овас
овсено млеко
овчије млеко
овчији сир
омлет
орахово уље
орашасти плодови
павлака
палачинка
палмин шећер
палмино уље
панакота
паприка
парадајз
пармезан
пастрмка
пасуљ
пасји трн
патлиџан
пашканат
пекорино
пелинковац
пеперони
персимон
першун
пилетина
пино ноар
пиринач
пиринчано брашно
пискавица
питома нана
пихтије
пињол
поточарка
пошип
празилук
прашак за пециво
прокељ
просо
пругаста туна
пти-бер
пужеви
пуслице
путер од кикирикија
пшеница
пљосната бресква
рабарбара
равиоли
раж
рен
риба
рикота
римска камилица
роибос
рокфор
ротквица
ружина водица
рузмарин
рукола
салама
сарделе
семенке чиа
семијон
сенф
сејтан
сипе
сир
сирило
сируп
скроб
скуша
слад
сладић
сладолед
сланина
со
сода вода
сок од грожђа
сок од шаргарепе
сос
сос од парадајза
сочиво
соја
спанаћ
спекулас
сремуш
суве шљиве
суво грожђе
сунцокретово уље
сурутка
суручица
сусам
сусамово уље
таро
тахини
таљателе
текила
тесто
тиквица
торта
тофу
трешња
туна
угор
уљана репица
уље
уље од кикирикија
уље репице
уље семена памука
уље шафранике
фета
фондан
француски хлеб
халапењо
халуми
хајдучка трава
хималајска со
хлеб
хокаидо бундева
хумус
целер
цидер
цимет
цитрус
црна чоколада
црни лук
црни чај
црно вино
чај
чварци
чичак
чоколада
шампањац
шампињон
шаргарепа
шардоне
шафраника
шећер
шећерна трска
шкампи
шпагети
шпаргла
шљива
ђумбир
јабука
јабуков сок
јабуково сирће
јагода
јагњетина
јаретина
јаје
језерска златовчица
јестиве гљиве
јечам
јудино уво
љути сос
ћоризо
ћуретина
ћурка
ћуфте
џин$names$),
    ('sv', $names$abborre
abondance
absint
adzukiböna
agavesaft
agavesirap
aioli
alaska pollock
alaska pollock-filé
albatryffel
alger
aloe vera
amarantmjöl
amaretto
amerikansk hummer
amerikanskt tranbär
ananas
ananasjuice
ananassirap
animaliskt fett
anis
anisolja
anka
ankfett
anklever
ansjovis
apelsin
apelsinblom
apelsinblomsvatten
apelsinjuice
apelsinjuice utan fruktkött
apelsinskal
aprikos
aprikoskärnor
arabicakaffe
arganolja
argentinsk kummel
aroniajuice
atlantisk makrill
atlantlax
aubergine
avokado
avokadoolja
babyplommontomater
babyspenat
bacon
baguette
bakjäst
bakpulver
balsamvinäger
bambu
bambuskott
banan
basilika
basmatiris
bearnaisesås
beaufort
betsocker
bidrottninggelé
bittermandel
björnbär
bladgrönsak
blomkål
blåbär
blåklint
blåmussla
blåmögelost
bockhornsklöver
bockhornsklöverfrö
bomullsfröolja
bondböna
borlottiböna
bosc-päron
bovete
boveteflingor
bovetemjöl
boysenbär
brandy
braxen
brie
brioche
broccoli
bruna linfrön
brunt basmatiris
brunt ris
brunt rismjöl
brunt rörsocker
bryggerijäst
brysselkål
brytböna
bröd
bulgur
buljong
butternutpumpa
bär
béchamelsås
böna
carambola
cashewnötter
cashewäpplen
cayennepeppar
champagne
champinjon
chardonnay
cheddar
chiafrö
chiaolja
chilensk hoki
chilensk kummel
chilipeppar
chilisås
chipotle
choklad
chokladbitar
chokladglasyr
chokladpulver
chokladsås
chorizo
cider
cidervinäger
cikoria
cikoriarot
cinsault
citron
citrongräs
citronmeliss
citronolja
citronpeppar
citronsaft
citronskal
citrusfrukt
citruspektin
clementin
cognac
comté
conferencepäron
cottage cheese
couscous
crêpes
curry
currypasta
currypulver
dadel
daggkål
deg
destillerat vatten
dijonsenap
dill
dillfrö
djuphavskungsfisk
dragon
druvmust
druvsaft
druvsocker
durian
durumvete
durumvetegryn
durumvetemjöl
dyvelsträck
edamer
emmental
emmervete
enbär
enkornsvete
escarolesallat
espelettepeppar
europeisk hummer
europeisk langust
extra jungfruolivolja
farinsocker
fenknot
fetaost
fettreducerad kakao
fettreducerat kakaopulver
fikon
filtrerat vatten
fisk
fiskolja
fisksås
fjäderfä
fjäderfäkött
fjällröding
florsocker
flytande grädde
fläder
fläderblom
fläderbär
fläderbärsjuice
flädersirap
fläskkött
fontina
frisésallat
frukt
fruktjuice
fruktkärnmjöl
frö
fullkornsdurumvetemjöl
fullkornsgryn av durumvete
fullkornshavre
fullkornshavregryn
fullkornshavremjöl
fullkornskornmjöl
fullkornsmjöl
fullkornsråg
fullkornsrågmjöl
fullkornsspeltvetemjöl
fullkornsvete
fullkornsveteflingor
fullkornsvetekross
fullkornsvetemjöl
fänkål
fänkålsfrö
färsk grädde
färska ägg
färskost
fårkött
fårmjölk
fårost
förstekt lök
föränderlig tofsskivling
galanga
galiamelon
getkött
getmjölk
getost
ghee
gin
glasering
glasnudlar
glass
gluten
gojibär
goudaost
grahamsmjöl
grana padano
granatäpple
grapefrukt
grapefruktjuice
grenache noir
gris
grisbog
grisfett
grislever
grynsopp
grädde
gräddfil
gräddsås
gräslök
gråsej
grön chili
grön paprika
grön reine claude
grön vindruva
gröna linser
gröna oliver
gröna ärtor
grönkål
grönmynta
grönpeppar
grönsak
grönsaksblandning
grönsaksbuljong
grönsaksjuice
grönt te
guarana
guava
gul majs
gul paprika
gula linfrön
guldlax
gulfenad tonfisk
gult majsmjöl
gurka
gurkmeja
gurkört
gåslever
hackade tomater
hallon
hallonjuice
halloumi
halmslidskivling
hass-avokado
hasselnöt
hasselnötspasta
havre
havredryck
havreflingor
havrekli
havremjöl
havsabborre
havskatt
havskräfta
havsruda
havssallat
havssalt
havsål
havtorn
helmjölk
helmjölkspulver
hibiskus
hirs
hjortkött
hjortron
hjärtmusslor
honung
honungsmelon
humboldtbläckfisk
humle
hummer
hummus
hästkött
hårdost
inaktiv jäst
indianlax
indunstad mjölk
ingefära
ingefärapulver
is
isbergssallad
ister
jalapeñopeppar
japanskt jätteostron
jasminris
joderat havssalt
joderat salt
johannesbrödfrö
jordgubbe
jordgubbspuré
jordgubbssaft
jordnöt
jordnöt med skal
jordnötsmjöl
jordnötsolja
jordnötspasta
jordnötssmör
jordärtskocka
judasöra
jungfrulig sesamolja
jungfruolivolja
järnört
jäst
jättepumpa
kaffe
kaffirlime
kakao
kakaoböna
kakaokräm
kakaomassa
kakaopulver
kakaosmör
kaksmet
kalkon
kalkonbröst
kalkonkött
kalvkött
kamaboko
kammusslor
kamomill
kanel
kanin
kantarell
kapkummel
kapris
karamelliserad sockersirap
karamelliserade pekannötter
karamelliserat socker
kardemumma
kardon
karljohanssvamp
karré
kassiakanel
kastanj
katsuobushi
kefir
ketalax
ketchup
kex
kikärt
kikärtsmjöl
kinakål
kirschwasser
kiwifrukt
klibbris
kokosfett
kokosflinga
kokosgrädde
kokosmjöl
kokosmjölk
kokosnöt
kokosolja
kokossocker
kokosvatten
kokt ägg
kolasås
kolja
kolmule
kolsyrat källvatten
kolsyrat vatten
komjölk
koriander
korianderblad
korianderfrö
korinter
korn
kornflingor
kornmalt
kornmaltmjöl
kornmjöl
koshersalt
krabbor
krabbtaska
krokant
kronärtskocka
krossade tomater
krusbär
krutong
krydda
kryddblandning
kryddnejlika
kryddpeppar
kräftor
kummel
kummin
kumminfrön
kumquat
kvarg
kvitten
kyckling
kycklingbröst
kycklingbröstfilé
kycklingbuljong
kycklingfett
kycklingfilé
kycklingkött
kycklinglårkött
kycklingskinn
kyndel
källvatten
kärnmjölk
kål
kålrot
körsbär
körsbärspuré
körsbärstomat
körvel
kött
köttbuljong
köttbulle
köttfärssås
lagerblad
lake
lakrits
lamm
lammkött
lasagne
lavendel
lavendelblomma
laxolja
libbsticka
likör
limaböna
lime
limejuice
linfrömjöl
linfrön
linfröolja
lingon
lingonsylt
linguine
linser
linsmjöl
litchi
lodda
lupin
långfenad tonfisk
långkornigt ris
lök
lökpulver
lönnsirap
löpe
madeiravin
majonnäs
majrova
majs
majsflingor
majsgryn
majskärnor
majsmjöl
majsolja
majssirap
makadamianöt
makrill
makrillfilé
malt
maltmjöl
maltvinäger
malvasia
mandarin
mandarinskal
mandel
mandelpasta
mandelpulver
mango
mangold
mangopuré
maniok
maniokmjöl
mannagryn
mannagryn av vete
maraschino
margarin
marinad
marsalavin
marsipan
marulk
maräng
mascarpone
maskros
matcha
mate
mejeriprodukt
mejram
melass
mellanmjölk
melon
merlot
mikrobiell ostlöpe
mindre hälleflundra
mirabelle
mirepoix
mirin
miso
mjöl
mjölk
mjölkchoklad
mjölkfett
mjölkpulver
monastrell
morot
morotsjuice
morotspulver
mousserande vin
mozzarella
mungböna
mungbönskott
munster
muscovadosocker
muskot
muskotblomma
muskotnöt
must
mynta
mörk choklad
mörk rom
mört
müsli
nachos
namekotofsskivling
nejlikbroskskivling
nektarin
neufchâtel
nilabborre
nordhavsräka
nori
nougat
nudlar
nuoc mam
nypon
näringsjäst
nässlor
nätmelon
nöt
nötkött
nötköttsbuljong
nötköttsfett
nötlever
oliv
olivolja
olja
omelett
oraffinerat havssalt
oraffinerat salt
ost
ostpulver
ostronmussling
oxögonfisk
pajdeg
palmfett
palmhjärta
palmolja
palmsocker
palsternacka
panering
papaya
paprika
paprikapulver
paraguayo
paranöt
parmesan
passerade tomater
passionsfrukt
passionsfruktjuice
pasta
pastöriserad mjölk och grädde
pastöriserad skummjölk
pecorino
pekannöt
penne
peppar
pepparkaka
pepparmintolja
pepparmynta
pepparrot
pepperoni
perigordtryffel
persika
persikopuré
persilja
persimon
pesto
pilgrimsmussla
pimento
pinjenötter
pinot noir
piplök
piquillopaprika
pistaschmandel
pitabröd
plommon
pomelo
pomerans
portvin
potatis
potatisflingor
potatismjöl
potatismos
potatisstärkelse
provensalska örter
psylliumfröskal
puckellax
pumpa
pumpafrö
pumpafröolja
purjolök
puré
pärlgryn
päron
päronjuice
quinoa
rabarber
radicchiosallad
ramslök
raps
rapsolja
ravioli
regnbågsöring
remouladsås
ren
ricotta
ringblomma
ris
riskli
riskliolja
riskrisp
rismjöl
risnudlar
rissirap
risstärkelse
risvinäger
riven emmentalerost
robustakaffe
rom
romansallat
romersk kamomill
rooibos
roquefortost
rosellhibiskus
rosenböna
rosenvatten
rosmarin
rostad jordnöt
rosépeppar
rosévin
rotfrukt
rotpersilja
rotselleri
rucola
rund toppmurkla
russin
rybs
rädisa
räkor
råg
rågflingor
rågkli
rågmalt
rågmjöl
rågsurdeg
rårörsocker
råsocker
röd chili
röd currypasta
röd paprika
röd sumpkräfta
röd vindruva
röda kidneybönor
röda linser
röda vinbär
rödbeta
rödbetsjuice
rödkål
rödlök
rödspätta
rödvin
rödvinsvinäger
rökarom
rökt bacon
röllika
rönnbär
rörsocker
rörsockermelass
safflor
saft
sago
salami
sallad
salladslök
sallat
salolja
salt
saltlag
saltvattensfisk
salvia
sandräka
sardin
satsuma
sauce espagnole
sauternesviner
savojkål
schalottenlök
seitan
selleri
sellerifrö
senap
senapsfrö
senapspulver
sesam
sesamfrön
sesamolja
sesampasta
sheaolja
sheasmör
sherry
shiitakesvamp
sidfläsk
sill
sirap
sjötunga
skaldjur
skarpsill
skinka
skipjack-tonfisk
skummjölk
skummjölkspulver
skäggtorsk
smetana
smältost
smör
smörfett
smörgåskrasse
smörsopp
snabbkaffe
snigel
socker
sockerbeta
sockerlösning
sockerrör
sockersirap
sockerärt
sockrad kondenserad mjölk
sockrad kondenserad skummjölk
soja
sojaböna
sojabönsolja
sojamjöl
sojamjölk
sojasås
solros
solrosfrön
solrosolja
sommartryffel
spagetti
spannmål
spannmålsflingor
spannmålsmjöl
sparris
spekulatius
spelt
speltvetemjöl
spenat
spirulina
spiskummin
spiskumminfrön
squash
starkvin
stillahavskummel
stillahavstorsk
stjärnanis
strimmig havsabborre
stärkelse
stärkelse av majs
suckatcitron
sultanvindruva
sumak
surdeg
surimi
surkål
surmjölk
surmjölksprodukt
svamp
svart kardemumma
svart morot
svart morotsjuice
svart te
svart trumpetsvamp
svarta bönor
svarta oliver
svarta vinbär
svartkummin
svartkämpar
svartpeppar
svartrot
sviskon
svärdfisk
svål
sydcikoria
sylta
syltlök
sås
sötkörsbär
sötpotatis
sötsur sås
sötvattensfisk
tagliatelle
tahini
taleggio
tallblodriska
tamarind
tandbraxen
tapioka
tapiokamjöl
taro
te
tequila
thaichili
tilsiter
timjan
tofu
tomat
tomatjuice
tomatkött
tomatpuré
tomatsås
tonfisk
torkad citronjuice
torkad kokosnöt
torkad vitlök
torkat äpple
torrjäst
torsk
tranbär
tryffel
tång
tårta
vaktelägg
vallmo
vallmofrö
valnöt
valnötsolja
vanilj
vaniljglass
vaniljpulver
vaniljsocker
vaniljstång
vassle
vasslepulver
vatten
vattenkastanj
vattenkrasse
vattenmelon
vegetabilisk olja
vegetabiliska fetter
vegetabiliskt margarin
vermouth
vete
veteflingor
vetegluten
vetegroddar
vetekli
vetemalt
vetemaltmjöl
vetemjöl
vetestärkelse
vetesurdeg
vildris
vin
vinaigrette
vindruva
vinriska
vinsvinäger
vit balsamvinäger
vit böna
vit choklad
vit majs
vitfisk
vitkål
vitling
vitlök
vitlökspulver
vitlökspuré
vitpeppar
vitt majsmjöl
vitt ris
vitt rörsocker
vitt socker
vitt vin
vitvinsvinäger
vranac
västerbottensost
våffla
vårklynne
wakame
wasabi
williamspäron
worcestershiresås
yoghurt
yoghurtpulver
ytterfilé av gris
zinfandel
ägg
äggpulver
äggula
äggulepulver
äggvita
äkta kanel
älggräs
ängssyra
äppelcidervinäger
äppelmust
äppelpuré
äpple
ärt
ärtstärkelse
ättika
åttaarmad bläckfisk
ögonböna
öring
örter
örter och kryddor$names$),
    ('sw', $names$aiskrimu
aprikoti
asali
barafu
bata mzinga
biringanya
boga
brandi
chai
chenza
cheri
chlorella
chokoleti
choroko
chumvi
chungwa
dengu
divai
donge la unga
embe
hamira
jibini
jibini la mbuzi
jozi
kaa
kabichi
kahawa
kakao
karafuu
karanga
karoti
keki
kiazi kitamu
kitunguu
kitunguu saumu
konokono
korosho
kuku
kunde
kungumanga
limau
mafuta
mafuta ya kitani
mafuta ya mawese
mafuta ya mbegu za pamba
mafuta ya soya
magimbi
maharagwe
mahindi
majarini
maji
maji ya nazi
manjano
mascarpone
maziwa
maziwa ya soya
mbalungi
mbegu
mbegu za kitani
mchele
mdalasini
miwa
mkate
mkwaju
muhogo
mwani
nazi
ndimu
ndizi
ngano
ngisi
njegere
nyanya
oti
papai
pasta
pera
pilipili
poda ya kuoka
provolone
samaki
samli
shayiri
siagi
siagi ya karanga
siagi ya shea
soya
spaghetti
sukari
sukuma wiki
tambi
tangawizi
tango
tikitimaji
tilsiter
tofaa
tofu
tunda
uduvi
ufuta
ulezi
unga
uyoga
viazi
wanga
yai
zabibu
zeituni$names$),
    ('ta', $names$அகலிலை காரக்கீரை
அணிச்சல்
அதிமதுரம்
அமுக்கிரா
அயோடின் கலந்த உப்பு
அரிசி
அரிசி மாவு
அரிசித் தவிட்டு எண்ணெய்
அவரை
அவுரிநெல்லி
அஸ்பாரகஸ்
ஆட்டிறைச்சி
ஆட்டுப்பால் பாலாடைக்கட்டி
ஆப்பிள்
ஆப்பிள் சிடர் வினிகர்
ஆரஞ்சுச் சாறு
ஆலிவ் எண்ணெய்
ஆல்ஸ்பைஸ்
ஆளி விரை
இசப்கோல்
இஞ்சி
இஞ்சியணிச்சல்
இலைக்கோசு
இளநீர்
உப்பு
உருளைக்கிழங்கு
உலர்திராட்சை
ஊறுகாய் வெங்காயம்
எண்ணெய்
எம்மன்டல்
எலுமிச்சைச்சாறு
எள்
ஏலம்
ஐயோலி
கசகசா
கடற்பாசி
கடலை மாவு
கடலையெண்ணெய்
கடுகு
கணவாய்
கணவாய் மீன்
கத்தரி
கத்தி மீன்
கருப்பு அரிசி
கருப்பு ஏலக்காய்
கரும்பு
கருவா
கறி
கறுக்காடி
கறுவா
கற்றாழை
கல் இறால்
கல்யாணப் பூசணி
களவா
கள்ளி
காடைக்கண்ணி
காட்டுப் பூண்டு
கானாங்கெளுத்தி
காப்பி
காராமணி
கார்னரோலி
காளான்
கினோவா
கிராம்பு
கிளைக்கோசு
குடைமிளகாய்
குளிர்களி
குளுக்கோசு
குஸ்குஸ்
கெஃபிர்
கெச்சப்
கெபேர்னெட் சுவிக்னோன்
கேரட் சாறு
கொடுவா மீன்
கொட்டை
கொண்டைக் கடலை
கொத்தமல்லி
கொத்துப்பேரி
கொய்யாப் பழம்
கோஜி பெர்ரி
கோதுமை
கோழி
சதகுப்பி
சமையல் சோடா
சர்க்கரை பாதாமி
சர்க்கரைப் பொடி
சவ்வரிசி
சாக்கலேட்
சால்மன் மீன்
சிகப்பு முள்ளங்கி
சிங்கி இறால்
சின்ன வெங்காயம்
சின்பான்டெல்
சிவப்பு அரிசி
சிவப்பு திராட்சை மது
சிவரிக்கீரை
சீனி
சீமைப் பனிச்சை
சீரகம்
சுவைச்சாறு
சூரியகாந்தி விதை
செந்தட்டி
சென்னாக்கூனி
செம்பனை எண்ணெய்
செம்பருத்தி
செர்ரி
சேம்பு
சோடா நீர்
சோயா அவரை
சோயா சுவைச்சாறு
ஜாதிக்காய்
ஜின்
டெக்கீலா
டோஃபூ
தக்காளி
தட்டை மொச்சை
தர்ப்பூசணி
தினை
திராட்சை
திருநீற்றுப்பச்சை
தூய நல்லெண்ணெய்
தென்னை சர்க்கரை
தேங்காயெண்ணெய்
தேங்காய்
தேங்காய்ப்பால்
தேசிப்பழம்
தேநீர்
தேன்
தேள் மீன்
தோடை
நண்டு
நத்தை
நபா இலைக்கோசு
நரந்தம்
நரந்தம் புல்
நல்லெண்ணெய்
நாகப்பழம்
நாச்சோ
நார்வே கல் இறால்
நிலக்கடலை
நீர்
நீற்றுப்பூசணி
நூடுல்ஸ்
நெத்திலி
நெய்
நெளிகோதுமை
நொதியேறாப் பழச்சாறு
பசலிப்பழம்
பசலை கீரை
பசும் தேநீர்
பசும் நூல்கோல்
பச்சை அவரை
பச்சை மிளகாய்
பட்டன் காளான்
பட்டாணி
பனிக்கட்டி
பன்னீர்
பன்றி இறைச்சி
பப்பாளி
பயறு
பரட்டைக்கீரை
பரல் கிளிஞ்சல் காளான்
பருத்தி விதை எண்ணெய்
பழம்
பழுப்பு அரிசி
பாசுமதி
பாலாடை
பாலாடைக்கட்டி
பால்
பால் பொருள்
பாஸ்தா
பிசைந்த மாவு
பிராந்தி
பிளாக் டீ
புதினா
புரோக்கோலி
புல்லரிசி
புளி
புளிங்காடி
புளியாரைக் கீரை
பூசணி
பூசணி விதை
பூண்டு
பெருங்காயம்
பெருஞ்சீரகம்
பெரும்பாளைக் கீரை
பேரிக்காய்
மக்காச்சோளம்
மஞ்சள்
மஞ்சள் முள்ளங்கி
மஞ்சள்தூவி சூரை
மதுவம்
மயோனெய்சு
மரவள்ளி
மரவள்ளிக்கிழங்கு மாவு
மல்லிகை அரிசி
மாச்சில்லு
மாட்சா
மாப்பொருள்
மாம்பழம்
மாவு
மிளகுக்கீரை
மீன்
முட்டை
முட்டைக்கோசு
முயல் இறைச்சி
முள் முட்டைக்கோசு
முள்ளங்கி
மூங்கில் குருத்து
மைசூர்ப் பருப்பு
மோர்
ரவை
ராப்சீட் எண்ணெய்
ராஸ்பெரி
ரோசுமேரி
லாவெண்டர்
லீக்ஸ்
வயல் கடுகு
வரிச்சூரை
வற்றாளை
வாஃப்பில்
வாதுமைக் கொட்டை
வான்கோழி
வாற்கோதுமை
வாலைவடி நீர்
வாழைப்பழம்
வித்து
விளச்சிப்பழம்
விளிம்பிப்பழம்
வெங்காயத்தாள்
வெங்காயம்
வெண்குடைக் காளான்
வெண்ணிலா சர்க்கரை
வெண்ணெய்
வெதுப்பி
வெந்தயம்
வெனிலா
வெல்லப்பாகு
வெள்ளை அரிசி
வெள்ளைக்கால் இறால்
வைன்
வோக்கோசு
ஸ்பாகெட்டி
ஸ்பெல்ட்$names$),
    ('th', $names$กระวาน
กระเจี๊ยบเปรี้ยว
กระเทียม
กระเทียมต้น
กลูเต็น
กลูโคส
กล้วย
กวารานา
กอร์กอนโซลา
กะทิ
กะหล่ำดอกเจดีย์
กะหล่ำดาว
กะหล่ำปม
กะหล่ำปลี
กะหล่ำปลีม่วง
กั้ง
กากน้ำตาล
กาชา
กานพลู
กาม็องแบร์
กาแฟ
กาแฟอะแรบิกา
กาแฟโรบัสตา
กีนัว
กีวี
กุสกุส
กุ้งกุลาดำ
กุ้งขาว
กุ้งฝอย
กุ้งมังกร
กุ้งแดง
ขนมปัง
ขนมปังขิง
ขมิ้น
ขิง
ขึ้นฉ่าย
ข้าว
ข้าวกล้อง
ข้าวกล้องแดง
ข้าวบาร์เลย์
ข้าวฟ่าง
ข้าวสาลี
ข้าวหอมมะลิ
ข้าวเหนียว
ข้าวโพด
ข้าวโอ๊ต
ข้าวไรซ์เบอร์รี
ข้าวไรย์
คมบุ
ครีม
ครูตง
คลีเมนไทน์
คอร์นฟลาวเวอร์
คะน้า
คัตสึโอบูชิ
คามาโบโกะ
คำฝอย
คีเฟอร์
คุกกี้โด
ฆาลาเปญโญ
ฆี
งา
จันทน์เทศ
ชบา
ชะเอมเทศ
ชา
ชาดำ
ชาร์ดอแน
ชาเขียว
ชิโปตเล
ช็อกโกแลต
ซอร์เรล
ซอส
ซอสมะเขือเทศ
ซอสวุร์สเตอร์เชอร์
ซอสเบชาแมล
ซอสเบอาร์น
ซอสเปรี้ยวหวาน
ซอสแอ็สปาญอล
ซาลามี
ซีอิ๊ว
ดาร์กช็อกโกแลต
ตะไคร้
ตัลยาเตลเล
ถั่ว
ถั่วงอก
ถั่วปากอ้า
ถั่วลันเตา
ถั่วลิสง
ถั่วหัวช้าง
ถั่วอาซูกิ
ถั่วเขียว
ถั่วเหลือง
ถั่วแขก
ทาฮีนี
นม
นมขาดมันเนย
นมข้นจืด
นมผึ้ง
นมเปรี้ยว
นาโช
นูกา
น้ำ
น้ำกลั่น
น้ำดอกไม้เทศ
น้ำตาล
น้ำตาลทรายขาว
น้ำตาลปี๊บ
น้ำตาลแดง
น้ำตาลไอซิ่ง
น้ำนมโค
น้ำผึ้ง
น้ำมัน
น้ำมันข้าวโพด
น้ำมันงา
น้ำมันดอกคำฝอย
น้ำมันดอกทานตะวัน
น้ำมันถั่วเหลือง
น้ำมันปลา
น้ำมันปาล์ม
น้ำมันพืช
น้ำมันมะกอก
น้ำมันรำข้าว
น้ำมันวอลนัต
น้ำมันอาร์แกน
น้ำมันเมล็ดฝ้าย
น้ำมันเมล็ดองุ่น
น้ำมันเรพซีด
น้ำมันไก่
น้ำส้ม
น้ำส้มสายชู
น้ำองุ่น
น้ำองุ่นแดง
น้ำเกรปฟรูต
น้ำเกลือเข้มข้น
น้ำเชื่อม
น้ำเชื่อมข้าวโพด
น้ำเชื่อมอะกาเว
น้ำเต้าหู้
น้ำแข็ง
น้ำแคร์รอต
น้ำแอปเปิล
บรอกโคลี
บรั่นดี
บรี
บรีย็อช
บรีเดอโม
บลูชีส
บลูเบอร์รี
บักวีต
บัตเตอร์นัตสควอช
บัตเตอร์มิลค์
บาสมาตี
บาแก็ต
บิสกิต
บีตน้ำตาล
บีตรูต
ปลา
ปลากระโทงดาบ
ปลากะพงข้างปาน
ปลากะพงแม่น้ำไนล์
ปลาค็อด
ปลาค็อดแอตแลนติก
ปลาซาร์ดีนยุโรป
ปลาทูน่า
ปลาทูน่าครีบยาว
ปลาทูน่าครีบเหลือง
ปลาน้ำจืด
ปลาน้ำเค็ม
ปลาพอลล็อกอะแลสกา
ปลาเก๋า
ปลาเพิร์ชยุโรป
ปลาเรนโบว์เทราต์
ปลาเฮร์ริง
ปลาแซลมอน
ปลาแซลมอนซ็อกอาย
ปลาแซลมอนแอตแลนติก
ปลาแมกเคอเรล
ปลาโอแถบ
ปวยเล้ง
ปันนาค็อตตา
ปาปริก้า
ปาร์มีจาโนเรจจาโน
ปู
ปูว์เร
ผงฟู
ผลิตภัณฑ์นม
ผักกาดก้านขาว
ผักกาดขาว
ผักกาดหอม
ผักชี
ผักชีลาว
ผักชีล้อม
พริก
พริกขี้หนู
พริกชี้ฟ้า
พริกปิกิโย
พริกหยวก
พริกแกง
พริกไทย
พรุน
พลับ
พาซนิพ
พาสตา
พิสตาชิโอ
พีตา
ฟงด็อง
ฟรอมาฌบล็อง
ฟะรีกะฮ์
ฟักทองอเมริกัน
ฟักเขียว
ฟูร์มด็องแบร์
มหาหิงคุ์
มอซซาเรลลา
มอนเตอเรย์แจ็ก
มอลต์
มะกรูด
มะขาม
มะนาว
มะม่วง
มะละกอ
มะเขือยาว
มะเขือเทศ
มะเขือเทศราชินี
มะเฟือง
มัตจะ
มันฝรั่ง
มันฝรั่งบด
มันสำปะหลัง
มันหมู
มันเทศ
มัสการ์โปเน
มัสตาร์ด
มัสตาร์ดดีฌง
มายองเนส
มาร์ซิแพน
มินต์
มิริง
มิลค์ช็อกโกแลต
มิโซะ
มีมอแล็ต
มีร์ปัว
มึนสเตอร์ชีส
มูสลี
ยาร์โรว์
ยิน
ยีสต์
ยีหร่า
ราวีโอลี
รีกอตตา
ร็อกฟอร์
ลาซัญญา
ลาร์ดง
ลาเวนเดอร์
ลิงกวีเน
ลินซีด
ลิ้นจี่
ลูกจูนิเปอร์
ลูกชิ้น
ลูกซัด
ลูกเกด
ลูกเดือย
ลูกแพร์
ลูพิน
ล็อบสเตอร์
วอลนัต
วอเตอร์เครส
วะกะเมะ
วาซาบิ
วานิลลา
วาฟเฟิล
วุ้นเส้น
ว่านหางจระเข้
สตรอว์เบอร์รี
สปาเกตตี
สะระแหน่
สาหร่าย
สาหร่ายสไปรูลินา
สาเก
สเปียร์มินต์
สแมตานา
ส้ม
ส้มจี๊ด
ส้มซัตสึมะ
ส้มซ่า
หน่อไม้
หมึกกระดอง
หมึกกระดองลายเสือ
หมึกกล้วย
หมึกฮัมโบลต์
หอมจีน
หอมต้นเดี่ยว
หอมหัวใหญ่
หอมแดง
หอย
หอยทาก
หอยนางรม
หอยลาย
หอยแครง
หางนม
องุ่น
อบเชย
อบเชยจีน
อบเชยลังกา
ออลสไปซ์
อัปแซ็งต์
อัลมอนด์
อัลยอลี
อาร์ทิโชก
อ้อย
ฮอปส์
ฮัมมัส
ฮาลูมี
ฮ่วยซัว
เกรปฟรูต
เกลือ
เกลือสมุทร
เกลือเสริมไอโอดีน
เกล็ดขนมปัง
เกล็ดข้าวสาลี
เกล็ดข้าวโอ๊ต
เกอแนล
เครป
เครย์ฟิช
เครื่องปรุงรส
เค้ก
เชดดาร์ชีส
เชอร์รี่
เซาเออร์เคราท์
เซโมลินา
เตกิลา
เต้าหู้
เทียนตากบ
เทียนแดง
เท็งกาซุ
เนย
เนยถั่วลิสง
เนยเชีย
เนยเทียม
เนยแข็ง
เนยแข็งกงเต
เนยแข็งกรูว์แยร์
เนยแข็งก็องตาล
เนยแข็งตาเลจโจ
เนยแข็งลีวาโร
เนยแข็งเคาดา
เนยแข็งเนอชาแตล
เนยแข็งเอ็มเมินทาล
เนยแข็งโบฟอร์
เนยโกโก้
เนยใส
เนื้อกระต่าย
เนื้อปลาบด
เนื้อสัตว์ปีก
เบคอน
เบลอโดแวร์ญ
เปนเน
เปปเปอร์มินต์
เปสโต
เปอตีเบอร์
เปโกรีโน
เผือก
เพปเพอโรนี
เพรียงหัวหอม
เฟตา
เมล็ด
เมล็ดชีอา
เมล็ดทานตะวัน
เมล็ดฝิ่น
เมล่อน
เมอแร็งก์
เมิงสแตร์ชีส
เม็ดผักชี
เรดเลสเตอร์
เรอบลอชง
เส้นก๋วยเตี๋ยว
เห็ด
เห็ดนางรม
เห็ดพอร์ชินี
เห็ดฟาง
เห็ดสนแดง
เห็ดหูหนู
เฮเซลนัต
แก่นตะวัน
แคนตาลูป
แคบหมู
แครนเบอร์รี
แครมแฟร็ช
แคร์รอต
แตงกวา
แตงโม
แบล็กเบอร์รี
แป้ง
แป้งข้าวโพด
แป้งธัญพืช
แป้งประกอบอาหาร
แป้งมันฝรั่ง
แป้งมันสำปะหลัง
แป้งสาลี
แป้งโด
แยมลิงงอนเบอร์รี
แรสเบอร์รี
แห้วทรงกระเทียม
แอปเปิล
แอปเปิลอบแห้ง
แอพริคอต
แอร์บเดอพรอว็องส์
โกโก้แมส
โชริโซ
โซดา
โนริ
โบราจ
โปรโวโลเน
โป๊ยกั้ก
โรสแมรี
ใบกระวาน
ไก่
ไก่งวง
ไขมันเนย
ไข่
ไข่ขาว
ไข่ต้ม
ไข่นกกระทา
ไข่เจียว
ไข่แดง
ไซเดอร์
ไวต์ช็อกโกแลต
ไวน์
ไอศกรีม$names$),
    ('tl', $names$abelyana
aioli
alak
alga
almondigas
apulid
apyo
arnibal
asin
asukal
bacon
bakalaw
balanoy
balatinaw
balimbing
bawang
bayabas
bermut
bigas
biskwit
bluberi
brioche
brokoli
bunga
buto
chicharon
citrus
crêpe
dahon ng laurel
dalandan
dilis
dinurog na patatas
esparago
espinaka
feta
gabi
garbansos
gata
gatas
gatas na ebaporada
gawgaw
haras
harina
harina ng bigas
hummus
instant na kape
isda
ispageti
itlog
jalapeño
kabute
kalabasa
kamatis
kamote
kamoteng-kahoy
kanela
kaningag
kape
karot
katas ng mansanas
keso
keso de bola
ketsap
keyk
komino
kranberya
kuhol
kumquat
kundol
kuneho
kuskus
labanos
langis
langis ng niyog
langis ng oliba
lapu-lapu
lasagne
letsugas
likorisa
linga
liyempo
longganisa
luya
luyang-dilaw
lychee
mais
malagkit
mani
manok
mansanas
mantekilya
mantika ng baboy
margarina
matcha
mate
mayonnaise
melon
menta
merengge
merlusa
mirasol
mirin
miso
monggo
moskada
mozzarella
muskabado
müesli
nektarina
niyog
obena
paayap
pabo
pakwan
papaya
paprika
parmigiano-reggiano
pasas
pasta
patani
patatas
pecorino
peras
pesto
petsay
pinyon
pita
prambuwesas
presas
pula ng itlog
pulot-pukyutan
pusit
quinoa
repolyo
ricotta
sabaw ng karne
saging
sago
salami
sampalok
sarsa
sarsang béchamel
sarsang espagnole
sauerkraut
sawsawang maanghang
sebada
seresa
sibuyas
sidra
sili
siling labuyo
siling-pula
sitaw
sorbetes
sotanghon
suka
surimi
talaba
talong
tambakol
tanglad
tapay
tinapay
toge
tokwa
torta
toyo
trigo
trutsa
trutsang bahaghari
tsitsaro
tsokolate
tubig
tubig-rosas
tubo
tulya
ubas
ubod
unsoy
utaw
wasabi
yelo$names$),
    ('tr', $names$absent içkisi
acı bakla
acı biber
acı sos
adaçayı
agave şurubu
ahtapot
aioli
akıtma
alabalık
alabaş
amaretto
ananas
ananas suyu
ananas şurubu
antep fıstığı
antep fıstığı içi
ançuez
arabica kahvesi
ardıç meyvesi
argan yağı
armut
armut suyu
arpa
arpa unu
arpa yarması
arpacık soğanı
arı sütü
ashwagandha
aspik
aspir
aspir yağı
at eti
ateş fasulyesi
atlantik morinası
atlantik somonu
avokado
ayva
ayçiçek yağı
ayçiçeği çekirdeği
ayı sarımsağı
badem
badem ezmesi
baget ekmek
bakla
bal
bal kabağı
balzamik sirke
balık
balık yağı
bambu filizi
barbunya
basmati pirinci
bayır turpu
beaufort peyniri
bektaşi üzümü
belçika hindibası
berlam
beyaz mısır
beyaz peynir
beyaz ton balığı
beyaz çikolata
beyaz şarap
beyaz şeker
beze
bezelye
beşamel sos
biber
biberiye
bisküvi
bitkisel yağ
bitter çikolata
brendi
brie
brioche
brokoli
brüksel lahanası
buharlaştırılmış süt
bulgur
buz
buğday
buğday unu
béarnaise sosu
börülce
böğürtlen
cam erişte
ceviz
cheddar
chia tohumu
chipotle
chlorella
cin
civanperçemi
comté peyniri
crème fraîche
darı
defne yaprağı
demirhindi
deniz marulu
deniz tarağı
deniz tuzu
dereotu
dijon hardalı
dil balığı
dolma biber
domates
domates sosu
domates suyu
domuz derisi
domuz eti
domuz göbeği
domuz pastırması
domuz yağı
dondurma
durum buğdayı
durum buğdayı irmiği
edam peyniri
ekmek
ekmek mayası
ekşi maya
ekşi süt
elma
elma suyu
elma şarabı
emmental peyniri
enginar
erik
espagnole sosu
et
et suyu
fasulye
fener balığı
fesleğen
firik
fortifiye şarap
frenk soğanı
fındık
fındık yağı
fıstık ezmesi
galeta unu
galya kavunu
gamay üzümü
geyik eti
glüten
gofret
gouda peyniri
gravyer peyniri
greyfurt
greyfurt suyu
guarana
gökkuşağı alabalığı
gölevez
gül suyu
hamsi
hamur
hardal
hardal tohumu
hatmi çiçeği
havarti
havuç
havuç suyu
hayvansal yağ
hazır kahve
haşhaş tohumu
hellim
helvacı kabağı
hibiskus
himalaya tuzu
hindi
hindi eti
hindi göğsü
hindiba
hindistan cevizi
hindistan cevizi suyu
hindistan cevizi sütü
hindistan cevizi yağı
hodan
humboldt kalamarı
humus
hurma
incir
inek sütü
irmik
iskenderiye misketi
istakoz
istavrit
istiridye
jalapeño
jumbo karides
kabak
kabak çekirdeği
kabartma tozu
kahve
kahverengi şeker
kaju
kakao
kakao kitlesi
kakao tozu
kakao yağı
kakao çekirdeği
kakule
kalamar
kalamata zeytini
kamaboko
kamkat
kanola
kanola yağı
kara mürver
karabiber
karabuğday
karahindiba
karalahana
karanfil
karides
karite yağı
karpuz
katsuobushi
kavak mantarı
kavrulmuş yer fıstığı
kavun
kavuzlu buğday
kavılca buğdayı
kaynak suyu
kayısı
kayısı çekirdeği
kefir
kek
kekik
kekreyemiş reçeli
kerevit
kereviz
kereviz kökü
kesmik
kestane
keten tohumu
keten yağı
ketçap
keçi eti
keçi peyniri
keçi sütü
kimyon
kinoa
kiraz
kivi
kişniş
kolza yağı
kombu
koyun eti
koyun peyniri
koyun sütü
krema
krokan
kruton
kupes
kuru üzüm
kuruyemiş
kuskus
kuzu
kuzu eti
kuzugöbeği
kuş üzümü
kuşburnu
köfte
kök sebze
köpüklü şarap
köri tozu
kümes hayvanları
küçük beyaz soğan
kılıç balığı
kırlangıç balığı
kırmızı biber
kırmızı lahana
kırmızı mercimek
kırmızı pirinç mayası
kırmızı soğan
kırmızı şarap
kızılcık
kızılgöz
kış soğanı
kōji
lahana
langres peyniri
lavanta
lazanya
levrek
likör
limon
limon suyu
limonata
limoncello
liçi
madeira şarabı
makarna
malt
mandalina
mango
mantar
manyok
margarin
marsala şarabı
marul
mascarpone
maté
mavi kantaron
mavi küflü peynir
mavi midye
mavi çemenotu
maya
maydanoz
mayonez
mayıs papatyası
maça çayı
melas
melisa
mercanköşk
mercimek
mersin yaprağı
meyan
meyve
mezgit
midye
milano lahanası
mirin
mirpua
misket limonu
miso
monterey jack
morina
mozzarella
muskat
muz
mürekkep balığı
müsli
mısır
mısır nişastası
mısır yağı
mısır şurubu
mığrı
nachos
nane
nar
narenciye
nektarin
nişasta
nohut
nori
nuga
omlet
orkinos
palm yağı
pamuk yağı
papatya
papaya
parmesan peyniri
patates
patates nişastası
patates püresi
patlıcan
pavurya
pazı
penne
pepperoni
perigord trüfü
pesto
petibör
peynir
peynir altı suyu
peynir altı suyu tozu
peynir mayası
piramit karnabahar
pirinç
pirinç eriştesi
pirinç unu
pisi balığı
pita
portakal
portakal kabuğu
portakal suyu
porto şarabı
pudra şekeri
püre
pırasa
rafadan yumurta
ravent
ravioli
rezene
ricotta
roka
rokfor peyniri
rooibos
roze
sade yağ
sakız kabağı
salam
salamura
salatalık
salers peyniri
salyangoz
sardalya
sarı mısır
sarı yüzgeçli orkinos
sarımsak
sarımsak tozu
satsuma
sebze
seitan
semillon
sherry
sichuan biberi
sinarit
sirke
siyah zeytin
siyah çay
siyez
smetana
soda
somon
sos
soya
soya küspesi
soya sosu
soya sütü
soya unu
soya yağı
soğan
soğan tozu
soğuk sıkım susam yağı
spagetti
spirulina
su
su teresi
su yosunları
sultani bezelye
sultaniye üzümü
sumak
surimi
susam
susam yağı
süt
süt reçeli
süt tozu
süt yağı
sütlü çikolata
sığır eti
tagliatelle
tahin
tahıl unu
tapyoka
tarhun
tarçın
tatlı patates
tatlı su balığı
tatlı su gelinciği
tatlı su levreği
tavuk
tavuk eti
tavuk göğsü
tavuk yumurtası
tavşan eti
tekila
tere
tereyağı
tilsiter
tofu
tohum
trakonya
trüf mantarı
turp
turunç
tuz
tuzlu su balığı
un
uskumru
vanilya
vanilyalı dondurma
vasabi
vermut
vinaigrette
waffle
wakame
worcestershire sosu
yaban mersini
yabani havuç
yapışkan pirinç
yasemin pirinci
yayıkaltı
yazılı orkinos
yağ
yağsız süt tozu
yengeç
yenibahar
yer elması
yer fıstığı
yeşil erik
yeşil fasulye
yeşil mercimek
yeşil soğan
yeşil zeytin
yeşil çay
yoğurt
yulaf
yulaf ezmesi
yumurta
yumurta beyazı
yumurta mantarı
yumurta sarısı
yumurta tozu
yıldız anason
yıldız meyvesi
zencefil
zencefilli kek
zerdeçal
zeytin
zeytin yaprağı
zeytinyağı
zinfandel
çam fıstığı
çapak balığı
çarkıfelek meyvesi
çavdar
çavdar unu
çay
çaça
çemen otu
çeri domates
çeşni
çikolata
çilek
çin lahanası
çorizo
çörek mantarı
ördek
üzüm
üzüm suyu
ıspanak
ısırgan otu
şalgam
şampanya
şarap
şeftali
şeker
şeker hamuru
şeker kamışı
şeker pancarı
şeker şurubu
şerbetçi otu
şeytantersi
şiraz üzümü
şurup$names$),
    ('uk', $names$абонданс
абрикос
абрикосове пюре
абрикосове ядро
абсент
авокадо
авокадо хасс
авокадова олія
адзукі
азіаго
айолі
амарето
ананас
анчоус європейський
анчоуси
анісова олія
апельсин
апельсиновий сік
арахіс
арахісова олія
арахісова паста
арганова олія
артишок іспанський
аурикулярія вухоподібна
ашваганда
аґрус
бавовняна олія
базилік духмяний
баклажан
бальзамічний оцет
бамбук
бамія
банан
баранина
басматі
батат
батун
беарнський соус
безе
бекон
бенінказа
бешамель
блакитні сири
бле-де-жекс
блю де овернь
боби мунг
бобові культури
бодян справжній
бок-чой
болоньєзе
бопс великоокий
борошно
борошно з пшениці твердих сортів
борошно зернове
борошно кукурудзяне
борошно пшеничне
бофор
браунколь
бренді
бринза
броколі
брусничне варення
брюссельська капуста
брі
бріош
бузина чорна
буйволине молоко
булгур
бульйон
буряк
буряковий сік
буряковий цукор
біб кінський
біле вино
білий гриб
білий цукор
білий шоколад
бісквіт
вакаме
ваніль
ванільне морозиво
ванільний цукор
варене яйце
васабі
вафлі
великий суходільний краб
вербена лікарська
вермут
вермішель
вершки
вершкове масло
вестерботтенський сир
вина кріплені
вино
виноград
виноградний сік
вишня
вода
водорості
волошка синя
вранац
вустерський соус
вівсяне молоко
вівсяні пластівці
вігна китайська
вінегрет
гадючник в'язолистий
газована вода
гаме
гарбуз
гарбуз велетенський
гарбуз мускатний
гарбуз хоккайдо
гарбузова олія
гауда
гвоздика
глюкоза
глютен
горбуша
горох
горіх
горіх волоський
горіхова олія
гострий соус
грана падано
гранат
грейпфрут
грейпфрутовий сік
гренаш
гречана каша
гречане борошно
гречка
гриб
грильяж
груша
грушевий сік
грюєр
грінки
гуарана
гуньба блакитна
гуньба сінна
гігантська устриця
гірчиця
деревій звичайний
джерельна вода
джин
дистильована вода
домашній сир
дріжджі
дульсе-де-лече
дуріан
діжонська гірчиця
едам
емменталь
еспаньйол
жасминовий рис
жир рослинний
жито
жовток
журавлина
зелена цибуля
зелений чай
зерна куміна
зморшок їстівний
знежирене молоко
зубань звичайний
зіра
йодована сіль
кабачок
каберне совіньйон
каберне фран
кава
кава аравійська
кавун
какао-боби
какао-олія
какао-порошок
калган
кальмари
камабоко
камамбер
камбала європейська
канталуп
канталь
кантар
капуста
капуста білоголова
капуста пекінська
капуста романеско
капуста савойська
капуста червоноголова
каракатиця
карамбола
карамельний сироп
кардамон
кариньян
картопля
картопляне пюре
картопляний крохмаль
карі
кацуобусі
каштан
квасоля звичайна
квашена капуста
кедрові горішки
кета
кетчуп
кефір
кисло-солодкий соус
кисломолочний продукт
китайський ямс
кишмиш
клейкий рис
клементин
кмин
кнелі
козяче м'ясо
козяче молоко
козячий сир
кокос
кокосова вода
кокосове масло
кокосове молоко
кокосовий цукор
кольрабі
конина
конте
коренеплоди
коринка
кориця
коричневий рис
коричневий цукор
коров'яче молоко
коріандр
кошерна сіль
краби
крем-фреш
креп
крес-салат
кролятина
кроляча печінка
кропива
кротен-де-шавіньоль
крохмаль
кріп
кукурудза
кукурудзяна олія
кукурудзяний крохмаль
кукурудзяний сироп
кульбаба
кумкват
кунжут
кунжутна олія
курка
куркума
кус-кус
ківі
кіноа
кірш
лаванда
лаврак
лавровий лист
лазанья
лайм
лакриця
лангр
латук
лимон
лимонад
лимонна цедра
лисичка справжня
лляна олія
лопух
лосось атлантичний
любисток лікарський
люпин
лящ
ліваро
лід
лікер
лімончело
лінґвіне
лічі
м'ясо
м'ята
м'ята кучерява
м'ята перцева
маасдам
мадера
майонез
майоран
мак
мака перуанська
макаронні вироби
мальбек
мальвазія
манго
мангольд
мандарин
мандарин уншіу
манна крупа
маніок
маракуя
мараскіно
маргарин
маринована цибуля
марой
марсала
марципан
маскарпоне
маслюк звичайний
маслюк зернистий
мате
маточне молочко
маття
мацис
мед
меляса
меліса лікарська
мергези
мерланг
мерло
мигдаль
минтай далекосхідний
минь річковий
мласкавець салатний
мойва
молоко
молочний жир
молочний шоколад
молочні продукти
молюск
морб'є
морква
морквяний сік
морозиво
морошка
морська риба
морська сіль
морський вугор звичайний
морський півень жовтий
морський салат
морський чорт
морські водорості
морські гребінці
моцарела
мурведр
мускатний горіх
мусковадо
мюнстер
мюслі
мідія середземноморська
мідія чилійська
мідія їстівна
мідії
мімолет
мірпуа
мірін
місо
нагідки лікарські
настурція лікарська
насіння
насіння гарбуза
насіння коріандру
насіння льону
насіння чіа
начос
неаполітанські вафлі
нектарин
нерафінована кунжутна олія
нерка
норі
нуга
нут
ньошатель
обліпиха звичайна
овес
овече молоко
овочевий перець
огірок
огірочник лікарський
ожина
окунь звичайний
окунь нільський
окунь смугастий
оленятина
оливкова олія
олія
олія виноградних кісточок
олія дерева ши
омар
омар європейський
омлет
опеньок луговий
орегано
оссо-іраті
оцет
оцет спиртовий
пагель
палтус чорний
пальмова олія
пальмовий цукор
палія арктична
панна котта
паніровка
папая
паприка
пармезан
паростки бамбуку
паростки вігни
пастернак
пекарний порошок
пекоріно
пенне
пепероні
перець білий
перець духмяний
перець еспелетт
перець каєнський
перець чорний
перець чорний мелений
перлова крупа
песто
петрушка
печериця садова
пивні дріжджі
плеврот черепичастий
плітка звичайна
подорожник
подорожник ланцетолистий
полба
помадка
померанець
помідор
пон-л'евек
портвейн
пошип
примітиво
приправа для піци
прованські трави
проволоне
пряжене масло
прісноводні риби
пструг
пструг райдужний
птиця
путасу північна
пшениця
пшениця тверда
пшоно
пюре
пікша
пім'єнто
піно нуар
піта
равлик
равіолі
раклет
реблошон
ред лестер
редька
ремулад
риб'ячий жир
риба
риба-меч
рижик смачний
рис
рисова вермішель
рисова олія
рисове борошно
рисовий оцет
робуста
родзинки
рожеве вино
рожевий перець
розмарин
розчинна кава
ройбуш
рокамадур
рокфор
ромашка лікарська
ропа
рослинні жири й олії
рукола
рідкий дим
рікота
ріпак
ріпакова олія
річкові раки
саго
сайда
салака
салямі
сардина європейська
сафлор красильний
сафлорова олія
сейтан
селера
семоліна
семільйон
сен-нектер
сент-мор-де-турен
серцевина пальми
сидр
сир
сир з овечого молока
сироватка
сироп
сироп з агави
сичуанський перець
сичужок
сколотини
скумбрія атлантична
слива
смалець
сметана
сніжний гриб
солод
солія звичайна
соняшник
соняшникова олія
соняшникове насіння
сотерн
соус
сочевиця
соя
соєва олія
соєва пульпа
соєве молоко
соєвий соус
спагеті
спаржа
спекулаас
спельта
ставрида
стручкова квасоля
сумах
суниці садові
сурімі
сусло
сухе молоко
суґо
сіль
таледжіо
тальятеле
тамаринд
тапіока
таро
тархун
тахіні
тваринні жири
текіла
темний сироп
терте какао
тефтелі
томатне пюре
топінамбур
тофу
тростинний цукор
трояндова вода
трюфель літній
трюфелі
тріска
тріска атлантична
тунець
тунець жовтоперий
тунець смугастий
турнепс
тільзитер
тістечко
тісто
тісто для печива
устриця
фенхель
фета
флердоранж
фонтіна
французький багет
фрукт
фруктовий сік
фукус
фундук
фунчоза
фурм д'амбер
фурм-де-монбрізон
фініки
хаварті
халапеньйо
халлумі
харчові дріжджі
хек тихоокеанський
хек європейський
херес
хлорела
хліб
хміль
холодець
хрін звичайний
хумус
хурма
цибуля
цибуля ведмежа
цибуля-порей
цибуля-різанець
цибуля-шалот
цикорій салатний
цитрон
цитрус
цукор
цукрова пудра
цукрова тростина
цукровий буряк
чай
часник
чебрець
чеддер
червона цибуля
червоне вино
червоний перець
черешня
чипотле
чорна смородина
чорний кардамон
чорний чай
чорний шоколад
чорниця
чорноока квасоля
чорнослив
чорізо
шавлія
шампанське
шардоне
шипшина
шкварки
шоколад
шпинат городній
шпрот європейський
шримс звичайний
щавель кислий
яблуко
яблучний оцет
яблучний сік
ягнятина
яйце
ялівець
ялівець звичайний
ячмінно-солодовий сироп
ячмінь
яєчна паста
яєчний білок
ігристі вина
імбир
імбирний пряник
індичатина
індичка
інжир
ґгі
ґорґонцола$names$),
    ('ur', $names$آئس کریم
آلو
آلو بالو
آلوچہ
آم
آملیٹ
آٹا
اخروٹ
ادرک
اسطوخودوس
اسٹرابیری
اسپغول
اسگندھ ناگواری
امرود
امریکی لابسٹر
اناج کا آٹا
انار
انناس
انڈا
انگور
بابونہ
بابونہ المانی
بابونہ رومی
باجرہ
برف
بروکلی
برینڈی
بسکٹ
بند گوبھی
بندق
بٹن کھمبی
بڑی الائچی
بکری کا دودھ
بھیڑ کا گوشت
بیج
بیسن
بینگن
بیکن
تارا میرا
تارو
تالیجیو پنیر
تاڑ کا تیل
تخم خشخاش
تربوز
تل
تلسی
تیل
جئی
جائفل
جو
حلومی
حمص
خرگوش
خمیر
خوبانی
دارچینی
دودھ
دھنیا
رائی
راب
روٹی
زیتون کا تیل
سالامی
سرکہ
سفید شکر
سمندری نمک
سنگھاڑا
سورج مکھی
سورج مکھی کے بیج
سونف
سوڈا واٹر
سویا دودھ
سویا پھلی
سپاگٹی
سکنجبین
سیاہ توت
سیب
شراب
شقاقل
شلغم
شِبِت
شکر قندی
شکّر
شہد
شیری
طحالب
عرق گلاب
لال مولی
لزانیہ
لونگ
لہسن
لیمن گراس
لیچی
ماسکارپونے
مالٹا
مرغی
مرچ
ملائی
ملٹھی
موزاریلا
مونگ پھلی
مٹر
مچھلی
مکئی
مکھن
میتھی
میسو
میٹھے پانی کی مچھلی
ناریل کی شکر
ناشپاتی
نشاستہ
نمک
نمکاب
نوری
نیلتوت
ونیلا
ٹرفل
ٹماٹر
ٹیونا
پاستا
پالک
پانی
پنیر
پپیتا
پھل
پیاز
پیتا
پیستو
پیشن فروٹ
چائے
چاول
چاکلیٹ
چقندر
چنا
چٹنی
چھاچھ
کاساوا
کافی
کالا نمک
کالی مرچ
کالی چائے
کدو
کسکس
کنو
کوار گندل
کھارے پانی کی مچھلی
کھمبی
کیلا
کینوآ
کیوی
کیچپ
کیک
کیکڑا
گاجر
گروپر
گل اشرفی
گلرنگ
گلگل
گنا
گندم
گوندھا ہوا آٹا
گچھی
گھونگھا
گھی
ہالوں
ہری چائے
ہریسہ
ہلدی
ہلیون
یخنی$names$),
    ('vi', $names$absinthe
aioli
amaretto
anh đào
anh đào dại
atisô
basmati
boysenberry
brandy
brioche
buttermilk
bàn đào
bách xù
bánh kếp
bánh mì
bánh mì gừng
bánh mì pháp
bánh ngọt
bánh quy
bánh trứng đường
bã đậu
bí ngòi
bí ngô
bí rợ
bí đao
bông cải xanh
bơ
bơ thực vật
bơ đậu phộng
bưởi chùm
bạc hà
bạch tuộc
bột
bột cà ri
bột gạo
bột matcha
bột mì
bột ngũ cốc
bột nhão
bột năng
bột nở
cacao khối
cam
cam chua
canh
chanh
chanh dây
chlorella
chorizo
chuối
chè rooibos
chút chít
chế phẩm sữa
cider
clementine
couscous
crème fraîche
cua
cà chua
cà chua bi
cà chua nghiền
cà phê
cà phê chè
cà phê hòa tan
cà phê vối
cà rốt
cà tím
cá
cá biển
cá bơn thông thường
cá chỉ vàng
cá cơm
cá hồi
cá hồi chum
cá hồi hồng
cá hồi vân
cá hồi đại tây dương
cá hồi đỏ
cá hồng chấm đen
cá kiếm
cá lượng
cá minh thái alaska
cá mòi
cá mù làn
cá mú
cá ngừ vây vàng
cá ngừ vằn
cá nước ngọt
cá pecca châu âu
cá rô sông nile
cá sòng
cá thu
cá thu đại tây dương
cá tráp
cá trích đại tây dương
cá trứng
cá tuyết
cá tuyết sông
cá tuyết thái bình dương
cá tuyết đại tây dương
cá vược châu âu
cá vược sọc
cá vền
cúc la mã
cúc tâm tư
cúc vu
cải brussels
cải bắp
cải cầu vồng
cải củ
cải củ turnip
cải dầu
cải thìa
cải thảo
cải xoong
cải xoăn
cần tây
cỏ ca ri
cỏ xạ hương
củ cải vàng
củ cải đường
củ dền
củ khoai tây
củ khởi
diêm mạch
du đào
dâm bụt
dâu tây vườn
dưa cải đức
dưa hấu
dưa lê
dưa vàng
dầu
dầu argan
dầu cá
dầu cọ
dầu dừa
dầu giấm
dầu hướng dương
dầu hạt cải
dầu lanh
dầu mè
dầu mè nguyên chất
dầu ngô
dầu thực vật
dầu ô liu
dầu đậu nành
feta
fondant
gin
giá đỗ xanh
giấm
giấm táo
guarana
gạo
gạo hom mali
gạo lứt
gạo lứt đỏ
gạo nếp
gạo nếp cẩm
gạo trắng
gừng
halloumi
hummus
hành
hành lá
hành tây
hành tím
hành tăm
hàu
húng quế
hương thảo
hạt
hạt anh túc
hạt bí
hạt hướng dương
hạt ngô
hạt nhục đậu khấu
hạt phỉ
hồng hoa
kamaboko
katsuobushi
kem
kem chua
kem lạnh
kem vani
khoai lang
khoai sọ
khoai tây
khoai tây nghiền
khế
kirsch
kiều mạch
kombu
kê
kẹo hạnh phúc
kẹo đậu phộng
lasagna
lá nguyệt quế
lê
lê bosc
lòng trắng trứng
lòng đỏ trứng
lô hội
lúa mì
lúa mì cứng
lúa mạch đen
lý chua lông
lạc
lựu
marzipan
mascarpone
mate
me
mirin
miso
miến
mozzarella
muesli
muối biển
muối iốt
muối ăn
mâm xôi
mã tiên thảo
mì căn
mì gạo
mía
mù tạc
mù tạt dijon
mùi tây
măng
măng tây
mơ tây
mạch nha
mạn việt quất
mận
mận khô
mật ong
mộc nhĩ trắng
mỡ lợn
mỡ động vật
mực humboldt
mực nang
mực nang vân hổ
mực ống
nacho
nghêu
nghệ
ngô
ngưu bàng
nho
nho khô
nho sémillon
nho vranac
nhân đậu ngọt
nori
nui
năn ngọt
nước
nước cam
nước chanh
nước có ga
nước cất
nước cốt dừa
nước dừa
nước hoa hồng
nước muối
nước mắm
nước sốt cà chua
nước táo
nước đá
nạc thăn
nấm men
nấm mèo
nấm mồng gà
nấm rơm
nấm sò
nấm thông
nấm ăn
omelette
paprika
pepperoni
pesto
pho mát
pho mát cheddar
pho mát emmental
pho mát parmesan
pho mát tilsit
pho mát xanh
pita
quả cơm cháy đen
quả dưa
quả dương đào
quả dừa
quả tầm xuân
quả óc chó
quả đậu
quất
quế quan
rau chân vịt
rau cúc đắng
rau diếp
rau mùi
rau ăn rễ
ravioli
rong biển
roquefort
rượu mùi
rượu vang
rượu vang hồng
rượu vang port
rượu vang trắng
rượu vang đỏ
rỉ đường
sago
salami
satsuma
sherry
siro ngô
smetana
spaghetti
su hào
surimi
sâm panh
sâm ấn độ
sò huyết
sò lụa
sò điệp
sô cô la trắng
sô-cô-la
sôcôla đen
súp lơ romanesco
sả chanh
sầu riêng
sắn
sốt cà
sốt mayonnaise
sốt worcestershire
sữa
sữa cừu
sữa dê
sữa gầy
sữa ong chúa
sữa yến mạch
sữa đậu nành
sữa đặc không đường
tequila
thì là
thì là ai cập
thảo quả
thịt ba chỉ
thịt dê
thịt gia cầm
thịt gà
thịt gà tây
thịt muối
thịt nai
thịt ngựa
thịt thỏ
thịt viên
tinh bột
tinh bột khoai tây
tiêu tứ xuyên
trai
trai xanh
trai địa trung hải
truffle
trà
trà xanh
trà đen
trái cây
trứng
trứng cút
trứng luộc
táo tây
tía tô đất
tóp mỡ
tôm
tôm he
tôm hùm càng
tôm hùm mỹ
tôm hùm đất
tôm hồng
tôm rồng
tôm sú
tôm thẻ chân trắng
tương ớt
tảo
tảo bẹ undaria
tảo xoắn
tỏi
tỏi gấu
tỏi tây
va ni
vang sủi
vermouth
việt quất đen
vạn diệp
vải
vụn bánh mì
vừng
waffle
wasabi
xa kê
xi rô
xoài
xì dầu
xô thơm
xương rồng
xốt
xốt béchamel
yến mạch
đinh hương
đu đủ
đường
đường bột
đường mía
đường nâu
đường thốt nốt
đường trắng
đại hồi
đại mạch
đậu cranberry
đậu cô ve
đậu dải
đậu dải trắng rốn nâu
đậu gà
đậu hà lan
đậu lăng
đậu phụ
đậu răng ngựa
đậu tương
đậu xanh
đậu đỏ
động vật có vỏ
ốc
ổi
ớt
ớt chuông
ớt espelette
ớt guajillo
ớt hiểm
ớt jalapeño
ớt pimiento$names$),
    ('zh', $names$一粒小麦
丁香
上肩肉
中南美白對蝦
中国南瓜
中國槍魷
中果咖啡
乌贼
乔利佐
乳木果油
乳清
乳脂
乾白葡萄酒
乾酪
二粒小麦
亚麻籽
亞歷山大麝香
亞麻子油
仙人掌
伊拉堤芝士
佳利酿
佳美
傑克芝士
光果甘草
克氏原螯虾
克里曼丁红橘
克非尔
兔肉
全脂牛奶
全麥小麥
八角
冬瓜
冰
冰淇淋
凝乳酶
刺柏
刺苞菜蓟
剑尖枪乌贼
力娇酒
加利亞甜瓜
加强葡萄酒
動物脂肪
北太平洋梭鳕
北极虾
北極紅點鮭
千層麵
华贵栉孔扇贝
南瓜
南瓜籽
南美尖尾無鬚鱈
南非無鬚鱈
南非茶
博伊森莓
博福尔奶酪
卡姆麥
卡拉马塔黑橄榄
卡芒贝尔奶酪
卤水
印加萝卜
印度香米
即溶咖啡
卷心菜
去皮豌豆
发酵乳制品
古岡左拉芝士
古斯米
可可液
可可粉
可可脂
可可豆
可麗餅
吉氏毛突石首魚
味噌
味醂
咖哩
咖啡
咖喱粉
咖喱酱
品麗珠
哈密瓜
哈斯牛油果
哈瓦蒂芝士
哈羅米芝士
哈里薩辣醬
土豆
圣内克泰尔奶酪
圣女果
圣马尔瑟兰奶酪
地中海貽貝
坚果
埃德姆芝士
埃文達芝士
培根丁
墨西哥辣椒
墨角蘭
复配膨松剂
夏威夷果
夏季黑松露
多香果
大头鳕
大杏仁
大果蔓越莓
大燕麥片
大白菜
大米
大蒜
大西洋水珍魚
大西洋狼魚
大西洋鮭
大西洋鯡
大西洋鱈
大豆
大豆油
大麥米
大麥芽片
大麦
大黄
太白粉
奇亞籽
奇波雷煙燻辣椒
契福瑞芝士
女王扇貝
奶制品
奶油酥餅
奶油酱
奶渣
奶粉
威廉斯梨
威末酒
孔泰奶酪
孜然
宝塔花菜
家禽
小扁豆
小果咖啡
小满胜
小球藻
小白菜
小紅莓
小維多
小茴香
小麥麵粉
小麦
尖吻平鮋
尼羅尖吻鱸
山桑子
山羊奶
山羊肉
山药
山葵
巧克力
巧克力粉
布利乾酪
布勒·德·吉克斯芝士
布勒·德·奧福格芝士
布勒·德·布瑞塞芝士
布格麦
布里歐
帕馬森乾酪
平菇
庫恩菇
庫拉索蘆薈
康塔爾芝士
开心果
弗拉纳茨
德国酸菜
德國洋甘菊
意大利粉
意大利红肠
意大利苦杏酒
意大利餃
意大利香醋
意式奶凍
意式面食
慈姑
慕合怀特
扁意粉
扇贝
抱子甘藍
抹茶
拉可雷特芝士
挪威海螯蝦
接骨木花
斯佩耳特小麦
斯派庫魯斯
斯美塔那酸奶油
施泰尔南瓜籽油
无水黄油
无盐黄油
无花果
旱芹
昂贝尔奶酪
明日叶
普羅旺斯香草
普通章魚
普通黃道蟹
智利紫殼菜蛤
曲奇面团
曼氏无针乌贼
月桂葉
朗格勒奶酪
朝鲜蓟
木斯里
木薯
木薯根淀粉
朱槿
杂谷
李子
杏
杏仁
杏仁膏
杜松子
杜氏槍魷
松乳菇
松子
松露
板栗
枸杞
柑橘
柚子
柠檬
柠檬汁
柠檬草
柿
核桃油
根芹
根菜
格拉娜·帕達諾芝士
桂皮
桃子
桃红葡萄酒
桃駁李
桑特醋栗
梅乾
梅洛葡萄
條長臀鱈
梨
棉籽油
棉豆
棕榈心
棕榈油
棕櫚糖
棕醬
棘刺龍蝦
植物油
植物牛油
椒
椰子
椰子奶
椰子水
椰子油
椰子糖
椰枣
楊桃
榛子
榴槤
樱桃
樹莓
橄欖油
橘子
橙
橙汁
橙花
橙花水
檸檬水
檸檬酒
櫻桃白蘭地
欧当归
欧洲大扇贝
欧洲油菜
欧洲甜樱桃
欧洲黑莓
欧防风
欧鳊
歌海娜
歐洲康吉鰻
歐洲螯龍蝦
歐洲鱸
歐蓍草
比目魚
比考頓芝士
毛鱗魚
气泡酒
水
水果
水煮蛋
水牛奶
水芹
水飴
江鱈
沙丁魚
沙拉
沙棘
沙维尼奥勒圆形山羊奶酪
油
油菜
法式生菜沙拉
法式酸奶油
法式长棍面包
法式黃芥末醬
波特酒
波纹巴非蛤
波羅伏洛芝士
洋姜
洋甘菊
洋葱
洋葱粉
洋車前子
海帶
海帶芽
海水魚
海湾扇贝
海盐
海苔
海藻
海鞘
淀粉
淡奶
淡水鱼
淡水龙虾
淡菜
深水無鬚鱈
清汤
温州蜜柑
湖擬鯉
滑菇
濃鹽水
火腿
火葱
火雞
火雞肉
灰喇叭菌
点柄乳牛肝菌
烤乾酪辣味玉米片
煙熏液
煙肉
熊葱
燕麦
燕麦奶
營養酵母
牙鱈
牛奶
牛奶巧克力
牛奶焦糖
牛眼鯛
牛肉
牛蒡
牛角椒
牛轧糖
牡蠣
犹太盐
猕猴桃
猪肉
猪肝
猪里脊
玉米
玉米淀粉
玉米澱粉
玉米粒
玉米糖漿
玛萨拉酒
玫瑰茄
琉璃苣
琴酒
瑞布羅申芝士
瑪瑞里斯芝士
瑪黛茶
瓜
瓜拿納
甘蔗
甜菜汁
生麵團
留蘭香
番木瓜
番石榴果
番茄
番茄沙司
番茄醬
番薯
白兰地
白朱古力
白松露菌
白汁
白米
白糖
白葡萄酒
白蘭姆酒
皮基略辣椒
皮塔饼
皺葉萵苣
盐
直通粉
眼斑龍蝦
睡茄
矢車菊
石斑鱼
石榴果
石莼
硬柄小皮傘
硬粒小麦
硬质粗粒小麦粉
碘盐
碧根果
碳酸水
禽类肝脏
秋葵
秘魯無鬚鱈
種子
窩夫
章鱼
竹荚鱼
笋瓜
筍
箭叶橙
米尔普瓦
米曲菌
米粉
米糠
米糠油
米莫雷特芝士
米醋
粉丝
粗粒小麥粉
粟米油
糖
糖漿
糖用甜菜
糖粉
糖蜜
糙米
糯米
紅洋蔥
紅糖
紅糯米
紅菜頭
紅葡萄酒
紅薯粉
紅豆
紅鮭
紅麴米
紐沙特起司
索泰爾納
紫甘藍
紫米
細鱗綠鰭魚
細點牙鯛
綠橄欖
綠茶
綠豆
綠豆粉
綠豆芽
綠青鱈
红糙米
红花
红花油
红茶
纯正芝麻油
纯番茄汁
细盐
绵羊羔肉
罌粟籽
罗克福干酪
羅勒
羅馬洋甘菊
羊乳
羊奶酪
羊肚菌
美味牛肝菌
美味羊肚菌
美洲大赤魷
美洲螯龍蝦
義大利綿羊乾酪
羽扇豆
羽衣甘藍
翻糖
老麵
考爾比芝士
肉
肉丸
肉丸子
肉凍
肉桂
肉汁清湯
肉豆蔻
胡椒粉
胡椒薄荷
胡芦巴
胡萝卜
胡萝卜汁
脱脂牛奶
腰果
艾斯阿格芝士
芋
芒斯特芝士
芒果
芜菁
芝麻
芝麻油
芝麻菜
芝麻酱
芥末醬
芥菜籽
芥藍
芦笋
芫荽
芫荽籽
花椒
花椰菜
花生仁
花生油
花生粉
花生糊
花生糖
花生酱
芳提娜芝士
苤藍
苦橙
苦艾酒
苦苣
苹果酒
苹果醋
茄子
茉莉香米
茴芹籽
茴香籽
茶
草莓
草菇
草蝦
荔枝
荷包豆
荸荠
莎当妮
莎斯拉
莎樂美腸
莙薘菜
莫城布里奶酪
莫爾比耶乾酪
莫瓦西亚白葡萄
莫薩里拉乾酪
莴苣
菜椒
菜籽油
菜豆
菠菜
菠萝汁
菠萝糖浆
菲達芝士
萊斯特芝士
萝卜
萵苣纈草
葛缕子
葛缕子籽
葡萄
葡萄乾
葡萄柚汁
葡萄汁
葡萄漿
葡萄籽油
葡萄糖
葡萄酒
葱
葵花籽
葵花籽植物油
蒔蘿
蒜
蒲鉾
蒸馏水
蓝胡卢巴
蔗糖
蔬菜
蔬菜汤
蔷薇果
蔷薇水
蕁麻
蕃茄肉醬
蕎麥
薄荷
薊草
薑
薑黃
薰衣草
藍乾酪
藍尖尾無鬚鱈
藍貝
藍鱈
藜麥
藻類
蘇丹娜葡萄
蘋果
蘋果汁
蘿蔓萵苣
虎斑乌贼
虹鱒
虾
蚕豆
蛇麻花
蛋白
蛋白脆饼
蛋粉
蛋糕
蛋黃
蛋黃醬
蛤蜊
蜂王漿
蜂蜜
蜗牛
蜜蜂花
蝦夷蔥
螃蟹
螺旋藻
蟠桃
裸麥
褐環黏蓋牛肝菌
西万尼
西式蛋餅
西拉葡萄
西柚
西洋接骨木
西洋菜
西洋蒲公英
西班牙椒
西瓜
西番莲
西米
西红柿
西葫芦
西蘭花
調味蛋黃醬
谷物粉
豆沙
豆浆
豆渣
豆腐
豆角
豇豆
豌豆
豪达奶酪
豬柳
豬油
豬皮
豬腩
賽美蓉
贝类
贝阿恩酱
赤霞珠
赫氏無鬚鱈
越橘果醬
車打芝士
辣根
辣椒
辣椒粉
辣醬
辣醬油
迷迭香
速溶咖啡
酥油
酪漿
酱油
酵母
酸乳
酸奶
酸忌廉
酸模
酸豆
醋
醋酱
醬
釀酒酵母
里伐羅特芝士
里考塔
野櫻莓
野甘蓝
金带细鲹
金橘
金盞花
金芬黛
釣鮟鱇
鈎吻鮭
銀耳
銀花鱸魚
银杏果
锡兰肉桂
长叶车前
长牡蛎
长鳍金枪鱼
阿根廷滑柔鱼
雙孢蘑菇
雞油
雞蛋
雪利酒
雲莓
青梅李
青檸
青蔥
面筋
面饼
韭葱
食用蕈
香料
香料糕饼
香槟酒
香芹
香草
香草冰淇淋
香蒜醬
香蕉
香豆蔻
馬爾貝克
馬舌鰈
馬鈴薯
馬鈴薯泥
马德拉酒
马拉斯奇諾樱桃利口酒
马斯卡邦尼奶酪
马肉
马鞭草
驼背大马哈鱼
高良薑
魚油
魚漿
鮪魚
鮭魚
鮮奶油
鯖魚
鯛魚
鯡魚
鰈魚
鰨
鰹魚乾
鱈魚
鱒魚
鱼
鲈鱼
鲣
鳀鱼
鳄梨
鳄梨油
鳕鱼
鳥巢麵
鳥眼辣椒
鳳梨
鴨蛋
鵝莓
鷹嘴豆粉
鸟蛤
鸡心
鸡油菇
鸡肉
鸡肝
鸡蛋
鸭肝
鹌鹑蛋
鹰嘴豆
鹰嘴豆泥
鹽花
鹿肉
麝香章魚
麝香草
麥芽汁
麦芽
麦芽糖
麵包
麵包丁
麵包屑
麵粉
麸质
黃香李
黄油
黄洋葱
黄瓜
黄线狭鳕
黄豆
黄鳍金枪鱼
黍鯡
黑加伦
黑婆罗门参
黑巧克力
黑星笛鯛
黑木耳
黑松露
黑椎鯛
黑比诺
黑眼豆
黑糖
黑線鱈
黑胡椒
黑莓
默倫布里奶酪
鼠尾草
龍脷
龍舌蘭糖漿
龍舌蘭酒
龍蒿
龐特伊維克芝士$names$)
) AS catalog(language, items)
CROSS JOIN LATERAL string_to_table(items, chr(10)) AS terms(item)
WHERE public.normalize_ingredient_name(item) <> ''
ORDER BY 1, 2
ON CONFLICT (language, name) DO UPDATE SET is_seed = true
WHERE NOT existing.is_seed;
