import Foundation

struct Dish: Identifiable {
    let id = UUID()
    let name: String
    let category: String
    let description: String
    let imageName: String
}

struct Category: Identifiable {
    let id = UUID()
    let name: String
    let dishes: [Dish]
}

struct CartItem: Identifiable {
    let id = UUID()
    let dish: Dish
    var quantity: Int
}

//Dummy data remove when apply API
let koreanCategories = [
    Category(name: "Rice Dishes", dishes: [
        Dish(name: "Bibimbap", category: Localizable.riceDishes, description: Localizable.riceMixedWithVegetables, imageName: Asset.Images.Booking.imgBimbap.name),
        Dish(name: "Kimbap", category: Localizable.riceDishes, description: Localizable.seaweedRiceRollsWithMeat, imageName: Asset.Images.Booking.imgKimbap.name)
    ]),
    Category(name: "Soups & Stews", dishes: [
        Dish(name: "Kimchi Jjigae", category: Localizable.soupsStews, description: Localizable.spicyKimchiSoupWithTofuAndMeat, imageName: Asset.Images.Booking.imgKimchiJiigae.name),
        Dish(name: "Doenjang Guk", category: Localizable.soupsStews, description: Localizable.traditionalBeanPasteSoup, imageName: Asset.Images.Booking.imgDoenjangGuk.name)
    ]),
    Category(name: "Grilled Dishes", dishes: [
        Dish(name: "Bulgogi", category: Localizable.grilledDishes, description: Localizable.sweetMarinatedGrilledBeef, imageName: Asset.Images.Booking.imgBulgogi.name),
        Dish(name: "Samgyeopsal", category: Localizable.grilledDishes, description: Localizable.grilledPorkBellyWithLeaves, imageName: Asset.Images.Booking.imgSamgyeopsal.name)
    ])
]
