# waqqad-agent-skills

**العربية** | [English](./README.en.md)

مستودع مركزي وخفيف لإدارة مهارات وكلاء البرمجة بالذكاء الاصطناعي (**Antigravity** و **Gemini CLI** و **OpenCode**).

يمكن لأي وكيل ذكاء اصطناعي قراءة ملف [`SETUP.md`](./SETUP.md) وتثبيت ملف المهارات المناسب للجهاز الحالي بدقة، دون سحب حزم أو محركات ثقيلة على الأجهزة محدودة الذاكرة.

## مبادئ التصميم

- **التثبيت من المصدر الأصلي (دون نسخ قديمة):** لا تُنسخ ملفات `SKILL.md` الخارجية داخل هذا المستودع؛ يقتصر المستودع على أوامر التثبيت من المصادر الأصلية وملفات تعريف البيئات.
- **ملفات تعريف واعية بموارد الجهاز:** تبقى الأجهزة المحلية (مثل Linux Mint XFCE بذاكرة 4 GB RAM وقسم 30 GB) خفيفة، بينما تُحصر أدوات التصيير والإخراج الثقيلة (Remotion و headless Chromium و Manim و TeXLive) في ملف `cloud-lab` فقط.
- **فصل المهارات الشخصية:** تُحفظ المهارات الخاصة والمطوّرة شخصياً (مثل `maqama-video` ومهارات العربية و RTL مستقبلاً) داخل مجلد [`custom-skills/`](./custom-skills/).

## ملفات التعريف (Profiles)

| الملف | البيئة المستهدفة | النطاق |
| :--- | :--- | :--- |
| `mobile` | Android / Termux / OpenCode / Antigravity | سير العمل الهندسي الأساسي ومهارات واجهات خفيفة |
| `desktop-linux` | Linux Mint / Windows 10 (Antigravity و OpenCode) | كل ما في `mobile` + فحص جودة الواجهات (anti-slop) وإرشادات تصميم الويب ومهارة `ffmpeg` الخفيفة |
| `cloud-lab` | GitHub Actions و Google Colab | مهارات الفيديو والرسوم والتصيير محلياً داخل المشروع (`.agents/skills/`) |

## البدء السريع

### الخيار الأول: توجيه وكيل الذكاء الاصطناعي إلى `SETUP.md`
وجّه **Antigravity** أو **Gemini CLI** أو **OpenCode** لقراءة [`SETUP.md`](./SETUP.md) واطلب منه تطبيق الملف المناسب (`mobile` أو `desktop-linux` أو `cloud-lab`).

### الخيار الثاني: تشغيل سكربت التثبيت
```bash
chmod +x install.sh
./install.sh --profile desktop-linux
```

شغّل `./install.sh --help` لعرض الوضع التفاعلي وخيار المعاينة `--dry-run`.

## هيكل المستودع

```text
waqqad-agent-skills/
├── README.md              # نظرة عامة ودليل البدء السريع (بالعربية)
├── README.en.md           # نظرة عامة ودليل البدء السريع (بالإنجليزية)
├── SETUP.md               # دليل مقروء للوكلاء يضم ملفات التعريف وقواعد التثبيت
├── install.sh             # سكربت تثبيت تفاعلي يدعم --profile
└── custom-skills/         # المهارات الشخصية (مثل maqama-video ومهارات العربية/RTL)
    └── .gitkeep
```
