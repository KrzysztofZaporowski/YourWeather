#if DEBUG
    extension WeatherModel {
        static let mock = WeatherModel(
            coord: Coord(lon: 21.01, lat: 52.23),
            weather: [WeatherElement(id: 800, main: "Clear", description:
            "clear sky", icon: "01d")],
            base: "stations",
            main: Main(temp: 21.6, feelsLike: 20.8, tempMin: 16.0, tempMax:
            24.0, pressure: 1016, humidity: 58, seaLevel: nil, grndLevel:
            nil),
            visibility: 10000,
            wind: Wind(speed: 3.6, deg: 180, gust: nil),
            clouds: Clouds(all: 10),
            dt: 1700000000,
            sys: Sys(type: nil, id: nil, country: "PL", sunrise: 1699940000,
            sunset: 1699975000),
            timezone: 3600,
            id: 756135,
            name: "Warszawa",
            cod: 200
        )
    }
    #endif
