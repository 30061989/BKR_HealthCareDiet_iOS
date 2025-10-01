//
//  MenuView.swift
//  HealthCareDiet_iOS
//

import SwiftUI

// MARK: - Food Category Enum
enum FoodCategory: String, CaseIterable, Identifiable {
    case all = "All"
    case riceDishes = "Rice Dishes"
    case soupsStews = "Soups & Stews"
    case grilledDishes = "Grilled Dishes"
    
    var id: String { rawValue }
    
    var displayName: String {
        switch self {
        case .all:
            return Localizable.all
        case .riceDishes:
            return Localizable.riceDishes
        case .soupsStews:
            return Localizable.soupsStews
        case .grilledDishes:
            return Localizable.grilledDishes
        }
    }
}

struct MenuView: View {
    var onClose: () -> Void
    var onOrder: ([CartItem]) -> Void
    @State private var cart: [CartItem] = []
    @State private var selectedCategory: FoodCategory = .all
    
    private var totalQuantity: Int {
        cart.reduce(0) { $0 + $1.quantity }
    }
    
    private var orderButtonStyle: PrimaryButtonType {
        return totalQuantity > 0 ? .primaryFill : .thirdFill
    }
    
    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text(Localizable.menu)
                    .padding(.leading, 16)
                Spacer()
                Button(action: {
                    onClose()
                }, label: {
                    Asset.Icons.icClose.swiftUIImage
                        .resizable()
                        .frame(width: 18, height: 18)
                })
                .padding(.trailing, 16)
            }
            categoryView
            listCategory
            orderView
        }
        .background(Asset.Colors.colorFFFFFF.swiftUIColor)
    }
    
    var categoryView: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(FoodCategory.allCases) { category in
                    PrimaryButton(isLoading: .constant(false), type: selectedCategory == category ? .primaryFill : .thirdFill, action: {
                        selectedCategory = category
                    }, label: {
                        HStack(spacing: 10) {
                            Text(category.displayName)
                        }.padding(.horizontal, 12)
                    })
                }
            }
        }
        .padding()
    }
    
    var listCategory: some View {
        List {
            ForEach(filteredCategories) { category in
                VStack(alignment: .leading) {
                    Text(category.name)
                        .font(FontFamily.Pretendard.semiBold.swiftUIFont(size: 20))
                        .foregroundStyle(Asset.Colors.color8E8E8E.swiftUIColor)
                    ForEach(category.dishes) { dish in
                        HStack(alignment: .bottom) {
                            Image(dish.imageName)
                                .resizable()
                                .scaledToFill()
                                .frame(width: 60, height: 60)
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                                .padding(.trailing, 8)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(dish.name)
                                    .font(FontFamily.Pretendard.medium.swiftUIFont(size: 16))
                                    .fontWeight(.bold)
                                    .lineLimit(1)
                                Text(dish.description)
                                    .font(FontFamily.Pretendard.medium.swiftUIFont(size: 12))
                                    .foregroundColor(.gray)
                                    .lineLimit(2)
                            }
                            
                            Spacer()
                            
                            QuantityControlView(cart: $cart, dish: dish)
                        }
                        .padding(.vertical, 4)
                        Divider()
                            .background(Asset.Colors.colorD0D0D0.swiftUIColor)
                            .padding(.leading, 73)
                            .hidden(category.dishes.last?.id == dish.id)
                    }
                }
                .listRowSeparator(.hidden)
            }
        }
        .listStyle(.plain)
    }
    
    var orderView: some View {
        VStack(spacing: 0) {
            Divider()
            
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(Localizable.totalNumberOfDishes)
                        .font(.caption)
                        .foregroundColor(.gray)
                    Text(String(cart.reduce(0) { $0 + $1.quantity }) + (Localizable.dish))
                        .font(.headline)
                        .fontWeight(.bold)
                }
                
                Spacer()
                PrimaryButton(isLoading: .constant(false), type: orderButtonStyle, action: {
                    if totalQuantity > 0 {
                        onOrder(cart)
                    }
                }, label: {
                    Text(Localizable.order)
                        .padding(.vertical, 12)
                        .frame(width: 120)
                })
            }
            .padding()
            .background(Color.white)
        }
        .frame(height: 100)
    }
    
    var filteredCategories: [Category] {
        if selectedCategory == .all {
            return koreanCategories
        } else {
            return koreanCategories.filter { $0.name == selectedCategory.rawValue }
        }
    }
}

#Preview {
    MenuView(onClose: {}, onOrder: {_ in })
}
