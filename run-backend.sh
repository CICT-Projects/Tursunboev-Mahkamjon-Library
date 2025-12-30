#!/usr/bin/env bash
# Скрипт для запуска всего проекта

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║     Система учета книг - Скрипт для запуска                   ║"
echo "║     Status: READY TO RUN                                      ║"
echo "╚════════════════════════════════════════════════════════════════╝"
echo ""

# Цвета для вывода
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}=== Проверка требований ===${NC}"
echo ""

# Проверка .NET
if command -v dotnet &> /dev/null; then
    DOTNET_VERSION=$(dotnet --version)
    echo -e "${GREEN}✓${NC} .NET найден: $DOTNET_VERSION"
else
    echo -e "${YELLOW}✗${NC} .NET не найден. Установите .NET 10 SDK"
    exit 1
fi

# Проверка Node.js
if command -v node &> /dev/null; then
    NODE_VERSION=$(node --version)
    echo -e "${GREEN}✓${NC} Node.js найден: $NODE_VERSION"
else
    echo -e "${YELLOW}✗${NC} Node.js не найден. Установите Node.js 18+"
    exit 1
fi

# Проверка npm
if command -v npm &> /dev/null; then
    NPM_VERSION=$(npm --version)
    echo -e "${GREEN}✓${NC} npm найден: $NPM_VERSION"
else
    echo -e "${YELLOW}✗${NC} npm не найден"
    exit 1
fi

echo ""
echo -e "${BLUE}=== Запуск Backend ===${NC}"
echo ""
echo -e "${YELLOW}Запускаю: cd backend && dotnet run${NC}"
echo "Приложение слушает на: https://localhost:5000"
echo ""
echo "⚠️  Для фронтенда откройте НОВЫЙ терминал и выполните:"
echo "   cd frontend"
echo "   npm install"
echo "   npm run dev"
echo ""
echo -e "${YELLOW}Нажмите Ctrl+C для остановки${NC}"
echo ""

cd backend
dotnet run
