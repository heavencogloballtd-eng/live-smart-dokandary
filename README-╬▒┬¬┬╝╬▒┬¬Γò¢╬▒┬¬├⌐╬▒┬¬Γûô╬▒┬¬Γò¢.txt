Live Smart Dokandary — Supabase Connected Full Package

এই প্যাকেজে মূল অ্যাপের ডিজাইন, হিসাবের পেজ, LSD লোগো, Android ও Windows wrapper রাখা হয়েছে।
Supabase Project URL এবং Publishable Key আগের দেওয়া মানেই রাখা আছে। Secret/service_role key HTML-এ নেই।

যা কোডে করা হয়েছে:
১) Phone + password Supabase Auth (বাংলাদেশি 01... নম্বরকে +880... E.164-এ রূপান্তর করে Auth-এ পাঠায়)।
২) দোকানদারের profile ও payment তথ্য Supabase-এ জমা।
৩) প্রত্যেক Auth user-এর জন্য আলাদা shop_app_data JSONB cloud backup/sync।
৪) নিজের অ্যাকাউন্টের ডেটা আলাদা রাখতে RLS।
৫) Admin login-ও Supabase Auth দিয়ে; শুধু app_admins-এ অনুমোদিত user-ই Admin panel খুলতে পারবে।
৬) Admin panel থেকে সব দোকানদার দেখা, payment approve, account active/suspended করা—database RLS policy দিয়ে সীমাবদ্ধ।
৭) দোকানদার নিজের status active করতে পারবে না।
৮) পুরোনো লোকাল ডেটা ডিভাইসে অক্ষত থাকে; প্রথমবার ক্লাউডে কোনো row না থাকলে সেটি আপলোড হয়।

তোমার পরে করার কাজ (একবারে):
A. Supabase Dashboard > SQL Editor-এ supabase/Live_Smart_Dokandary_Supabase_Setup.sql সম্পূর্ণ Run করো।
B. Authentication > Providers > Phone চালু করো। OTP ছাড়া signup চাইলে Confirm phone বন্ধ করো (Supabase project-এ এই অপশন থাকলে)।
C. অ্যাপের 7 বার লোগোতে ট্যাপ করে Admin signup করো। Admin account-এর মোবাইল নম্বর Supabase Auth-এ +880... হিসেবে থাকবে।
D. SQL Editor-এ supabase/ADMIN_FIRST_SETUP.sql খোলো। +8801XXXXXXXXX জায়গায় Admin account-এর সঠিক ফোন বসিয়ে Run করো। এতে প্রথম Admin role অনুমোদিত হবে।
E. আবার অ্যাপে Admin login করো। এরপর Admin panel থেকে দোকানদারের পেমেন্ট অনুমোদন/সক্রিয়/স্থগিত করতে পারবে।
F. GitHub-এ ZIP extract করে সব ফাইল repository root-এ upload করো। Actions থেকে Android ও Windows workflow চালাও।

গুরুত্বপূর্ণ সীমাবদ্ধতা:
- Supabase Phone provider এবং Confirm phone configuration Dashboard-এ তোমাকেই একবার করতে হবে; এই ফাইল দিয়ে দূর থেকে Dashboard settings বদলানো যায় না।
- Supabase-এ OTP ছাড়া signup সম্ভব হবে কেবল Confirm phone বন্ধ থাকলে। Supabase যদি phone confirmation বাধ্যতামূলক করে, SMS provider/OTP ছাড়া phone signup সম্পন্ন হবে না।
- Forgot-password: নিরাপদ ফোন পাসওয়ার্ড রিসেটের জন্য Phone OTP বা আলাদা server-side Admin reset দরকার। এই প্যাকেজে অনিরাপদ লোকাল password reset বন্ধ করা হয়েছে; OTP-বিহীন self-service reset চালু করা হয়নি।
- Admin profile/payment display details এখনো device-local storage-এ; Admin authorization ও dealer/payment status Supabase-এ থাকে।
- Android/Windows build-এ internet connection লাগে, কারণ Supabase JS SDK CDN থেকে load হয়।
- Publishable key frontend-এ থাকা স্বাভাবিক; কখনো service_role/secret key frontend বা GitHub-এ দেবে না।

Build workflows:
.github/workflows/build-android.yml
.github/workflows/build-windows.yml

প্রকৃত build সফল হয়েছে কিনা GitHub Actions-এর green check এবং Artifacts থেকে APK/EXE ডাউনলোড করে পরীক্ষা করতে হবে।


=== OTP ছাড়া মোবাইল + পাসওয়ার্ড লগইন (No Twilio) ===
এই সংস্করণে Supabase Phone Auth ব্যবহার করা হয় না। মোবাইল নম্বরকে অ্যাপের ভেতরে একটি নির্দিষ্ট internal email identity-তে রূপান্তর করা হয়; ব্যবহারকারীকে কোনো ইমেইল দেখানো বা চাওয়া হয় না।

Supabase Dashboard-এ করণীয়:
1) Authentication > Providers > Phone: OFF রাখুন। Twilio Account SID/Auth Token/Sender Number লাগবে না।
2) Authentication > Providers > Email: ON রাখুন। Confirm email: OFF করুন।
3) SQL Editor-এ supabase/Live_Smart_Dokandary_Supabase_Setup.sql সম্পূর্ণ Run করুন।
4) অ্যাপে Admin Signup করুন। তারপর supabase/ADMIN_FIRST_SETUP.sql খুলে bd01XXXXXXXXX অংশে Admin-এর ১১ সংখ্যার নম্বর বসিয়ে Run করুন।
5) এরপর Admin Login করে দোকানদারের অ্যাকাউন্ট অনুমোদন করুন।

গুরুত্বপূর্ণ: Email confirmation OFF থাকায় অ্যাপ নিজেই ইমেইল যাচাই করে না; ফোন নম্বরের মালিকানা OTP দিয়ে প্রমাণিত হয় না। নম্বর পুনর্বণ্টন/অন্যের দখলে যাওয়ার ঝুঁকি আছে। অ্যাডমিন অনুমোদন ও শক্ত পাসওয়ার্ড ব্যবহার করুন। পাসওয়ার্ড কখনো SQL বা localStorage-এ সংরক্ষণ করা হয় না।
