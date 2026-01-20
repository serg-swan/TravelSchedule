//
//  MockData.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 09.11.2025.
//

import Foundation

struct CityMock {
    static let cities: [City] = [
        City(name: "Москва", stations: [
            CityStation(name: "Курский вокзал", code: ""),
            CityStation(name: "Казанский вокзал", code: ""),
            CityStation(name: "Ленинградский вокзал", code: ""),
            CityStation(name: "Ярославский вокзал", code: ""),
            CityStation(name: "Павелецкий вокзал", code: ""),
            CityStation(name: "Киевский вокзал", code: "")
        ]),
        
        City(name: "Санкт-Петербург", stations: [
            CityStation(name: "Московский вокзал", code: ""),
            CityStation(name: "Ладожский вокзал", code: ""),
            CityStation(name: "Финляндский вокзал", code: ""),
            CityStation(name: "Балтийский вокзал", code: ""),
            CityStation(name: "Витебский вокзал", code: ""),
            CityStation(name: "Станция Сестрорецк", code: "")
        ]),
        
        City(name: "Екатеринбург", stations: [
            CityStation(name: "Екатеринбург-Пасс.", code: ""),
            CityStation(name: "Станция Шарташ", code: ""),
            CityStation(name: "Станция Путёвка", code: ""),
            CityStation(name: "Станция Ельцино", code: ""),
            CityStation(name: "Станция Палкино", code: ""),
            CityStation(name: "Станция Гать", code: "")
        ]),
        
        City(name: "Новосибирск", stations: [
            CityStation(name: "Новосибирск-Главный", code: ""),
            CityStation(name: "Станция Речной вокзал", code: ""),
            CityStation(name: "Станция Заельцовская", code: ""),
            CityStation(name: "Станция Инская", code: ""),
            CityStation(name: "Станция Новосибирск-Южный", code: ""),
            CityStation(name: "Станция Сеятель", code: "")
        ]),
        
        City(name: "Казань", stations: [
            CityStation(name: "Казань-Пасс.", code: ""),
            CityStation(name: "Станция Вахитово", code: ""),
            CityStation(name: "Станция Адмиралтейская", code: ""),
            CityStation(name: "Станция Караваево", code: ""),
            CityStation(name: "Станция Лагерная", code: ""),
            CityStation(name: "Станция Юдино", code: "")
        ]),
        
        City(name: "Краснодар", stations: [
            CityStation(name: "Краснодар-1", code: ""),
            CityStation(name: "Станция Краснодар-Сорт.", code: ""),
            CityStation(name: "Станция Энем", code: ""),
            CityStation(name: "Станция Марьянская", code: ""),
            CityStation(name: "Станция Тихорецкая", code: ""),
            CityStation(name: "Станция Кавказская", code: "")
        ])
    ]
    
}
