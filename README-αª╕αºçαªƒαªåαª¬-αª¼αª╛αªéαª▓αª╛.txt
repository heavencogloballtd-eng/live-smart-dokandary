Live Smart Dokandary — Supabase + ৭ দিনের ফ্রি ট্রায়াল

চূড়ান্ত নিয়ম:
- নতুন দোকানদারের Signup সম্পন্ন হলেই ৭ দিনের ফ্রি ট্রায়াল শুরু হবে।
- Signup-এর সময় কোনো টাকা/TrxID লাগবে না।
- ৭ দিন শেষে ট্রায়াল শেষ হলে লগইন/ক্লাউড ডেটা অ্যাক্সেস বন্ধ হবে; ডেটা মুছবে না।
- দোকানদার Login পেজের “প্যাকেজ পেমেন্ট জমা দিন” থেকে আগের নম্বর/পাসওয়ার্ড দিয়ে ৳১৯৯ পেমেন্ট তথ্য জমা দেবে।
- Admin অনুমোদন করলে paid_until ৩০ দিন বাড়বে এবং একই অ্যাকাউন্ট আবার চালু হবে। নতুন অ্যাকাউন্ট লাগবে না।
- Admin Panel-এর ম্যানুয়াল “সক্রিয় করুন” বাটনও ৩০ দিনের জন্য চালু করে।

প্রথমবার Supabase সেটআপ:
1) Authentication > Providers > Phone OFF.
2) Authentication > Providers > Email ON এবং Confirm email OFF.
3) SQL Editor-এ supabase/Live_Smart_Dokandary_Supabase_Setup.sql সম্পূর্ণ Run করুন.
4) Admin অ্যাকাউন্ট আগে তৈরি করে থাকলে supabase/ADMIN_FIRST_SETUP.sql Run করুন. Admin নম্বর 01349459394 আগেই বসানো।
5) Admin Panel-এ পেমেন্ট গ্রহণের বিকাশ/রকেট/ব্যাংক তথ্য সেট করুন।

যদি পুরোনো Database ইতিমধ্যে তৈরি থাকে:
- মূল Setup SQL পুনরায় চালানোর বদলে supabase/7_DAY_TRIAL_MIGRATION.sql একবার Run করুন।

গুরুত্বপূর্ণ:
- Supabase Auth Email এখানে কেবল অভ্যন্তরীণ প্রযুক্তিগত পরিচয়; দোকানদারকে ইমেইল দিতে হয় না।
- Publishable/anon key frontend-এ থাকতে পারে; service_role/secret key কখনো HTML বা GitHub-এ দেবেন না।
- পুরোনো দোকানদারদের জন্য নতুন ৭ দিনের ট্রায়াল স্বয়ংক্রিয়ভাবে দেওয়া হবে না। তাদের Admin Panel থেকে ৩০ দিনের জন্য সক্রিয় করতে হবে।
- বাস্তব Supabase প্রকল্পে এই SQL চালানো, নতুন Signup, ৭ দিন পার হওয়ার পরীক্ষা, Payment approve ও অন্য ডিভাইসে Cloud Sync পরীক্ষা এখনো ব্যবহারকারীর Supabase-এ চালিয়ে যাচাই করতে হবে।
