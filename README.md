# YourWeather

YourWeather to aplikacja pogodowa na iPhone'a i iPada, napisana w SwiftUI. Pobiera bieżącą lokalizację użytkownika i wyświetla aktualną pogodę dla jego okolicy.

## Funkcje

- pobieranie lokalizacji po udzieleniu aplikacji uprawnienia,
- aktualna temperatura, opis pogody i nazwa miasta,
- temperatura minimalna i maksymalna, wilgotność, ciśnienie oraz prędkość wiatru,
- ponawianie próby po błędzie,
- dane pogodowe z OpenWeatherMap.

## Wymagania

- Xcode z obsługą iOS 27.2,
- iPhone lub iPad z iOS 27.2 lub nowszym albo symulator,
- klucz API OpenWeatherMap.

## Uruchomienie

1. Sklonuj repozytorium i otwórz `YourWeather.xcodeproj` w Xcode.
2. Utwórz plik `YourWeather/Secrets.swift` z kluczem API:

   ```swift
   enum Secrets {
       static let weatherAPIKey = "TWÓJ_KLUCZ_API"
   }
   ```

3. Wybierz cel **YourWeather** oraz urządzenie lub symulator i uruchom aplikację.
4. Zezwól na dostęp do lokalizacji, gdy aplikacja o to poprosi.

Nie udostępniaj ani nie commituj pliku `Secrets.swift` z prawdziwym kluczem API.

## Technologie

- Swift i SwiftUI,
- Core Location,
- OpenWeatherMap Current Weather API.
