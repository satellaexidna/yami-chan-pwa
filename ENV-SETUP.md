# Environment Variables Setup

## Groq API Keys Configuration

YAMI-CHAN использует Groq API для AI функций. API ключи теперь хранятся в переменных окружения для безопасности.

### Для Vercel (Production)

1. **Перейди в Vercel Dashboard**
   - Открой свой проект YAMI-CHAN
   - Settings → Environment Variables

2. **Добавь переменные:**
   - `GROQ_KEY_1` = твой первый API ключ
   - `GROQ_KEY_2` = твой второй API ключ (опционально)
   - `GROQ_KEY_3` = твой третий API ключ (опционально)

3. **Получи API ключи:**
   - Перейди на https://console.groq.com/keys
   - Создай новый API ключ
   - Скопируй его в Vercel

4. **Перезагрузи приложение**
   - Vercel автоматически перезагрузит приложение

### Для Local Development

1. **Создай файл `.env.local`** в корне проекта:
   ```bash
   cp .env.example .env.local
   ```

2. **Отредактируй `.env.local`:**
   ```
   GROQ_KEY_1=your_actual_groq_key_here
   GROQ_KEY_2=your_second_key_here
   GROQ_KEY_3=your_third_key_here
   ```

3. **Запусти локальный сервер:**
   ```bash
   npm run dev
   ```

4. **Загрузи переменные в браузер:**
   - Добавь скрипт в index.html (опционально):
   ```html
   <script>
     // Load from .env.local during development
     window.GROQ_KEY_1 = process.env.GROQ_KEY_1;
     window.GROQ_KEY_2 = process.env.GROQ_KEY_2;
     window.GROQ_KEY_3 = process.env.GROQ_KEY_3;
   </script>
   ```

### Получение Groq API Ключей

1. **Создай аккаунт на Groq:**
   - Перейди на https://console.groq.com
   - Зарегистрируйся (бесплатно)

2. **Создай API ключ:**
   - Перейди в API Keys
   - Нажми "Create API Key"
   - Скопируй ключ (он больше не будет виден!)

3. **Используй ключи:**
   - Добавь в Vercel Environment Variables
   - Или в `.env.local` для локальной разработки

### Безопасность

⚠️ **ВАЖНО:**
- ❌ Никогда не коммитьте реальные API ключи в git
- ❌ Не публикуйте `.env.local` файл
- ✅ Используйте `.env.example` как шаблон
- ✅ Добавьте `.env.local` в `.gitignore` (уже добавлено)

### Проверка

Если ключи не установлены, приложение покажет в консоли:
```
No Groq API keys configured. Please set GROQ_KEY_1, GROQ_KEY_2, GROQ_KEY_3 in environment variables.
```

### Troubleshooting

**Проблема:** API ключи не работают в Vercel
- **Решение:** Перезагрузи приложение после добавления переменных
- Нажми "Redeploy" в Vercel Dashboard

**Проблема:** Локально работает, на Vercel нет
- **Решение:** Убедись что переменные добавлены в Vercel Settings
- Проверь имена переменных (должны быть точно: GROQ_KEY_1, GROQ_KEY_2, GROQ_KEY_3)

**Проблема:** "Invalid API key"
- **Решение:** Проверь что скопировал ключ полностью без пробелов
- Создай новый ключ на https://console.groq.com/keys

### Дополнительно

- **Документация Groq:** https://console.groq.com/docs
- **Документация Vercel Environment Variables:** https://vercel.com/docs/projects/environment-variables
- **Groq Pricing:** https://console.groq.com/pricing

---

Готово! Теперь твой YAMI-CHAN безопасно использует API ключи! 🎌
