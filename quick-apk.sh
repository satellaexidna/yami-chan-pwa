#!/bin/bash

echo "🎌 YAMI-CHAN PWA to APK Quick Builder"
echo "===================================="
echo ""
echo "Выбери способ создания APK:"
echo ""
echo "1) PWA Builder (Самый быстрый - рекомендуется)"
echo "2) Bubblewrap (Официальный инструмент Google)"
echo "3) Cordova (Альтернатива)"
echo "4) Android Studio (Полный контроль)"
echo "5) Показать подробное руководство"
echo ""
read -p "Выбери (1-5): " choice

case $choice in
  1)
    echo ""
    echo "📱 PWA Builder"
    echo "=============="
    echo ""
    echo "1. Перейди на: https://www.pwabuilder.com"
    echo "2. Введи URL твоего PWA (например: https://yami-chan-pwa.vercel.app)"
    echo "3. Нажми 'Start'"
    echo "4. Перейди в 'Publish' → 'Android'"
    echo "5. Нажми 'Generate' и скачай APK"
    echo ""
    echo "✨ Готово! Теперь можешь установить APK на Android"
    ;;
  2)
    echo ""
    echo "🛠️  Bubblewrap"
    echo "=============="
    echo ""
    echo "Установка:"
    echo "npm install -g @bubblewrap/cli"
    echo ""
    echo "Использование:"
    echo "bubblewrap init --manifest https://твой-url.com/manifest.json"
    echo "bubblewrap build"
    echo ""
    echo "APK будет в текущей директории"
    ;;
  3)
    echo ""
    echo "📦 Cordova"
    echo "=========="
    echo ""
    echo "npm install -g cordova"
    echo "cordova create yami-app com.yami.chan YamiChan"
    echo "cd yami-app"
    echo "cordova platform add android"
    echo "cordova build android --release"
    echo ""
    echo "APK в: platforms/android/app/build/outputs/apk/release/"
    ;;
  4)
    echo ""
    echo "🎨 Android Studio"
    echo "================="
    echo ""
    echo "1. Скачай: https://developer.android.com/studio"
    echo "2. Создай новый проект"
    echo "3. Добавь WebView"
    echo "4. Загрузи твой PWA URL"
    echo "5. Build → Generate Signed Bundle/APK"
    ;;
  5)
    cat APK-BUILD-GUIDE.md
    ;;
  *)
    echo "Неверный выбор"
    exit 1
    ;;
esac

echo ""
echo "📖 Для подробной информации смотри APK-BUILD-GUIDE.md"
