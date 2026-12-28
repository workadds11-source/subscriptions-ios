import SwiftUI
import Charts

// MARK: - Seed rebuilt 2026-12-28 from all sources (8 Gmail, Apple, bank SMS, SAB/D360/Barq statements; see report)

enum FinanceSeed {
    static let expenses: [Expense] = [
        Expense(id: "exp-thesify-20261226", title: "thesify SA", merchant: "thesify SA", amount: 62.43, currency: "SAR", date: "2026-12-26", category: "تقنية", paymentMethod: "Visa ••3814", source: "بريد", note: "إيصال Link، €14.95", userAdded: false, kind: "مشتريات أونلاين", bank: "غير مؤكد"),
        Expense(id: "exp-d360-20261226-qmat-aldrah-co-2000-1", title: "QMAT ALDRAH CO", merchant: "QMAT ALDRAH CO", amount: 20.00, currency: "SAR", date: "2026-12-26", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261226-qasr-alshawaya-700-1", title: "QASR ALSHAWAYA", merchant: "QASR ALSHAWAYA", amount: 7.00, currency: "SAR", date: "2026-12-26", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261226-qasr-alshawaya-4900-1", title: "QASR ALSHAWAYA", merchant: "QASR ALSHAWAYA", amount: 49.00, currency: "SAR", date: "2026-12-26", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261226-company-aliraqa-2000-1", title: "Company aliraqa", merchant: "Company aliraqa", amount: 20.00, currency: "SAR", date: "2026-12-26", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261226-ammar-bakeries-350-1", title: "AMMAR BAKERIES", merchant: "AMMAR BAKERIES", amount: 3.50, currency: "SAR", date: "2026-12-26", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261226-ammar-bakeries-1000-1", title: "AMMAR BAKERIES", merchant: "AMMAR BAKERIES", amount: 10.00, currency: "SAR", date: "2026-12-26", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-tamara-pay-20261225", title: "قسط Tamara — نون سوبرمول", merchant: "Tamara", amount: 624.00, currency: "SAR", date: "2026-12-25", category: "أقساط", paymentMethod: "مدى برق", source: "بنك", note: "شراء إنترنت ببطاقة مدى برق، دفعة يناير مبكراً", userAdded: false, kind: "قسط", bank: "برق"),
        Expense(id: "exp-tabby-pay-20261225", title: "قسط Tabby — نون", merchant: "Tabby", amount: 56.63, currency: "SAR", date: "2026-12-25", category: "أقساط", paymentMethod: "مدى برق", source: "بنك", note: "شراء إنترنت ببطاقة مدى برق", userAdded: false, kind: "قسط", bank: "برق"),
        Expense(id: "exp-googleai-20261225", title: "Google AI Plus 2TB", merchant: "Google Play", amount: 34.99, currency: "SAR", date: "2026-12-25", category: "اشتراكات", paymentMethod: "Mastercard ••4197", source: "بريد", note: "تجديد اشتراك", userAdded: false, kind: "اشتراك", bank: "Google Play"),
        Expense(id: "exp-basita-pay-20261225", title: "سداد كشف بسيطة", merchant: "تسهيل (بسيطة)", amount: 898.80, currency: "SAR", date: "2026-12-25", category: "أقساط", paymentMethod: "مدى برق", source: "بنك", note: "سداد مبلغ كشف بسيطة المستحق قبل 2026-12-27", userAdded: false, kind: "قسط", bank: "برق"),
        Expense(id: "exp-d360-20261224-unlimited-imagination-960-1", title: "Unlimited Imagination", merchant: "Unlimited Imagination", amount: 9.60, currency: "SAR", date: "2026-12-24", category: "فواتير", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261224-q-680-1", title: "Q", merchant: "Q", amount: 6.80, currency: "SAR", date: "2026-12-24", category: "أخرى", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261224-q-18652-1", title: "Q", merchant: "Q", amount: 186.52, currency: "SAR", date: "2026-12-24", category: "أخرى", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261224-q-1480-1", title: "Q", merchant: "Q", amount: 14.80, currency: "SAR", date: "2026-12-24", category: "أخرى", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261224-plate-and-sauce-5200-1", title: "PLATE AND SAUCE", merchant: "PLATE AND SAUCE", amount: 52.00, currency: "SAR", date: "2026-12-24", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261222-your-order-grocery-750-1", title: "Your Order Grocery", merchant: "Your Order Grocery", amount: 7.50, currency: "SAR", date: "2026-12-22", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261222-your-order-grocery-200-1", title: "Your Order Grocery", merchant: "Your Order Grocery", amount: 2.00, currency: "SAR", date: "2026-12-22", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261222-yasser-mohammed-1900-1", title: "Yasser Mohammed", merchant: "Yasser Mohammed", amount: 19.00, currency: "SAR", date: "2026-12-22", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261222-al-raed-al-mumayazah-4350-1", title: "Al Raed Al Mumayazah", merchant: "Al Raed Al Mumayazah", amount: 43.50, currency: "SAR", date: "2026-12-22", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-transfer-20261221-150", title: "حوالة محلية صادرة", merchant: "D360", amount: 150.00, currency: "SAR", date: "2026-12-21", category: "تحويلات", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "صرف", bank: "D360"),
        Expense(id: "exp-d360-20261221-qudrah-telecom-3400-1", title: "Qudrah Telecom", merchant: "Qudrah Telecom", amount: 34.00, currency: "SAR", date: "2026-12-21", category: "فواتير", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261221-prince-saud-al-2000-1", title: "PRINCE SAUD AL", merchant: "PRINCE SAUD AL", amount: 20.00, currency: "SAR", date: "2026-12-21", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261221-kayan-marketing-1000-1", title: "Kayan Marketing", merchant: "Kayan Marketing", amount: 10.00, currency: "SAR", date: "2026-12-21", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261221-kayan-1500-1", title: "KAYAN", merchant: "KAYAN", amount: 15.00, currency: "SAR", date: "2026-12-21", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261218-shulat-al-raed-trading-900-1", title: "Shulat Al Raed Trading", merchant: "Shulat Al Raed Trading", amount: 9.00, currency: "SAR", date: "2026-12-18", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261218-maram-abdullah-1000-1", title: "maram abdullah", merchant: "maram abdullah", amount: 10.00, currency: "SAR", date: "2026-12-18", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261218-almarkaz-company-8277-1", title: "almarkaz Company", merchant: "almarkaz Company", amount: 82.77, currency: "SAR", date: "2026-12-18", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261215-dukan-2213-1498-1", title: "DUKAN 2213", merchant: "DUKAN 2213", amount: 14.98, currency: "SAR", date: "2026-12-15", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261213-binshar-jawharat-1000-1", title: "Binshar Jawharat", merchant: "Binshar Jawharat", amount: 10.00, currency: "SAR", date: "2026-12-13", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261213-ammar-bakeries-300-1", title: "AMMAR BAKERIES", merchant: "AMMAR BAKERIES", amount: 3.00, currency: "SAR", date: "2026-12-13", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261213-almarkaz-company-8186-1", title: "almarkaz Company", merchant: "almarkaz Company", amount: 81.86, currency: "SAR", date: "2026-12-13", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-noon-20261211", title: "نون سوبرمول — 4 منتجات", merchant: "Noon", amount: 215.19, currency: "SAR", date: "2026-12-11", category: "تسوق", paymentMethod: "بسيطة", source: "بريد + بنك", note: "شراء Noon ببطاقة بسيطة، أُنشئت خطة سداد 6 أشهر", userAdded: false, kind: "مشتريات أونلاين", bank: "تسهيل (بسيطة)"),
        Expense(id: "exp-d360-20261210-wafer-akthar-12995-1", title: "wafer akthar", merchant: "wafer akthar", amount: 129.95, currency: "SAR", date: "2026-12-10", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261210-sasco-stations-2500-1", title: "SASCO stations", merchant: "SASCO stations", amount: 25.00, currency: "SAR", date: "2026-12-10", category: "مواصلات", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261210-dukan-2213-3919-1", title: "DUKAN 2213", merchant: "DUKAN 2213", amount: 39.19, currency: "SAR", date: "2026-12-10", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-transfer-20261208-75", title: "حوالة محلية صادرة", merchant: "D360", amount: 75.00, currency: "SAR", date: "2026-12-08", category: "تحويلات", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "صرف", bank: "D360"),
        Expense(id: "exp-d360-sadad-20261208-75", title: "سداد مخالفات مرورية", merchant: "سداد", amount: 75.00, currency: "SAR", date: "2026-12-08", category: "فواتير", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "صرف", bank: "D360"),
        Expense(id: "exp-d360-20261206-qasr-alshawaya-3300-1", title: "QASR ALSHAWAYA", merchant: "QASR ALSHAWAYA", amount: 33.00, currency: "SAR", date: "2026-12-06", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261205-almustahlic-co-3700-1", title: "ALMUSTAHLIC CO", merchant: "ALMUSTAHLIC CO", amount: 37.00, currency: "SAR", date: "2026-12-05", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261205-almustahlic-co-23-1", title: "ALMUSTAHLIC CO", merchant: "ALMUSTAHLIC CO", amount: 0.23, currency: "SAR", date: "2026-12-05", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261205-almustahlic-co-2277-1", title: "ALMUSTAHLIC CO", merchant: "ALMUSTAHLIC CO", amount: 22.77, currency: "SAR", date: "2026-12-05", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-sab-atm-20261204-500", title: "سحب نقدي ATM", merchant: "SAB الأول", amount: 500.00, currency: "SAR", date: "2026-12-04", category: "سحب نقدي", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "سحب نقدي", bank: "SAB"),
        Expense(id: "exp-sab-atm-20261204-1200", title: "سحب نقدي ATM", merchant: "SAB الأول", amount: 1200.00, currency: "SAR", date: "2026-12-04", category: "سحب نقدي", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "سحب نقدي", bank: "SAB"),
        Expense(id: "exp-ytlite-20261203", title: "YouTube Premium Lite", merchant: "Google Play", amount: 16.99, currency: "SAR", date: "2026-12-03", category: "اشتراكات", paymentMethod: "Mastercard ••4197", source: "بريد", note: "تجديد اشتراك", userAdded: false, kind: "اشتراك", bank: "Google Play"),
        Expense(id: "exp-pager-20261203", title: "بيجر بلس — تطبيقات بلس الذهبي", merchant: "بيجر بلس", amount: 89.00, currency: "SAR", date: "2026-12-03", category: "تقنية", paymentMethod: "بطاقة ائتمانية", source: "بريد", note: "فاتورة سلة؛ محاولة دفع 89 لدى System32 رُفضت رصيد غير كافٍ على بطاقة برق في 2026-12-03", userAdded: false, kind: "مشتريات أونلاين", bank: "غير مؤكد"),
        Expense(id: "exp-d360-20261203-roast-chicken-3000-1", title: "Roast chicken", merchant: "Roast chicken", amount: 30.00, currency: "SAR", date: "2026-12-03", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261203-dukan-2213-7071-1", title: "DUKAN 2213", merchant: "DUKAN 2213", amount: 70.71, currency: "SAR", date: "2026-12-03", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261203-ammar-bakeries-200-1", title: "AMMAR BAKERIES", merchant: "AMMAR BAKERIES", amount: 2.00, currency: "SAR", date: "2026-12-03", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261201-wafer-akthar-5145-1", title: "wafer akthar", merchant: "wafer akthar", amount: 51.45, currency: "SAR", date: "2026-12-01", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261201-sasco-stations-3000-1", title: "SASCO stations", merchant: "SASCO stations", amount: 30.00, currency: "SAR", date: "2026-12-01", category: "مواصلات", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261201-maram-abdullah-2000-1", title: "maram abdullah", merchant: "maram abdullah", amount: 20.00, currency: "SAR", date: "2026-12-01", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-intlfee-20261130-100", title: "رسوم حوالة دولية وضريبة", merchant: "D360", amount: 100.00, currency: "SAR", date: "2026-11-30", category: "فواتير", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "صرف", bank: "D360"),
        Expense(id: "exp-noon-20261129", title: "نون سوبرمول — 4 منتجات", merchant: "Noon", amount: 265.41, currency: "SAR", date: "2026-11-29", category: "تسوق", paymentMethod: "", source: "بريد", note: "تأكيد طلب نون", userAdded: false, kind: "مشتريات أونلاين", bank: "غير مؤكد"),
        Expense(id: "exp-d360-transfer-20261128-400", title: "حوالة محلية صادرة", merchant: "D360", amount: 400.00, currency: "SAR", date: "2026-11-28", category: "تحويلات", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "صرف", bank: "D360"),
        Expense(id: "exp-snap-20261126", title: "Snapchat+ — الشهر الأول", merchant: "Google Play", amount: 4.99, currency: "SAR", date: "2026-11-26", category: "اشتراكات", paymentMethod: "Visa ••3814", source: "بريد", note: "ثم 16.99/شهر", userAdded: false, kind: "اشتراك", bank: "Google Play"),
        Expense(id: "exp-d360-20261126-youssef-alluqmani-4600-1", title: "Youssef AlLuqmani", merchant: "Youssef AlLuqmani", amount: 46.00, currency: "SAR", date: "2026-11-26", category: "أخرى", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261126-sasco-stations-1500-1", title: "SASCO stations", merchant: "SASCO stations", amount: 15.00, currency: "SAR", date: "2026-11-26", category: "مواصلات", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261126-almarkaz-company-25884-1", title: "almarkaz Company", merchant: "almarkaz Company", amount: 258.84, currency: "SAR", date: "2026-11-26", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261126-almarkaz-company-223-1", title: "almarkaz Company", merchant: "almarkaz Company", amount: 2.23, currency: "SAR", date: "2026-11-26", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261126-al-raed-al-mumayazah-2600-1", title: "Al Raed Al Mumayazah", merchant: "Al Raed Al Mumayazah", amount: 26.00, currency: "SAR", date: "2026-11-26", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-tasheel-pay-20261125", title: "سداد تسهيل (بسيطة)", merchant: "تسهيل (بسيطة)", amount: 813.00, currency: "SAR", date: "2026-11-25", category: "أقساط", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "قسط", bank: "SAB"),
        Expense(id: "exp-tabby-pay-20261125", title: "قسط Tabby — نون", merchant: "Tabby", amount: 56.63, currency: "SAR", date: "2026-11-25", category: "أقساط", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "قسط", bank: "SAB"),
        Expense(id: "exp-googleai-20261125", title: "Google AI Plus 2TB", merchant: "Google Play", amount: 34.99, currency: "SAR", date: "2026-11-25", category: "اشتراكات", paymentMethod: "Mastercard ••4197", source: "بريد", note: "تجديد اشتراك", userAdded: false, kind: "اشتراك", bank: "Google Play"),
        Expense(id: "exp-d360-intl-20261125-300", title: "حوالة دولية صادرة", merchant: "D360", amount: 300.00, currency: "SAR", date: "2026-11-25", category: "تحويلات", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "صرف", bank: "D360"),
        Expense(id: "exp-d360-transfer-20261124-50", title: "حوالة محلية صادرة", merchant: "D360", amount: 50.00, currency: "SAR", date: "2026-11-24", category: "تحويلات", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "صرف", bank: "D360"),
        Expense(id: "exp-d360-transfer-20261124-30", title: "حوالة محلية صادرة", merchant: "D360", amount: 30.00, currency: "SAR", date: "2026-11-24", category: "تحويلات", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "صرف", bank: "D360"),
        Expense(id: "exp-d360-20261124-al-falban-plumbing-1500-1", title: "Al-Falban Plumbing", merchant: "Al-Falban Plumbing", amount: 15.00, currency: "SAR", date: "2026-11-24", category: "أخرى", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261121-wafer-akthar-12705-1", title: "wafer akthar", merchant: "wafer akthar", amount: 127.05, currency: "SAR", date: "2026-11-21", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261121-sasco-stations-3000-1", title: "SASCO stations", merchant: "SASCO stations", amount: 30.00, currency: "SAR", date: "2026-11-21", category: "مواصلات", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261121-alyakht-market-8663-1", title: "alyakht market", merchant: "alyakht market", amount: 86.63, currency: "SAR", date: "2026-11-21", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261121-alyakht-market-2395-1", title: "alyakht market", merchant: "alyakht market", amount: 23.95, currency: "SAR", date: "2026-11-21", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261117-wafer-akthar-7985-1", title: "wafer akthar", merchant: "wafer akthar", amount: 79.85, currency: "SAR", date: "2026-11-17", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261117-wafer-akthar-575-1", title: "wafer akthar", merchant: "wafer akthar", amount: 5.75, currency: "SAR", date: "2026-11-17", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261117-wafer-akthar-320-1", title: "wafer akthar", merchant: "wafer akthar", amount: 3.20, currency: "SAR", date: "2026-11-17", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261117-company-nun-1200-1", title: "COMPANY NUN", merchant: "COMPANY NUN", amount: 12.00, currency: "SAR", date: "2026-11-17", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261117-al-raed-al-mumayazah-2100-1", title: "Al Raed Al Mumayazah", merchant: "Al Raed Al Mumayazah", amount: 21.00, currency: "SAR", date: "2026-11-17", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261114-sasco-stations-3000-1", title: "SASCO stations", merchant: "SASCO stations", amount: 30.00, currency: "SAR", date: "2026-11-14", category: "مواصلات", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261114-fawlalghamidi-1700-1", title: "FAWLALGHAMIDI", merchant: "FAWLALGHAMIDI", amount: 17.00, currency: "SAR", date: "2026-11-14", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261114-al-raed-distinguished-4250-1", title: "Al Raed Distinguished", merchant: "Al Raed Distinguished", amount: 42.50, currency: "SAR", date: "2026-11-14", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-transfer-20261112-80", title: "حوالة محلية صادرة", merchant: "D360", amount: 80.00, currency: "SAR", date: "2026-11-12", category: "تحويلات", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "صرف", bank: "D360"),
        Expense(id: "exp-d360-20261112-wafer-akthar-10495-1", title: "wafer akthar", merchant: "wafer akthar", amount: 104.95, currency: "SAR", date: "2026-11-12", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261112-fawlalghamidi-2900-1", title: "FAWLALGHAMIDI", merchant: "FAWLALGHAMIDI", amount: 29.00, currency: "SAR", date: "2026-11-12", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261112-alhamra-lights-3300-1", title: "AlHamra Lights", merchant: "AlHamra Lights", amount: 33.00, currency: "SAR", date: "2026-11-12", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261112-al-raed-distinguished-2600-1", title: "Al Raed Distinguished", merchant: "Al Raed Distinguished", amount: 26.00, currency: "SAR", date: "2026-11-12", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261112-al-raed-al-mumayazah-500-1", title: "Al Raed Al Mumayazah", merchant: "Al Raed Al Mumayazah", amount: 5.00, currency: "SAR", date: "2026-11-12", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261112-al-raed-al-mumayazah-1400-1", title: "Al Raed Al Mumayazah", merchant: "Al Raed Al Mumayazah", amount: 14.00, currency: "SAR", date: "2026-11-12", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-openbubbles-20261110", title: "OpenBubbles hosted", merchant: "Google Play", amount: 4.29, currency: "SAR", date: "2026-11-10", category: "تقنية", paymentMethod: "Visa ••3814", source: "بريد", note: "أُلغي بعدها", userAdded: false, kind: "مشتريات أونلاين", bank: "Google Play"),
        Expense(id: "exp-d360-20261110-wafer-akthar-550-1", title: "wafer akthar", merchant: "wafer akthar", amount: 5.50, currency: "SAR", date: "2026-11-10", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261110-almarkaz-company-1000-1", title: "almarkaz Company", merchant: "almarkaz Company", amount: 10.00, currency: "SAR", date: "2026-11-10", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261109-sasco-stations-3000-1", title: "SASCO stations", merchant: "SASCO stations", amount: 30.00, currency: "SAR", date: "2026-11-09", category: "مواصلات", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261109-fawlalghamidi-2300-1", title: "FAWLALGHAMIDI", merchant: "FAWLALGHAMIDI", amount: 23.00, currency: "SAR", date: "2026-11-09", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261109-al-raed-distinguished-100-1", title: "Al Raed Distinguished", merchant: "Al Raed Distinguished", amount: 1.00, currency: "SAR", date: "2026-11-09", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261108-yasser-mohammed-2000-1", title: "Yasser Mohammed", merchant: "Yasser Mohammed", amount: 20.00, currency: "SAR", date: "2026-11-08", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-sab-wallet-20261107-35", title: "شراء محفظة", merchant: "SAB الأول", amount: 35.00, currency: "SAR", date: "2026-11-07", category: "أخرى", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "مشتريات", bank: "SAB"),
        Expense(id: "exp-d360-20261107-omdat-albalad-3700-1", title: "omdat albalad", merchant: "omdat albalad", amount: 37.00, currency: "SAR", date: "2026-11-07", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-sab-wallet-20261105-6099", title: "شراء محفظة", merchant: "SAB الأول", amount: 60.99, currency: "SAR", date: "2026-11-05", category: "أخرى", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "مشتريات", bank: "SAB"),
        Expense(id: "exp-d360-20261105-wafer-akthar-13120-1", title: "wafer akthar", merchant: "wafer akthar", amount: 131.20, currency: "SAR", date: "2026-11-05", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261105-sasco-stations-4100-1", title: "SASCO stations", merchant: "SASCO stations", amount: 41.00, currency: "SAR", date: "2026-11-05", category: "مواصلات", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261105-almarkaz-company-2301-1", title: "almarkaz Company", merchant: "almarkaz Company", amount: 23.01, currency: "SAR", date: "2026-11-05", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261105-al-raed-distinguished-1100-1", title: "Al Raed Distinguished", merchant: "Al Raed Distinguished", amount: 11.00, currency: "SAR", date: "2026-11-05", category: "مطاعم", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261104-google-youtube-card-1699-1", title: "Google YouTube Card", merchant: "Google YouTube Card", amount: 16.99, currency: "SAR", date: "2026-11-04", category: "اشتراكات", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "اشتراك", bank: "D360"),
        Expense(id: "exp-d360-20261101-muasasat-abdallah-400-1", title: "muasasat abdallah", merchant: "muasasat abdallah", amount: 4.00, currency: "SAR", date: "2026-11-01", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261101-markaz-mazn-alruwaad-5600-1", title: "markaz mazn alruwaad", merchant: "markaz mazn alruwaad", amount: 56.00, currency: "SAR", date: "2026-11-01", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-d360-20261101-jameel-maharq-est-4000-1", title: "Jameel Maharq Est", merchant: "Jameel Maharq Est", amount: 40.00, currency: "SAR", date: "2026-11-01", category: "تسوق", paymentMethod: "", source: "كشف D360", note: "شراء نقاط بيع D360", userAdded: false, kind: "مشتريات", bank: "D360"),
        Expense(id: "exp-charity-20261031", title: "كفالة يتيم", merchant: "جمعية الخدمات الإنسانية بأملج", amount: 15.00, currency: "SAR", date: "2026-10-31", category: "أخرى", paymentMethod: "بطاقة ائتمانية", source: "بريد", note: "فاتورة سلة", userAdded: false, kind: "صرف", bank: "غير مؤكد"),
        Expense(id: "exp-tabby-pay-20261025", title: "قسط Tabby — نون", merchant: "Tabby", amount: 56.64, currency: "SAR", date: "2026-10-25", category: "أقساط", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "قسط", bank: "SAB"),
        Expense(id: "exp-tasheel-pay-20261023", title: "سداد تسهيل (بسيطة)", merchant: "تسهيل (بسيطة)", amount: 636.00, currency: "SAR", date: "2026-10-23", category: "أقساط", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "قسط", bank: "SAB"),
        Expense(id: "exp-tabby-pay-20261023", title: "قسط Tabby", merchant: "Tabby", amount: 95.70, currency: "SAR", date: "2026-10-23", category: "أقساط", paymentMethod: "", source: "كشف بنكي", note: "من كشف الحساب", userAdded: false, kind: "قسط", bank: "SAB"),
        Expense(id: "exp-yt-20261002", title: "YouTube Premium", merchant: "Google Play", amount: 26.99, currency: "SAR", date: "2026-10-02", category: "اشتراكات", paymentMethod: "Visa ••7158", source: "بريد", note: "أُلغي لاحقاً", userAdded: false, kind: "اشتراك", bank: "Google Play"),
        Expense(id: "exp-chatgpt-20260923", title: "ChatGPT Go", merchant: "Google Play", amount: 35.00, currency: "SAR", date: "2026-09-23", category: "اشتراكات", paymentMethod: "Visa ••7158", source: "بريد", note: "أُلغي لاحقاً", userAdded: false, kind: "اشتراك", bank: "Google Play"),
        Expense(id: "exp-uber-20260910", title: "Uber — رسم إلغاء رحلة", merchant: "Uber", amount: 10.35, currency: "SAR", date: "2026-09-10", category: "مواصلات", paymentMethod: "Visa ••0290", source: "بريد", note: "إيصال Uber", userAdded: false, kind: "صرف", bank: "غير مؤكد"),
    ]
    static let installments: [InstallmentPlan] = [
        InstallmentPlan(id: "tamara-noon-20261129", platform: "Tamara", merchant: "Noon", title: "طلب نون سوبرمول", totalAmount: 3744.00, installmentAmount: 624.00, currency: "SAR", totalPayments: 6, paidPayments: 2, nextDueDate: "2027-02-01", paymentMethod: "مدى برق", status: .active, note: "إجمالي الطلب 3,360.49، دفعة يناير سُددت مبكراً 2026-12-25، المتبقي 2,496", userAdded: false),
        InstallmentPlan(id: "tamara-okshop-20261118", platform: "Tamara", merchant: "OK SHOP", title: "Grand Theft Auto VI (Xbox)", totalAmount: 423.62, installmentAmount: 105.91, currency: "SAR", totalPayments: 4, paidPayments: 2, nextDueDate: "2027-01-18", paymentMethod: "", status: .active, note: "إجمالي الفاتورة 420، الأخيرة 2027-02-18، المتبقي 211.81", userAdded: false),
        InstallmentPlan(id: "tabby-noon-20261025", platform: "Tabby", merchant: "Noon", title: "طلب نون", totalAmount: 226.56, installmentAmount: 56.64, currency: "SAR", totalPayments: 4, paidPayments: 3, nextDueDate: "2027-01-25", paymentMethod: "مدى برق", status: .active, note: "آخر دفعة 56.66، سدادات 2026-11-25 و2026-12-25", userAdded: false),
        InstallmentPlan(id: "tasheel-basita", platform: "تسهيل (بسيطة)", merchant: "بسيطة", title: "بطاقة بسيطة الائتمانية", totalAmount: nil, installmentAmount: 898.80, currency: "SAR", totalPayments: nil, paidPayments: nil, nextDueDate: nil, paymentMethod: "Mastercard ••4197 (مستنتج)", status: .unknown, note: "بطاقة ائتمانية بسداد متغير: كشف مستحق 898.80 قبل 2026-12-27 وسُدد 2026-12-25", userAdded: false),
        InstallmentPlan(id: "basita-noon-20261211", platform: "تسهيل (بسيطة)", merchant: "Noon", title: "خطة سداد بسيطة — شراء نون", totalAmount: 215.19, installmentAmount: 35.87, currency: "SAR", totalPayments: 6, paidPayments: 0, nextDueDate: nil, paymentMethod: "تسهيل (بسيطة)", status: .active, note: "خطة 6 أشهر بمعدل سنوي 24%، المتاح للشراء ببسيطة 20.20، تغيير الخطة قبل 2027-01-01، القسط تقريبي قبل الفوائد", userAdded: false),
        InstallmentPlan(id: "tabby-noon-20251215", platform: "Tabby", merchant: "Noon", title: "طلب نون", totalAmount: 2744.20, installmentAmount: 686.05, currency: "SAR", totalPayments: 4, paidPayments: 4, nextDueDate: nil, paymentMethod: "بطاقتك المرتبطة", status: .finished, note: "أُغلقت 2026-03-25، رسوم تمديد 32.50", userAdded: false),
        InstallmentPlan(id: "tabby-minutes-20260223", platform: "Tabby", merchant: "Noon Minutes", title: "طلب نون مينتس", totalAmount: 305.47, installmentAmount: 76.37, currency: "SAR", totalPayments: 4, paidPayments: 4, nextDueDate: nil, paymentMethod: "بطاقتك المرتبطة", status: .finished, note: "أُغلقت 2026-05-03، رسوم تمديد 14.50", userAdded: false),
        InstallmentPlan(id: "tabby-star-20260306", platform: "Tabby", merchant: "Noon Star", title: "طلب نون ستار", totalAmount: 130.48, installmentAmount: 32.62, currency: "SAR", totalPayments: 4, paidPayments: 4, nextDueDate: nil, paymentMethod: "بطاقتك المرتبطة", status: .finished, note: "أُغلقت 2026-06-01، رسوم تمديد 14.50", userAdded: false),
        InstallmentPlan(id: "tabby-noon-20260401", platform: "Tabby", merchant: "Noon", title: "طلب نون", totalAmount: 625.18, installmentAmount: 156.30, currency: "SAR", totalPayments: 4, paidPayments: 4, nextDueDate: nil, paymentMethod: "بطاقتك المرتبطة", status: .finished, note: "أُغلقت 2026-06-25", userAdded: false),
        InstallmentPlan(id: "tabby-zyros-20260414", platform: "Tabby", merchant: "Zyros", title: "طلب Zyros", totalAmount: 1369.67, installmentAmount: 228.28, currency: "SAR", totalPayments: 6, paidPayments: 6, nextDueDate: nil, paymentMethod: "بطاقتك المرتبطة", status: .finished, note: "أُغلقت 2026-09-23 بعد تعثر مؤقت في مايو، رسوم تمديد 118", userAdded: false),
        InstallmentPlan(id: "tabby-rasees-20260727", platform: "Tabby", merchant: "Rasees Perfumes", title: "طلب رسيس للعطور", totalAmount: 382.85, installmentAmount: 95.72, currency: "SAR", totalPayments: 4, paidPayments: 4, nextDueDate: nil, paymentMethod: "بطاقتك المرتبطة", status: .finished, note: "أُغلقت 2026-10-23", userAdded: false),
        InstallmentPlan(id: "tabby-refund-20260703", platform: "Tabby", merchant: "Noon", title: "طلب نون مسترد", totalAmount: 4225.07, installmentAmount: 352.09, currency: "SAR", totalPayments: 12, paidPayments: 0, nextDueDate: nil, paymentMethod: "بطاقتك المرتبطة", status: .finished, note: "استُردت الدفعة الأولى 352.09 نفس يوم الشراء 2026-07-03، لا متبقٍ ظاهر", userAdded: false),
        InstallmentPlan(id: "tabby-refund-20260829", platform: "Tabby", merchant: "Noon", title: "طلب نون مسترد", totalAmount: 5107.60, installmentAmount: 638.45, currency: "SAR", totalPayments: 8, paidPayments: 0, nextDueDate: nil, paymentMethod: "بطاقتك المرتبطة", status: .finished, note: "استُردت الدفعة الأولى 638.45 نفس اليوم 2026-08-29", userAdded: false),
        InstallmentPlan(id: "tabby-refund-20261125", platform: "Tabby", merchant: "Noon", title: "طلب نون مسترد", totalAmount: 4426.50, installmentAmount: 368.88, currency: "SAR", totalPayments: 12, paidPayments: 0, nextDueDate: nil, paymentMethod: "بطاقتك المرتبطة", status: .finished, note: "استُردت الدفعة الأولى 368.88 نفس اليوم 2026-11-25", userAdded: false),
        InstallmentPlan(id: "tabby-refund-20261128", platform: "Tabby", merchant: "Noon", title: "طلب نون مسترد", totalAmount: 4471.54, installmentAmount: 745.26, currency: "SAR", totalPayments: 6, paidPayments: 0, nextDueDate: nil, paymentMethod: "بطاقتك المرتبطة", status: .finished, note: "استُردت الدفعة الأولى 745.26 نفس اليوم 2026-11-28", userAdded: false),
        InstallmentPlan(id: "tamara-refund-noon-20260906", platform: "Tamara", merchant: "Noon", title: "طلب نون مسترد", totalAmount: 431.20, installmentAmount: 45.00, currency: "SAR", totalPayments: nil, paidPayments: nil, nextDueDate: nil, paymentMethod: "", status: .finished, note: "مسترجع بالكامل 2026-09-06، كان المدفوع 45", userAdded: false),
        InstallmentPlan(id: "tamara-refund-ok-20261118", platform: "Tamara", merchant: "OK SHOP", title: "طلب أوكي مسترد", totalAmount: 338.90, installmentAmount: 84.73, currency: "SAR", totalPayments: nil, paidPayments: nil, nextDueDate: nil, paymentMethod: "", status: .finished, note: "مسترجع بالكامل 2026-11-18، كان المدفوع 84.73", userAdded: false),
    ]
}

// MARK: - Category identity

enum ExpenseCategory {
    static let all = ["تسوق", "مشتريات أونلاين", "سحب نقدي", "مطاعم", "مواصلات",
                      "فواتير", "ترفيه", "صحة", "تعليم", "تقنية", "سفر",
                      "اشتراكات", "أقساط", "دخل", "أخرى"]
    static let kinds = ["صرف", "مشتريات", "مشتريات أونلاين", "سحب نقدي",
                        "اشتراك", "قسط", "دخل"]
    static func icon(_ c: String) -> String {
        switch c {
        case "تسوق": return "bag.fill"
        case "مشتريات أونلاين": return "cart.fill"
        case "سحب نقدي": return "banknote.fill"
        case "أقساط": return "calendar.badge.clock"
        case "دخل", "راتب": return "plus.circle.fill"
        case "مطاعم": return "fork.knife"
        case "مواصلات": return "car.fill"
        case "فواتير": return "doc.text.fill"
        case "ترفيه": return "play.tv.fill"
        case "صحة": return "heart.fill"
        case "تعليم": return "book.fill"
        case "تقنية": return "iphone"
        case "سفر": return "airplane"
        case "اشتراكات": return "rectangle.stack.fill"
        default: return "tag.fill"
        }
    }
    static func color(_ c: String) -> Color {
        switch c {
        case "تسوق": return Theme.coral
        case "مشتريات أونلاين": return Theme.violet
        case "سحب نقدي": return .orange
        case "أقساط": return .indigo
        case "دخل", "راتب": return .green
        case "مطاعم": return .orange
        case "مواصلات": return .blue
        case "فواتير": return .indigo
        case "ترفيه": return Theme.violet
        case "صحة": return .pink
        case "تعليم": return .teal
        case "تقنية": return Color(red: 0.05, green: 0.68, blue: 0.82)
        case "سفر": return .cyan
        case "اشتراكات": return Theme.gold
        default: return .gray
        }
    }
}

struct CategoryTile: View {
    let category: String
    var size: CGFloat = 46
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.32, style: .continuous)
                .fill(LinearGradient(colors: [ExpenseCategory.color(category).opacity(0.95),
                                              ExpenseCategory.color(category).opacity(0.65)],
                                     startPoint: .topLeading, endPoint: .bottomTrailing))
            RoundedRectangle(cornerRadius: size * 0.32, style: .continuous)
                .fill(LinearGradient(colors: [.white.opacity(0.35), .clear],
                                     startPoint: .top, endPoint: .center))
            Image(systemName: ExpenseCategory.icon(category))
                .font(.system(size: size * 0.42, weight: .semibold))
                .foregroundStyle(.white)
        }
        .frame(width: size, height: size)
        .overlay(RoundedRectangle(cornerRadius: size * 0.32, style: .continuous)
            .strokeBorder(.white.opacity(0.7), lineWidth: 0.8))
        .shadow(color: ExpenseCategory.color(category).opacity(0.35), radius: 8, y: 5)
        .accessibilityHidden(true)
    }
}


/// شارة بنك واضحة في بطاقة كل عملية: SAB / D360 / برق / تسهيل (بسيطة) / Apple / Google Play.
struct BankBadge: View {
    let bank: String
    static func color(_ bank: String) -> Color {
        switch bank {
        case "SAB": return Color(red: 0.85, green: 0.05, blue: 0.15)
        case "D360": return Color(red: 0.00, green: 0.55, blue: 0.55)
        case "برق": return Color(red: 0.45, green: 0.25, blue: 0.85)
        case "تسهيل (بسيطة)": return Color(red: 0.05, green: 0.35, blue: 0.85)
        case "Apple": return Color(red: 0.15, green: 0.15, blue: 0.18)
        case "Google Play": return Color(red: 0.05, green: 0.65, blue: 0.35)
        default: return .gray
        }
    }
    var body: some View {
        Label(bank, systemImage: "building.columns.fill")
            .font(.caption2.weight(.bold))
            .foregroundStyle(Self.color(bank))
            .padding(.horizontal, 7).padding(.vertical, 2.5)
            .background(Self.color(bank).opacity(0.13), in: Capsule())
            .overlay(Capsule().strokeBorder(Self.color(bank).opacity(0.45), lineWidth: 0.8))
            .lineLimit(1)
    }
}

/// Installment platform logo tile (Tamara / Tabby / تسهيل ...), drawn locally.
struct PlatformTile: View {
    let platform: String
    var size: CGFloat = 52
    var body: some View { BrandTile(name: platform, size: size) }
}

// MARK: - Expenses

enum ExpensePeriod: String, CaseIterable, Identifiable {
    case all = "الكل", month = "هذا الشهر", last30 = "آخر ٣٠ يوماً"
    var id: String { rawValue }
}

struct MonthStat: Identifiable {
    var id: String { label }
    let label: String
    let total: Double
}
struct ExpenseCategoryStat: Identifiable {
    var id: String { category }
    let category: String
    let total: Double
}

struct ExpensesView: View {
    @EnvironmentObject var store: Store
    @State private var query = ""
    @State private var period: ExpensePeriod = .month
    @State private var category = "الكل"
    @State private var bank = "كل البنوك"
    @State private var sortByAmount = false
    @State private var editing: Expense?
    @State private var adding = false

    var filtered: [Expense] {
        var list = store.expenses
        switch period {
        case .all: break
        case .month:
            list = list.filter { Calendar.current.isDate($0.dateValue ?? .distantPast,
                                                         equalTo: Date(), toGranularity: .month) }
        case .last30:
            let cut = Calendar.current.date(byAdding: .day, value: -30, to: Date()) ?? Date()
            list = list.filter { ($0.dateValue ?? .distantPast) >= cut }
        }
        if category != "الكل" { list = list.filter { $0.category == category } }
        if bank != "كل البنوك" { list = list.filter { $0.bankLabel == bank } }
        if !query.isEmpty {
            list = list.filter {
                $0.title.localizedCaseInsensitiveContains(query) ||
                $0.merchant.localizedCaseInsensitiveContains(query) ||
                $0.category.localizedCaseInsensitiveContains(query) ||
                $0.bankLabel.localizedCaseInsensitiveContains(query)
            }
        }
        return list.sorted {
            sortByAmount ? $0.amount > $1.amount : $0.date > $1.date
        }
    }

    var periodTotal: Double {
        filtered.filter { $0.currency == "SAR" && !$0.isIncome }.map(\.amount).reduce(0, +)
    }
    var categoryStats: [ExpenseCategoryStat] {
        Dictionary(grouping: filtered.filter { $0.currency == "SAR" && !$0.isIncome }, by: \.category)
            .map { ExpenseCategoryStat(category: $0.key,
                                       total: $0.value.map(\.amount).reduce(0, +)) }
            .sorted { $0.total > $1.total }
    }
    var monthStats: [MonthStat] {
        let cal = Calendar.current
        let fmt = DateFormatter(); fmt.locale = Locale(identifier: "ar_SA")
        fmt.dateFormat = "MMM"
        return (0..<6).reversed().map { back in
            let d = cal.date(byAdding: .month, value: -back, to: Date()) ?? Date()
            let total = store.expenses.filter {
                $0.currency == "SAR" && !$0.isIncome &&
                cal.isDate($0.dateValue ?? .distantPast, equalTo: d, toGranularity: .month)
            }.map(\.amount).reduce(0, +)
            return MonthStat(label: fmt.string(from: d), total: total)
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    hero
                    filters
                    if !categoryStats.isEmpty { categorySection }
                    if store.expenses.count > 2 { monthsSection }
                    listSection
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 28)
            }
            .background(AmbientBackground())
            .navigationTitle("المصاريف")
            .searchable(text: $query, prompt: "ابحث بتاجر أو فئة")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button { adding = true } label: {
                        Image(systemName: "plus.circle.fill").font(.title3)
                    }
                    .accessibilityLabel("أضف مصروفاً")
                }
                ToolbarItem(placement: .topBarLeading) {
                    Menu {
                        Button { sortByAmount = false } label: {
                            Label("الأحدث أولاً", systemImage: "calendar")
                        }
                        Button { sortByAmount = true } label: {
                            Label("الأكبر مبلغاً", systemImage: "banknote")
                        }
                    } label: {
                        Image(systemName: "arrow.up.arrow.down.circle")
                    }
                    .accessibilityLabel("ترتيب المصاريف")
                }
            }
            .sheet(isPresented: $adding) { ExpenseEditView(expense: nil) }
            .sheet(item: $editing) { e in ExpenseEditView(expense: e) }
            .refreshable { await store.syncIfNeeded(force: true) }
        }
    }

    private var hero: some View {
        GlassCard(padding: 20, tint: Theme.coral) {
            VStack(alignment: .leading, spacing: 12) {
                Label("مصاريف \(period.rawValue)", systemImage: "wallet.pass.fill")
                    .font(.subheadline.weight(.medium)).foregroundStyle(.secondary)
                    .symbolRenderingMode(.hierarchical)
                Text(money(periodTotal))
                    .font(.system(.largeTitle, design: .rounded).weight(.bold))
                    .monospacedDigit().contentTransition(.numericText())
                HStack(spacing: 14) {
                    Label("\(filtered.count) عملية", systemImage: "list.bullet")
                    if !filtered.isEmpty {
                        Label("المتوسط \(money(periodTotal / Double(max(1, filtered.count))))",
                              systemImage: "chart.bar.fill")
                    }
                    Spacer()
                    Label(store.syncState, systemImage: "arrow.triangle.2.circlepath")
                        .lineLimit(1)
                }
                .font(.caption).foregroundStyle(.secondary)
                Text("تتحدث تلقائياً كل يوم من رسائل الشراء في بريدك، وتقدر تضيف بنفسك بزر +.")
                    .font(.caption2).foregroundStyle(.secondary)
            }
        }
    }

    private var filters: some View {
        VStack(spacing: 8) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(ExpensePeriod.allCases) { p in
                        FilterChip(title: p.rawValue, selected: period == p) {
                            withAnimation(.spring(response: 0.35, dampingFraction: 0.85)) {
                                period = p
                            }
                        }
                    }
                }
                .padding(.horizontal, 2)
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    FilterChip(title: "الكل", icon: "square.grid.2x2.fill",
                               selected: category == "الكل") { category = "الكل" }
                    ForEach(ExpenseCategory.all, id: \.self) { c in
                        let n = store.expenses.filter { $0.category == c }.count
                        if n > 0 || category == c {
                            FilterChip(title: c, icon: ExpenseCategory.icon(c), count: n,
                                       color: ExpenseCategory.color(c),
                                       selected: category == c) { category = c }
                        }
                    }
                }
                .padding(.horizontal, 2)
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    FilterChip(title: "كل البنوك", icon: "building.columns.fill",
                               selected: bank == "كل البنوك") { bank = "كل البنوك" }
                    ForEach(Expense.banks, id: \.self) { b in
                        let n = store.expenses.filter { $0.bankLabel == b }.count
                        if n > 0 {
                            FilterChip(title: b, icon: "building.columns.fill", count: n,
                                       color: BankBadge.color(b),
                                       selected: bank == b) { bank = b }
                        }
                    }
                }
                .padding(.horizontal, 2)
            }
        }
    }

    private var categorySection: some View {
        VStack(alignment: .leading, spacing: 10) {
            SectionHeader(title: "حسب الفئة", icon: "chart.pie.fill")
            GlassCard {
                VStack(spacing: 12) {
                    ForEach(categoryStats) { stat in
                        HStack(spacing: 10) {
                            CategoryTile(category: stat.category, size: 34)
                            VStack(alignment: .leading, spacing: 4) {
                                HStack {
                                    Text(stat.category).font(.subheadline.weight(.semibold))
                                    Spacer()
                                    Text(money(stat.total))
                                        .font(.subheadline.weight(.bold)).monospacedDigit()
                                    Text(periodTotal > 0
                                         ? "\(Int((stat.total / periodTotal * 100).rounded()))٪" : "")
                                        .font(.caption2).foregroundStyle(.secondary)
                                        .frame(minWidth: 38, alignment: .leading)
                                }
                                GeometryReader { geo in
                                    ZStack(alignment: .leading) {
                                        Capsule().fill(Theme.ink.opacity(0.08))
                                        Capsule()
                                            .fill(ExpenseCategory.color(stat.category))
                                            .frame(width: geo.size.width *
                                                   (periodTotal > 0 ? stat.total / periodTotal : 0))
                                    }
                                }
                                .frame(height: 7)
                            }
                        }
                    }
                }
            }
        }
    }

    private var monthsSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            SectionHeader(title: "آخر ٦ شهور", icon: "chart.bar.fill")
            GlassCard {
                Chart(monthStats) { stat in
                    BarMark(x: .value("الشهر", stat.label),
                            y: .value("المصاريف", stat.total))
                        .foregroundStyle(Theme.accentGradient)
                        .cornerRadius(7)
                }
                .frame(height: 150)
                .chartYAxis(.hidden)
            }
        }
    }

    private var listSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                SectionHeader(title: "العمليات", icon: "list.bullet.rectangle.fill")
                Spacer()
                Button { adding = true } label: {
                    Label("إضافة", systemImage: "plus")
                        .font(.subheadline.weight(.semibold))
                }
                .frame(minHeight: 44)
            }
            if filtered.isEmpty {
                GlassCard {
                    ContentUnavailableView {
                        Label("لا مصاريف هنا بعد", systemImage: "wallet.pass")
                    } description: {
                        Text("أضف أول مصروف بنفسك، أو انتظر المزامنة اليومية من رسائل الشراء.")
                    } actions: {
                        Button("أضف مصروفاً") { adding = true }
                            .buttonStyle(GlassPrimaryButtonStyle())
                    }
                }
            } else {
                GlassCard(padding: 8) {
                    VStack(spacing: 0) {
                        ForEach(Array(filtered.enumerated()), id: \.element.id) { idx, e in
                            expenseRow(e)
                            if idx < filtered.count - 1 {
                                Divider().overlay(Theme.ink.opacity(0.08))
                                    .padding(.leading, 66)
                            }
                        }
                    }
                }
            }
        }
    }

    private func expenseRow(_ e: Expense) -> some View {
        Button { editing = e } label: {
            HStack(spacing: 12) {
                BrandTile(name: e.title + " " + e.merchant, size: 46,
                          fallbackSymbol: ExpenseCategory.icon(e.category))
                VStack(alignment: .leading, spacing: 3) {
                    Text(e.title.isEmpty ? e.merchant : e.title)
                        .font(.body.weight(.semibold)).lineLimit(1)
                    Text([e.merchant, dayText(e.date), e.paymentMethod]
                        .filter { !$0.isEmpty }.joined(separator: " · "))
                        .font(.caption).foregroundStyle(.secondary).lineLimit(1)
                    HStack(spacing: 6) {
                        BankBadge(bank: e.bankLabel)
                        Label(e.userAdded ? "أضفته بنفسك" : "من رسالة شراء",
                          systemImage: e.userAdded ? "pencil.circle.fill" : "envelope.fill")
                        .font(.caption2)
                        .foregroundStyle(e.userAdded ? Theme.violet : Theme.gold)
                    }
                }
                Spacer(minLength: 8)
                VStack(alignment: .trailing, spacing: 2) {
                    Text("\(e.isIncome ? "+" : "−")\(money(e.amount))")
                        .font(.subheadline.weight(.bold)).monospacedDigit()
                        .foregroundStyle(e.isIncome ? Color.green : Theme.coral)
                    Text(e.category).font(.caption2).foregroundStyle(.secondary)
                }
            }
            .padding(.horizontal, 8).padding(.vertical, 7)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .contextMenu {
            Button { editing = e } label: { Label("تعديل", systemImage: "pencil") }
            Button(role: .destructive) {
                withAnimation { store.deleteExpense(e) }
            } label: { Label("حذف", systemImage: "trash") }
        }
        .accessibilityElement(children: .combine)
    }
}

struct ExpenseEditView: View {
    @EnvironmentObject var store: Store
    @Environment(\.dismiss) private var dismiss
    let expense: Expense?
    var presetKind: String? = nil
    @State private var title = ""
    @State private var merchant = ""
    @State private var amount = ""
    @State private var date = Date()
    @State private var category = "تسوق"
    @State private var kind = "صرف"
    @State private var payment = ""
    @State private var note = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("العملية") {
                    Picker("النوع", selection: $kind) {
                        ForEach(ExpenseCategory.kinds, id: \.self) { k in
                            Text(k).tag(k)
                        }
                    }
                    TextField("العنوان", text: $title)
                    TextField("التاجر / المتجر", text: $merchant)
                    TextField("المبلغ بالريال", text: $amount)
                        .keyboardType(.decimalPad)
                    DatePicker("التاريخ", selection: $date, displayedComponents: .date)
                    Picker("الفئة", selection: $category) {
                        ForEach(ExpenseCategory.all, id: \.self) { c in
                            Label(c, systemImage: ExpenseCategory.icon(c)).tag(c)
                        }
                    }
                    TextField("وسيلة الدفع (بنك / آخر ٤ أرقام)", text: $payment)
                    TextField("ملاحظة", text: $note)
                }
                if let expense {
                    Section {
                        Button("حذف المصروف", role: .destructive) {
                            store.deleteExpense(expense)
                            dismiss()
                        }
                    }
                }
            }
            .navigationTitle(expense == nil ? "عملية جديدة" : "تعديل عملية")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("إلغاء") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("حفظ") { save() }
                        .disabled(Double(amount.replacingOccurrences(of: ",", with: ".")) == nil)
                }
            }
            .onAppear {
                if let e = expense {
                    title = e.title; merchant = e.merchant
                    amount = String(e.amount); date = e.dateValue ?? Date()
                    category = e.category; payment = e.paymentMethod; note = e.note
                    kind = e.txnKind == "راتب" ? "دخل" : e.txnKind
                } else if let presetKind {
                    kind = presetKind
                    switch presetKind {
                    case "مشتريات": category = "تسوق"
                    case "مشتريات أونلاين": category = "مشتريات أونلاين"
                    case "سحب نقدي": category = "سحب نقدي"
                    case "اشتراك": category = "اشتراكات"
                    case "قسط": category = "أقساط"
                    case "دخل": category = "دخل"
                    default: break
                    }
                }
            }
        }
        .presentationDetents([.medium, .large])
    }

    private func save() {
        let value = Double(amount.replacingOccurrences(of: ",", with: ".")) ?? 0
        store.upsertExpense(Expense(
            id: expense?.id ?? "user-\(UUID().uuidString)",
            title: title.isEmpty ? merchant : title,
            merchant: merchant, amount: value, currency: "SAR",
            date: dayString(date), category: category,
            paymentMethod: payment,
            source: expense?.source ?? "يدوي", note: note,
            userAdded: expense?.userAdded ?? true, kind: kind))
        dismiss()
    }
}

// MARK: - Installments

struct InstallmentsView: View {
    @EnvironmentObject var store: Store
    @State private var filter: InstallmentStatus? = nil
    @State private var editing: InstallmentPlan?
    @State private var adding = false

    var filtered: [InstallmentPlan] {
        let list = filter == nil ? store.installments
                                  : store.installments.filter { $0.status == filter }
        return list.sorted {
            ($0.nextDue ?? .distantFuture) < ($1.nextDue ?? .distantFuture)
        }
    }
    var platformStats: [(platform: String, monthly: Double, remaining: Double, count: Int)] {
        Dictionary(grouping: store.activeInstallments, by: \.platform)
            .map { (platform: $0.key,
                    monthly: $0.value.map(\.installmentAmount).reduce(0, +),
                    remaining: $0.value.map(\.remainingAmount).reduce(0, +),
                    count: $0.value.count) }
            .sorted { $0.monthly > $1.monthly }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    hero
                    filters
                    if !platformStats.isEmpty { analysisSection }
                    plansSection
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 28)
            }
            .background(AmbientBackground())
            .navigationTitle("الأقساط الشهرية")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button { adding = true } label: {
                        Image(systemName: "plus.circle.fill").font(.title3)
                    }
                    .accessibilityLabel("أضف خطة أقساط")
                }
            }
            .sheet(isPresented: $adding) { InstallmentEditView(plan: nil) }
            .sheet(item: $editing) { p in InstallmentEditView(plan: p) }
            .refreshable { await store.syncIfNeeded(force: true) }
        }
    }

    private var hero: some View {
        GlassCard(padding: 20, tint: Theme.violet) {
            VStack(alignment: .leading, spacing: 12) {
                Label("التزامك الشهري بالأقساط", systemImage: "calendar.badge.clock")
                    .font(.subheadline.weight(.medium)).foregroundStyle(.secondary)
                    .symbolRenderingMode(.hierarchical)
                Text(money(store.installmentsMonthlyTotal))
                    .font(.system(.largeTitle, design: .rounded).weight(.bold))
                    .monospacedDigit().contentTransition(.numericText())
                HStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("المتبقي الكلي").font(.caption2).foregroundStyle(.secondary)
                        Text(money(store.installmentsRemainingTotal))
                            .font(.subheadline.weight(.bold)).monospacedDigit()
                    }
                    VStack(alignment: .leading, spacing: 2) {
                        Text("خطط نشطة").font(.caption2).foregroundStyle(.secondary)
                        Text("\(store.activeInstallments.count)")
                            .font(.subheadline.weight(.bold)).monospacedDigit()
                    }
                    Spacer()
                    if let due = store.nextInstallment {
                        VStack(alignment: .trailing, spacing: 2) {
                            Text("أقرب موعد").font(.caption2).foregroundStyle(.secondary)
                            Text(due.nextDueText)
                                .font(.subheadline.weight(.bold))
                                .foregroundStyle((due.daysLeft ?? 99) <= 3
                                                 ? Theme.coral : Theme.gold)
                        }
                    }
                }
                Text("تابي وتمارا وتسهيل (بسيطة) وأي منصة أخرى — تتحدث يومياً من رسائل الأقساط في بريدك.")
                    .font(.caption2).foregroundStyle(.secondary)
            }
        }
    }

    private var filters: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                FilterChip(title: "الكل", icon: "square.grid.2x2.fill",
                           count: store.installments.count,
                           selected: filter == nil) { filter = nil }
                ForEach(InstallmentStatus.allCases) { st in
                    let n = store.installments.filter { $0.status == st }.count
                    if n > 0 || filter == st {
                        FilterChip(title: st.label, icon: st.icon, count: n,
                                   color: st.color,
                                   selected: filter == st) { filter = st }
                    }
                }
            }
            .padding(.horizontal, 2)
        }
    }

    private var analysisSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            SectionHeader(title: "تحليل حسب المنصة", icon: "chart.bar.fill")
            GlassCard {
                VStack(spacing: 14) {
                    ForEach(platformStats, id: \.platform) { stat in
                        HStack(spacing: 12) {
                            PlatformTile(platform: stat.platform, size: 42)
                            VStack(alignment: .leading, spacing: 4) {
                                HStack {
                                    Text(stat.platform).font(.subheadline.weight(.semibold))
                                    Text("\(stat.count) خطة")
                                        .font(.caption2).foregroundStyle(.secondary)
                                    Spacer()
                                    Text("\(money(stat.monthly))/شهر")
                                        .font(.subheadline.weight(.bold)).monospacedDigit()
                                }
                                GeometryReader { geo in
                                    ZStack(alignment: .leading) {
                                        Capsule().fill(Theme.ink.opacity(0.08))
                                        Capsule().fill(Theme.accentGradient)
                                            .frame(width: geo.size.width *
                                                   (store.installmentsMonthlyTotal > 0
                                                    ? stat.monthly / store.installmentsMonthlyTotal
                                                    : 0))
                                    }
                                }
                                .frame(height: 7)
                                Text("المتبقي \(money(stat.remaining))")
                                    .font(.caption2).foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
        }
    }

    private var plansSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                SectionHeader(title: "خطط الأقساط", icon: "rectangle.stack.fill")
                Spacer()
                Button { adding = true } label: {
                    Label("إضافة", systemImage: "plus")
                        .font(.subheadline.weight(.semibold))
                }
                .frame(minHeight: 44)
            }
            if filtered.isEmpty {
                GlassCard {
                    ContentUnavailableView {
                        Label("لا أقساط هنا بعد", systemImage: "calendar.badge.clock")
                    } description: {
                        Text("أضف خطة تابي أو تمارا أو تسهيل (بسيطة) بنفسك، أو انتظر المزامنة اليومية.")
                    } actions: {
                        Button("أضف خطة") { adding = true }
                            .buttonStyle(GlassPrimaryButtonStyle())
                    }
                }
            } else {
                ForEach(filtered) { plan in
                    planCard(plan)
                }
            }
        }
    }

    private func planCard(_ p: InstallmentPlan) -> some View {
        GlassCard(tint: p.status == .overdue ? .red : nil) {
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 12) {
                    ZStack(alignment: .bottomTrailing) {
                        PlatformTile(platform: p.platform)
                        BrandTile(name: p.merchant, size: 26)
                            .overlay(RoundedRectangle(cornerRadius: 8, style: .continuous)
                                .strokeBorder(.white, lineWidth: 1.5))
                            .offset(x: 6, y: 6)
                    }
                    VStack(alignment: .leading, spacing: 3) {
                        Text(p.title.isEmpty ? p.merchant : p.title)
                            .font(.body.weight(.semibold)).lineLimit(1)
                        Text([p.platform, p.merchant].filter { !$0.isEmpty }
                            .joined(separator: " · "))
                            .font(.caption).foregroundStyle(.secondary).lineLimit(1)
                    }
                    Spacer(minLength: 8)
                    VStack(alignment: .trailing, spacing: 4) {
                        Text(money(p.installmentAmount))
                            .font(.headline.weight(.bold)).monospacedDigit()
                        Text("/ شهر").font(.caption2).foregroundStyle(.secondary)
                    }
                }
                if let total = p.totalPayments, let paid = p.paidPayments {
                    VStack(spacing: 6) {
                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                Capsule().fill(Theme.ink.opacity(0.08))
                                Capsule().fill(Theme.accentGradient)
                                    .frame(width: geo.size.width * p.progress)
                            }
                        }
                        .frame(height: 9)
                        HStack {
                            Text("دفعت \(paid) من \(total)")
                            Spacer()
                            Text("باقي \(p.remainingPayments) دفعات · \(money(p.remainingAmount))")
                                .fontWeight(.semibold)
                        }
                        .font(.caption).foregroundStyle(.secondary)
                    }
                }
                HStack(spacing: 8) {
                    Label(p.status.label, systemImage: p.status.icon)
                        .font(.caption.weight(.bold))
                        .padding(.horizontal, 9).padding(.vertical, 4)
                        .background(p.status.color.opacity(0.15), in: Capsule())
                        .foregroundStyle(p.status.color)
                    if p.nextDueDate != nil {
                        Label("الموعد \(p.nextDueText)", systemImage: "calendar")
                            .font(.caption)
                            .foregroundStyle((p.daysLeft ?? 99) <= 3 && p.status != .finished
                                             ? Theme.coral : .secondary)
                    }
                    if !p.paymentMethod.isEmpty {
                        Label(p.paymentMethod, systemImage: "creditcard.fill")
                            .font(.caption).foregroundStyle(.secondary).lineLimit(1)
                    }
                }
                if !p.note.isEmpty {
                    Text(p.note).font(.caption2).foregroundStyle(.secondary)
                }
                HStack(spacing: 10) {
                    if p.status == .active || p.status == .overdue {
                        Button {
                            withAnimation(.spring(response: 0.4, dampingFraction: 0.85)) {
                                store.markInstallmentPaid(p)
                            }
                        } label: {
                            Label("دفعت القسط", systemImage: "checkmark.circle.fill")
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(GlassPrimaryButtonStyle())
                    }
                    Button { editing = p } label: {
                        Label("تعديل", systemImage: "pencil")
                    }
                    .buttonStyle(GlassButtonStyle())
                }
            }
        }
        .contextMenu {
            Button { editing = p } label: { Label("تعديل", systemImage: "pencil") }
            Button(role: .destructive) {
                withAnimation { store.deleteInstallment(p) }
            } label: { Label("حذف", systemImage: "trash") }
        }
    }
}

struct InstallmentEditView: View {
    @EnvironmentObject var store: Store
    @Environment(\.dismiss) private var dismiss
    let plan: InstallmentPlan?
    @State private var platform = "Tabby"
    @State private var merchant = ""
    @State private var title = ""
    @State private var total = ""
    @State private var installment = ""
    @State private var totalPayments = ""
    @State private var paidPayments = ""
    @State private var hasDue = true
    @State private var due = Date()
    @State private var payment = ""
    @State private var status: InstallmentStatus = .active
    @State private var note = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("الخطة") {
                    Picker("المنصة", selection: $platform) {
                        ForEach(["Tabby", "Tamara", "تسهيل (بسيطة)", "أخرى"], id: \.self) {
                            Text($0).tag($0)
                        }
                    }
                    TextField("المتجر", text: $merchant)
                    TextField("المنتج / العنوان", text: $title)
                    TextField("إجمالي المبلغ بالريال", text: $total)
                        .keyboardType(.decimalPad)
                    TextField("مبلغ القسط الشهري", text: $installment)
                        .keyboardType(.decimalPad)
                }
                Section("الدفعات") {
                    TextField("عدد الدفعات الكلي", text: $totalPayments)
                        .keyboardType(.numberPad)
                    TextField("الدفعات المدفوعة", text: $paidPayments)
                        .keyboardType(.numberPad)
                    Toggle("له موعد قادم", isOn: $hasDue)
                    if hasDue {
                        DatePicker("موعد القسط القادم", selection: $due,
                                   displayedComponents: .date)
                    }
                    TextField("البطاقة / البنك (آخر ٤ أرقام فقط)", text: $payment)
                    Picker("الحالة", selection: $status) {
                        ForEach(InstallmentStatus.allCases) { st in
                            Label(st.label, systemImage: st.icon).tag(st)
                        }
                    }
                    TextField("ملاحظة", text: $note)
                }
                if let plan {
                    Section {
                        Button("حذف الخطة", role: .destructive) {
                            store.deleteInstallment(plan)
                            dismiss()
                        }
                    }
                }
            }
            .navigationTitle(plan == nil ? "خطة أقساط جديدة" : "تعديل خطة")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("إلغاء") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("حفظ") { save() }
                        .disabled(Double(installment.replacingOccurrences(of: ",", with: ".")) == nil)
                }
            }
            .onAppear {
                if let p = plan {
                    platform = ["Tabby", "Tamara", "تسهيل (بسيطة)"].contains(p.platform)
                        ? p.platform : "أخرى"
                    merchant = p.merchant; title = p.title
                    total = p.totalAmount.map { String($0) } ?? ""
                    installment = String(p.installmentAmount)
                    totalPayments = p.totalPayments.map { String($0) } ?? ""
                    paidPayments = p.paidPayments.map { String($0) } ?? ""
                    hasDue = p.nextDueDate != nil
                    due = p.nextDue ?? Date()
                    payment = p.paymentMethod; status = p.status; note = p.note
                }
            }
        }
        .presentationDetents([.medium, .large])
    }

    private func save() {
        store.upsertInstallment(InstallmentPlan(
            id: plan?.id ?? "user-\(UUID().uuidString)",
            platform: platform, merchant: merchant,
            title: title.isEmpty ? merchant : title,
            totalAmount: Double(total.replacingOccurrences(of: ",", with: ".")),
            installmentAmount: Double(installment.replacingOccurrences(of: ",", with: ".")) ?? 0,
            currency: "SAR",
            totalPayments: Int(totalPayments),
            paidPayments: Int(paidPayments),
            nextDueDate: hasDue ? dayString(due) : nil,
            paymentMethod: payment, status: status, note: note,
            userAdded: plan?.userAdded ?? true))
        dismiss()
    }
}

// MARK: - More (calendar / stats / settings)

struct MoreView: View {
    @EnvironmentObject var store: Store
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 14) {
                    moreLink(icon: "calendar", color: Theme.coral,
                             title: "تقويم التجديدات والأقساط",
                             subtitle: "كل المواعيد القادمة بأيامها") {
                        CalendarView()
                    }
                    moreLink(icon: "chart.pie.fill", color: Theme.violet,
                             title: "الإحصائيات",
                             subtitle: "توزيع الاشتراكات وأغلاها") {
                        StatsView()
                    }
                    moreLink(icon: "gearshape.fill", color: Theme.gold,
                             title: "الإعدادات والمزامنة",
                             subtitle: store.syncState) {
                        SettingsView()
                    }
                    GlassCard(tint: Theme.gold) {
                        VStack(alignment: .leading, spacing: 8) {
                            Label("مالك كله في مكان واحد", systemImage: "sparkles")
                                .font(.headline).symbolRenderingMode(.hierarchical)
                            HStack(spacing: 16) {
                                miniStat("اشتراكات/شهر", money(store.monthlyTotal))
                                miniStat("أقساط/شهر", money(store.installmentsMonthlyTotal))
                                miniStat("مصاريف الشهر", money(store.expensesThisMonth))
                            }
                            Text("المزامنة اليومية تحدّث الاشتراكات والمصاريف والأقساط من رسائل بريدك، وإضافاتك اليدوية محفوظة على جهازك.")
                                .font(.caption).foregroundStyle(.secondary)
                        }
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 28)
            }
            .background(AmbientBackground())
            .navigationTitle("المزيد")
        }
    }

    private func miniStat(_ title: String, _ value: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title).font(.caption2).foregroundStyle(.secondary)
            Text(value).font(.subheadline.weight(.bold)).monospacedDigit()
        }
    }

    private func moreLink<Destination: View>(
        icon: String, color: Color, title: String, subtitle: String,
        @ViewBuilder destination: () -> Destination
    ) -> some View {
        NavigationLink { destination() } label: {
            GlassCard {
                HStack(spacing: 14) {
                    Image(systemName: icon)
                        .font(.title3.weight(.semibold)).foregroundStyle(.white)
                        .frame(width: 50, height: 50)
                        .background(LinearGradient(colors: [color.opacity(0.95),
                                                            color.opacity(0.65)],
                                                   startPoint: .topLeading,
                                                   endPoint: .bottomTrailing),
                                    in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous)
                            .strokeBorder(.white.opacity(0.7), lineWidth: 0.8))
                        .shadow(color: color.opacity(0.35), radius: 9, y: 5)
                    VStack(alignment: .leading, spacing: 3) {
                        Text(title).font(.body.weight(.semibold))
                            .foregroundStyle(Theme.ink)
                        Text(subtitle).font(.caption).foregroundStyle(.secondary)
                            .lineLimit(1)
                    }
                    Spacer()
                    Image(systemName: "chevron.left")
                        .font(.caption.weight(.bold)).foregroundStyle(.tertiary)
                }
            }
        }
        .buttonStyle(.plain)
    }
}
