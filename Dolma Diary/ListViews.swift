import SwiftUI
import Combine

@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)

// MARK: - ListViews
struct IngredientListView: View {
    @ObservedObject var manager: IngredientLedgerManager
    @State private var showAddEdit = false
    @State private var selectedEntry: IngredientLedgerEntry?
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(hex: "1A1A2E"),
                        Color(hex: "16213E"),
                        Color(hex: "0F3460")
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    if manager.entries.isEmpty {
                        emptyState(icon: "leaf.circle.fill", title: "No Ingredients", subtitle: "Add your first ingredient entry")
                    } else {
                        ScrollView(showsIndicators: false) {
                            VStack(spacing: 20) {
                                // Overview Cards Section
                                overviewSection
                                
                                // Stats Graph Section
                                statsGraphSection
                                
                                // Ingredients List
                                ingredientsSection
                            }
                            .padding(.horizontal, 16)
                            .padding(.top, 16)
                            .padding(.bottom, 24)
                        }
                    }
                }
                .navigationTitle("Ingredient Ledger")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: {
                            selectedEntry = nil
                            showAddEdit = true
                        }) {
                            ZStack {
                                Circle()
                                    .fill(LinearGradient(
                                        gradient: Gradient(colors: [Color(hex: "E94560"), Color(hex: "D63447")]),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ))
                                    .frame(width: 36, height: 36)
                                
                                Image(systemName: "plus")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.white)
                            }
                        }
                    }
                }
                .sheet(isPresented: $showAddEdit) {
                    if let selected = selectedEntry {
                        IngredientAddEditView(manager: manager, selectedEntry: selected, entry: selected)
                    } else {
                        IngredientAddEditView(manager: manager, selectedEntry: nil, entry: IngredientLedgerEntry(
                            ingredientName: "",
                            ingredientType: "Leaf",
                            regionalOrigin: "Hatay",
                            localVariety: "",
                            harvestSeason: "Spring",
                            supplierName: "",
                            villageName: "",
                            moistureLevelPercent: 0,
                            oilAcidityPercent: 0,
                            spiceStrengthLevel: 5,
                            preservationMethod: "Dried",
                            culturalNote: "",
                            sustainableSource: false,
                            organicCertified: false,
                            historicalUsage: "",
                            associatedDishVariation: "",
                            pairingSuggestion: "",
                            recordDate: Date(),
                            notes: ""
                        ))
                    }
                }
            }
        }
    }
    
    // Overview Cards
    private var overviewSection: some View {
        VStack(spacing: 70) {
            HStack(spacing: 12) {
                OverviewCard(
                    title: "Total Items",
                    value: "\(manager.entries.count)",
                    icon: "square.stack.3d.up.fill",
                    gradient: [Color(hex: "667EEA"), Color(hex: "764BA2")]
                )
                
                OverviewCard(
                    title: "Organic",
                    value: "\(organicCount)",
                    icon: "leaf.fill",
                    gradient: [Color(hex: "11998E"), Color(hex: "38EF7D")]
                )
            }
            
            HStack(spacing: 12) {
                OverviewCard(
                    title: "Sustainable",
                    value: "\(sustainableCount)",
                    icon: "globe.europe.africa.fill",
                    gradient: [Color(hex: "FA8BFF"), Color(hex: "2BD2FF")]
                )
                
                OverviewCard(
                    title: "Avg Strength",
                    value: String(format: "%.1f", avgSpiceStrength),
                    icon: "flame.fill",
                    gradient: [Color(hex: "F2994A"), Color(hex: "F2C94C")]
                )
            }
        }
    }
    
    // Stats Graph Section
    private var statsGraphSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Type Distribution")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                    Text("Ingredient breakdown analysis")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.white.opacity(0.6))
                }
                Spacer()
                
                // Total count badge
                HStack(spacing: 6) {
                    Image(systemName: "chart.bar.fill")
                        .font(.system(size: 12))
                    Text("\(manager.entries.count)")
                        .font(.system(size: 14, weight: .bold))
                }
                .foregroundColor(Color(hex: "667EEA"))
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    Capsule()
                        .fill(Color(hex: "667EEA").opacity(0.2))
                )
            }
            .padding(.top)
            .padding(.horizontal, 4)
            
            ZStack {
                // Outer glow
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(hex: "667EEA").opacity(0.2))
                    .blur(radius: 20)
                
                // Main card
                RoundedRectangle(cornerRadius: 24)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(hex: "1E1E2E"),
                                Color(hex: "2A2A3E")
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        Color.white.opacity(0.1),
                                        Color.white.opacity(0.05)
                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1
                            )
                    )
                
                VStack(spacing: 18) {
                    ForEach(ingredientTypeCounts.sorted(by: { $0.value > $1.value }), id: \.key) { type, count in
                        HStack(spacing: 14) {
                            // Icon with gradient background
                            ZStack {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                colorForType(type).opacity(0.3),
                                                colorForType(type).opacity(0.1)
                                            ]),
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 44, height: 44)
                                
                                Image(systemName: iconForType(type))
                                    .font(.system(size: 20, weight: .semibold))
                                    .foregroundColor(colorForType(type))
                            }
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(type)
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(.white)
                                
                                Text("\(count) items")
                                    .font(.system(size: 11, weight: .medium))
                                    .foregroundColor(.white.opacity(0.6))
                            }
                            .frame(width: 80, alignment: .leading)
                            
                            // Progress bar
                            GeometryReader { geo in
                                ZStack(alignment: .leading) {
                                    // Background
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color.white.opacity(0.08))
                                        .frame(height: 20)
                                    
                                    // Foreground bar with gradient
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(
                                            LinearGradient(
                                                gradient: Gradient(colors: [
                                                    colorForType(type),
                                                    colorForType(type).opacity(0.6)
                                                ]),
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                        .frame(
                                            width: max(40, CGFloat(count) / CGFloat(manager.entries.count) * geo.size.width),
                                            height: 20
                                        )
                                        .shadow(color: colorForType(type).opacity(0.5), radius: 4, x: 0, y: 2)
                                    
                                    // Percentage text
                                    Text("\(Int(Double(count) / Double(manager.entries.count) * 100))%")
                                        .font(.system(size: 10, weight: .bold))
                                        .foregroundColor(.white)
                                        .padding(.leading, 8)
                                }
                            }
                            .frame(height: 20)
                            
                            // Count badge
                            Text("\(count)")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(colorForType(type))
                                .frame(width: 38)
                                .padding(.vertical, 6)
                                .background(
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(colorForType(type).opacity(0.15))
                                )
                        }
                    }
                }
                .padding(22)
            }
            .shadow(color: Color.black.opacity(0.3), radius: 20, x: 0, y: 10)
        }
    }
    
    // Ingredients Section
    private var ingredientsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("All Ingredients")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.white)
                .padding(.horizontal, 4)
            
            ForEach(manager.entries) { item in
                IngredientCard(
                    item: item,
                    onEdit: {
                        selectedEntry = item
                        showAddEdit = true
                    },
                    onDelete: {
                        manager.delete(item.id)
                    }
                )
            }
        }
    }
    
    // Computed Properties
    private var organicCount: Int {
        manager.entries.filter { $0.organicCertified }.count
    }
    
    private var sustainableCount: Int {
        manager.entries.filter { $0.sustainableSource }.count
    }
    
    private var avgSpiceStrength: Double {
        guard !manager.entries.isEmpty else { return 0 }
        let total = manager.entries.reduce(0) { $0 + $1.spiceStrengthLevel }
        return Double(total) / Double(manager.entries.count)
    }
    
    private var ingredientTypeCounts: [String: Int] {
        var counts: [String: Int] = [:]
        for entry in manager.entries {
            counts[entry.ingredientType, default: 0] += 1
        }
        return counts
    }
    
    private func iconForType(_ type: String) -> String {
        switch type.lowercased() {
        case "leaf": return "leaf.fill"
        case "grain": return "circle.grid.3x3.fill"
        case "spice": return "sparkles"
        case "oil": return "drop.fill"
        default: return "circle.fill"
        }
    }
    
    private func colorForType(_ type: String) -> Color {
        switch type.lowercased() {
        case "leaf": return Color(hex: "11998E")
        case "grain": return Color(hex: "F2994A")
        case "spice": return Color(hex: "E94560")
        case "oil": return Color(hex: "F2C94C")
        default: return Color(hex: "667EEA")
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
// MARK: - Overview Card
struct OverviewCard: View {
    let title: String
    let value: String
    let icon: String
    let gradient: [Color]
    
    var body: some View {
        ZStack {
            // Outer glow layer
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: gradient),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .blur(radius: 15)
                .opacity(0.6)
            
            // Main card background
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(hex: "1E1E2E"),
                            Color(hex: "2A2A3E")
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    gradient[0].opacity(0.6),
                                    gradient[1].opacity(0.3)
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1.5
                        )
                )
            
            // Content
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        gradient[0].opacity(0.3),
                                        gradient[1].opacity(0.15)
                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 42, height: 42)
                        
                        Image(systemName: icon)
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(gradient[0])
                    }
                    Spacer()
                    
                    // Decorative dots
                    HStack(spacing: 3) {
                        ForEach(0..<3) { _ in
                            Circle()
                                .fill(gradient[0].opacity(0.3))
                                .frame(width: 4, height: 4)
                        }
                    }
                }
                
                Spacer()
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(value)
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.white)
                        .shadow(color: gradient[0].opacity(0.5), radius: 8, x: 0, y: 4)
                    
                    Text(title)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.white.opacity(0.7))
                        .textCase(.uppercase)
                        .tracking(0.5)
                }
            }
            .padding(18)
        }
        .frame(height: 120)
        .shadow(color: gradient[0].opacity(0.3), radius: 15, x: 0, y: 8)
    }
}
@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
// MARK: - Ingredient Card
struct IngredientCard: View {
    let item: IngredientLedgerEntry
    let onEdit: () -> Void
    let onDelete: () -> Void
    
    var body: some View {
        ZStack {
            // Outer glow effect
            RoundedRectangle(cornerRadius: 24)
                .fill(accentColor.opacity(0.3))
                .blur(radius: 20)
                .offset(y: 5)
            
            // Main card background with glassmorphism
            RoundedRectangle(cornerRadius: 24)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(hex: "1E1E2E"),
                            Color(hex: "2A2A3E")
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    accentColor.opacity(0.5),
                                    accentColor.opacity(0.2),
                                    Color.white.opacity(0.1)
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1.5
                        )
                )
            
            VStack(alignment: .leading, spacing: 16) {
                // Header Section
                HStack(alignment: .top, spacing: 14) {
                    // Icon with premium background
                    ZStack {
                        // Outer ring
                        Circle()
                            .stroke(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        accentColor.opacity(0.6),
                                        accentColor.opacity(0.3)
                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 2
                            )
                            .frame(width: 62, height: 62)
                        
                        // Inner circle with gradient
                        Circle()
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        accentColor.opacity(0.25),
                                        accentColor.opacity(0.1)
                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 56, height: 56)
                        
                        Image(systemName: typeIcon)
                            .font(.system(size: 26, weight: .semibold))
                            .foregroundColor(accentColor)
                            .shadow(color: accentColor.opacity(0.5), radius: 4, x: 0, y: 2)
                    }
                    
                    VStack(alignment: .leading, spacing: 6) {
                        Text(item.ingredientName)
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                        
                        HStack(spacing: 6) {
                            Circle()
                                .fill(accentColor)
                                .frame(width: 6, height: 6)
                            
                            Text(item.ingredientType)
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 8) {
                        // Location badge
                        HStack(spacing: 5) {
                            Image(systemName: "location.fill")
                                .font(.system(size: 11, weight: .semibold))
                            Text(item.regionalOrigin)
                                .font(.system(size: 12, weight: .bold))
                        }
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .background(
                            Capsule()
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            accentColor.opacity(0.4),
                                            accentColor.opacity(0.2)
                                        ]),
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .overlay(
                                    Capsule()
                                        .stroke(accentColor.opacity(0.5), lineWidth: 1)
                                )
                        )
                        .shadow(color: accentColor.opacity(0.4), radius: 6, x: 0, y: 3)
                        
                        // Organic badge
                        if item.organicCertified {
                            HStack(spacing: 5) {
                                Image(systemName: "leaf.circle.fill")
                                    .font(.system(size: 11, weight: .semibold))
                                Text("Organic")
                                    .font(.system(size: 11, weight: .bold))
                            }
                            .foregroundColor(Color(hex: "11998E"))
                            .padding(.horizontal, 10)
                            .padding(.vertical, 6)
                            .background(
                                Capsule()
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                Color(hex: "11998E").opacity(0.3),
                                                Color(hex: "11998E").opacity(0.15)
                                            ]),
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        )
                                    )
                                    .overlay(
                                        Capsule()
                                            .stroke(Color(hex: "11998E").opacity(0.5), lineWidth: 1)
                                    )
                            )
                            .shadow(color: Color(hex: "11998E").opacity(0.3), radius: 4, x: 0, y: 2)
                        }
                    }
                }
                
                // Premium Divider with gradient
                ZStack {
                    Rectangle()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color.white.opacity(0),
                                    accentColor.opacity(0.4),
                                    Color.white.opacity(0)
                                ]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(height: 1)
                    
                    HStack(spacing: 4) {
                        ForEach(0..<5) { _ in
                            Circle()
                                .fill(accentColor.opacity(0.3))
                                .frame(width: 3, height: 3)
                        }
                    }
                }
                
                // Details Grid with enhanced badges
                VStack(spacing: 11) {
                    HStack(spacing: 11) {
                        PremiumDetailBadge(icon: "calendar", text: item.harvestSeason, color: Color(hex: "667EEA"))
                        Spacer()
                        PremiumDetailBadge(icon: "flame.fill", text: "\(item.spiceStrengthLevel)/10", color: Color(hex: "E94560"))
                    }
                    
                    HStack(spacing: 11) {
                        PremiumDetailBadge(icon: "person.fill", text: item.supplierName.isEmpty ? "Unknown" : item.supplierName, color: Color(hex: "11998E"))
                        Spacer()
                        PremiumDetailBadge(icon: "snowflake", text: item.preservationMethod, color: Color(hex: "2BD2FF"))
                    }
                    
                    HStack(spacing: 11) {
                        PremiumDetailBadge(icon: "drop.fill", text: String(format: "%.1f%% Moisture", item.moistureLevelPercent), color: Color(hex: "667EEA"))
                        Spacer()
                        PremiumDetailBadge(icon: "aqi.medium", text: String(format: "%.1f%% Acidity", item.oilAcidityPercent), color: Color(hex: "F2994A"))
                    }
                }
            }
            .padding(20)
        }
        .shadow(color: accentColor.opacity(0.25), radius: 20, x: 0, y: 10)
        .onTapGesture(perform: onEdit)
        .contextMenu {
            Button(action: onEdit) {
                Label("Edit", systemImage: "pencil")
            }
            Button(role: .destructive, action: onDelete) {
                Label("Delete", systemImage: "trash.fill")
            }
        }
    }
    
    private var typeIcon: String {
        switch item.ingredientType.lowercased() {
        case "leaf": return "leaf.fill"
        case "grain": return "circle.grid.3x3.fill"
        case "spice": return "sparkles"
        case "oil": return "drop.fill"
        default: return "circle.fill"
        }
    }
    
    private var accentColor: Color {
        switch item.ingredientType.lowercased() {
        case "leaf": return Color(hex: "11998E")
        case "grain": return Color(hex: "F2994A")
        case "spice": return Color(hex: "E94560")
        case "oil": return Color(hex: "F2C94C")
        default: return Color(hex: "667EEA")
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
// MARK: - Detail Badge
struct DetailBadge: View {
    let icon: String
    let text: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 12))
                .foregroundColor(color)
            
            Text(text)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.white.opacity(0.9))
                .lineLimit(1)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(color.opacity(0.15))
        )
    }
}
@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
// MARK: - Premium Detail Badge
struct PremiumDetailBadge: View {
    let icon: String
    let text: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 7) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                color.opacity(0.3),
                                color.opacity(0.15)
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 28, height: 28)
                
                Image(systemName: icon)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(color)
            }
            
            Text(text)
                .font(.system(size: 13, weight: .semibold))
                .foregroundColor(.white)
                .lineLimit(1)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            color.opacity(0.2),
                            color.opacity(0.1)
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(color.opacity(0.3), lineWidth: 1)
                )
        )
        .shadow(color: color.opacity(0.2), radius: 4, x: 0, y: 2)
    }
}
@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
// MARK: - Empty State
@ViewBuilder
func emptyState(icon: String, title: String, subtitle: String) -> some View {
    VStack(spacing: 16) {
        ZStack {
            Circle()
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(hex: "667EEA").opacity(0.2),
                            Color(hex: "764BA2").opacity(0.2)
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: 100, height: 100)
            
            Image(systemName: icon)
                .font(.system(size: 48))
                .foregroundColor(Color(hex: "667EEA"))
        }
        
        VStack(spacing: 8) {
            Text(title)
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(.white)
            
            Text(subtitle)
                .font(.system(size: 15, weight: .regular))
                .foregroundColor(.white.opacity(0.7))
        }
    }
    .padding(32)
}

// MARK: - Color Extension
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}








@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)

// MARK: - Cooking Session List View
struct CookingSessionListView: View {
    @ObservedObject var manager: CookingSessionManager
    @State private var showAddEdit = false
    @State private var selectedEntry: CookingSessionEntry?
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(hex: "1A1A2E"),
                        Color(hex: "16213E"),
                        Color(hex: "0F3460")
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    if manager.entries.isEmpty {
                        emptyState(icon: "flame.circle.fill", title: "No Sessions", subtitle: "Record your first cooking session")
                    } else {
                        ScrollView(showsIndicators: false) {
                            VStack(spacing: 20) {
                                // Overview Cards Section
                                cookingOverviewSection
                                
                                // Stats Graph Section
                                cookingStatsSection
                                
                                // Sessions List
                                sessionsSection
                            }
                            .padding(.horizontal, 16)
                            .padding(.top, 16)
                            .padding(.bottom, 24)
                        }
                    }
                }
                .navigationTitle("Cooking Sessions")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: {
                            selectedEntry = nil
                            showAddEdit = true
                        }) {
                            ZStack {
                                Circle()
                                    .fill(LinearGradient(
                                        gradient: Gradient(colors: [Color(hex: "E94560"), Color(hex: "D63447")]),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ))
                                    .frame(width: 36, height: 36)
                                
                                Image(systemName: "plus")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.white)
                            }
                        }
                    }
                }
                .sheet(isPresented: $showAddEdit) {
                    if let selected = selectedEntry {
                        CookingSessionAddEditView(manager: manager, selectedEntry: selected, entry: selected)
                    } else {
                        CookingSessionAddEditView(manager: manager, selectedEntry: nil, entry: CookingSessionEntry(
                            sessionDate: Date(),
                            recipeTitle: "",
                            familyOrigin: "Armenian",
                            stuffingRatioRiceToMeat: "2:1",
                            oliveOilUsed: "",
                            vineLeafBatchOrigin: "",
                            steamDurationMinutes: 0,
                            waterLevelCups: 0.0,
                            potLayeringStyle: "Leaf base",
                            tasteRating: 5,
                            aromaNotes: "",
                            servingOccasion: "Eid",
                            guestCount: 1,
                            culturalContext: "",
                            lessonLearned: "",
                            pairedSideDish: "",
                            reheatSuitability: true,
                            storageDurationDays: 0,
                            outcomeComment: "",
                            recordedBy: ""
                        ))
                    }
                }
            }
        }
    }
    
    // Overview Cards
    private var cookingOverviewSection: some View {
        VStack(spacing: 70) {
            HStack(spacing: 12) {
                OverviewCard(
                    title: "Total Sessions",
                    value: "\(manager.entries.count)",
                    icon: "flame.fill",
                    gradient: [Color(hex: "F2994A"), Color(hex: "F2C94C")]
                )
                
                OverviewCard(
                    title: "Avg Rating",
                    value: String(format: "%.1f", avgRating),
                    icon: "star.fill",
                    gradient: [Color(hex: "FA8BFF"), Color(hex: "2BD2FF")]
                )
            }
            
            HStack(spacing: 12) {
                OverviewCard(
                    title: "Total Guests",
                    value: "\(totalGuests)",
                    icon: "person.3.fill",
                    gradient: [Color(hex: "667EEA"), Color(hex: "764BA2")]
                )
                
                OverviewCard(
                    title: "Avg Steam Time",
                    value: "\(avgSteamTime)m",
                    icon: "clock.fill",
                    gradient: [Color(hex: "11998E"), Color(hex: "38EF7D")]
                )
            }
        }
    }
    
    // Stats Graph Section
    private var cookingStatsSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Family Origins")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                    Text("Recipe tradition breakdown")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.white.opacity(0.6))
                }
                Spacer()
                
                HStack(spacing: 6) {
                    Image(systemName: "chart.bar.fill")
                        .font(.system(size: 12))
                    Text("\(manager.entries.count)")
                        .font(.system(size: 14, weight: .bold))
                }
                .foregroundColor(Color(hex: "F2994A"))
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    Capsule()
                        .fill(Color(hex: "F2994A").opacity(0.2))
                )
            }
            .padding(.top)
            .padding(.horizontal, 4)
            
            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(hex: "F2994A").opacity(0.2))
                    .blur(radius: 20)
                
                RoundedRectangle(cornerRadius: 24)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(hex: "1E1E2E"),
                                Color(hex: "2A2A3E")
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        Color.white.opacity(0.1),
                                        Color.white.opacity(0.05)
                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1
                            )
                    )
                
                VStack(spacing: 18) {
                    ForEach(familyOriginCounts.sorted(by: { $0.value > $1.value }), id: \.key) { origin, count in
                        HStack(spacing: 14) {
                            ZStack {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                colorForOrigin(origin).opacity(0.3),
                                                colorForOrigin(origin).opacity(0.1)
                                            ]),
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 44, height: 44)
                                
                                Image(systemName: iconForOrigin(origin))
                                    .font(.system(size: 20, weight: .semibold))
                                    .foregroundColor(colorForOrigin(origin))
                            }
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(origin)
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(.white)
                                
                                Text("\(count) sessions")
                                    .font(.system(size: 11, weight: .medium))
                                    .foregroundColor(.white.opacity(0.6))
                            }
                            .frame(width: 90, alignment: .leading)
                            
                            GeometryReader { geo in
                                ZStack(alignment: .leading) {
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color.white.opacity(0.08))
                                        .frame(height: 20)
                                    
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(
                                            LinearGradient(
                                                gradient: Gradient(colors: [
                                                    colorForOrigin(origin),
                                                    colorForOrigin(origin).opacity(0.6)
                                                ]),
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                        .frame(
                                            width: max(40, CGFloat(count) / CGFloat(manager.entries.count) * geo.size.width),
                                            height: 20
                                        )
                                        .shadow(color: colorForOrigin(origin).opacity(0.5), radius: 4, x: 0, y: 2)
                                    
                                    Text("\(Int(Double(count) / Double(manager.entries.count) * 100))%")
                                        .font(.system(size: 10, weight: .bold))
                                        .foregroundColor(.white)
                                        .padding(.leading, 8)
                                }
                            }
                            .frame(height: 20)
                            
                            Text("\(count)")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(colorForOrigin(origin))
                                .frame(width: 38)
                                .padding(.vertical, 6)
                                .background(
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(colorForOrigin(origin).opacity(0.15))
                                )
                        }
                    }
                }
                .padding(22)
            }
            .shadow(color: Color.black.opacity(0.3), radius: 20, x: 0, y: 10)
        }
    }
    
    // Sessions Section
    private var sessionsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("All Sessions")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.white)
                .padding(.horizontal, 4)
            
            ForEach(manager.entries) { item in
                CookingSessionCard(
                    item: item,
                    onEdit: {
                        selectedEntry = item
                        showAddEdit = true
                    },
                    onDelete: {
                        manager.delete(item.id)
                    }
                )
            }
        }
    }
    
    // Computed Properties
    private var avgRating: Double {
        guard !manager.entries.isEmpty else { return 0 }
        let total = manager.entries.reduce(0) { $0 + $1.tasteRating }
        return Double(total) / Double(manager.entries.count)
    }
    
    private var totalGuests: Int {
        manager.entries.reduce(0) { $0 + $1.guestCount }
    }
    
    private var avgSteamTime: Int {
        guard !manager.entries.isEmpty else { return 0 }
        let total = manager.entries.reduce(0) { $0 + $1.steamDurationMinutes }
        return total / manager.entries.count
    }
    
    private var familyOriginCounts: [String: Int] {
        var counts: [String: Int] = [:]
        for entry in manager.entries {
            counts[entry.familyOrigin, default: 0] += 1
        }
        return counts
    }
    
    private func iconForOrigin(_ origin: String) -> String {
        switch origin.lowercased() {
        case "armenian": return "star.circle.fill"
        case "turkish": return "moon.stars.fill"
        case "levantine": return "sun.max.fill"
        default: return "globe.europe.africa.fill"
        }
    }
    
    private func colorForOrigin(_ origin: String) -> Color {
        switch origin.lowercased() {
        case "armenian": return Color(hex: "667EEA")
        case "turkish": return Color(hex: "E94560")
        case "levantine": return Color(hex: "11998E")
        default: return Color(hex: "F2994A")
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
// MARK: - Cooking Session Card
struct CookingSessionCard: View {
    let item: CookingSessionEntry
    let onEdit: () -> Void
    let onDelete: () -> Void
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 24)
                .fill(accentColor.opacity(0.3))
                .blur(radius: 20)
                .offset(y: 5)
            
            RoundedRectangle(cornerRadius: 24)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(hex: "1E1E2E"),
                            Color(hex: "2A2A3E")
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    accentColor.opacity(0.5),
                                    accentColor.opacity(0.2),
                                    Color.white.opacity(0.1)
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1.5
                        )
                )
            
            VStack(alignment: .leading, spacing: 16) {
                HStack(alignment: .top, spacing: 14) {
                    ZStack {
                        Circle()
                            .stroke(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        accentColor.opacity(0.6),
                                        accentColor.opacity(0.3)
                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 2
                            )
                            .frame(width: 62, height: 62)
                        
                        Circle()
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        accentColor.opacity(0.25),
                                        accentColor.opacity(0.1)
                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 56, height: 56)
                        
                        Image(systemName: "flame.fill")
                            .font(.system(size: 26, weight: .semibold))
                            .foregroundColor(accentColor)
                            .shadow(color: accentColor.opacity(0.5), radius: 4, x: 0, y: 2)
                    }
                    
                    VStack(alignment: .leading, spacing: 6) {
                        Text(item.recipeTitle)
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                        
                        HStack(spacing: 6) {
                            Circle()
                                .fill(accentColor)
                                .frame(width: 6, height: 6)
                            
                            Text(item.familyOrigin)
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 8) {
                        HStack(spacing: 5) {
                            Image(systemName: "star.fill")
                                .font(.system(size: 12, weight: .semibold))
                            Text("\(item.tasteRating)/10")
                                .font(.system(size: 13, weight: .bold))
                        }
                        .foregroundColor(Color(hex: "F2C94C"))
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .background(
                            Capsule()
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            Color(hex: "F2C94C").opacity(0.3),
                                            Color(hex: "F2C94C").opacity(0.15)
                                        ]),
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .overlay(
                                    Capsule()
                                        .stroke(Color(hex: "F2C94C").opacity(0.5), lineWidth: 1)
                                )
                        )
                        .shadow(color: Color(hex: "F2C94C").opacity(0.4), radius: 6, x: 0, y: 3)
                        
                        HStack(spacing: 5) {
                            Image(systemName: "person.3.fill")
                                .font(.system(size: 10, weight: .semibold))
                            Text("\(item.guestCount) guests")
                                .font(.system(size: 11, weight: .bold))
                        }
                        .foregroundColor(.white)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(
                            Capsule()
                                .fill(Color.white.opacity(0.15))
                                .overlay(
                                    Capsule()
                                        .stroke(Color.white.opacity(0.3), lineWidth: 1)
                                )
                        )
                    }
                }
                
                ZStack {
                    Rectangle()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color.white.opacity(0),
                                    accentColor.opacity(0.4),
                                    Color.white.opacity(0)
                                ]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(height: 1)
                    
                    HStack(spacing: 4) {
                        ForEach(0..<5) { _ in
                            Circle()
                                .fill(accentColor.opacity(0.3))
                                .frame(width: 3, height: 3)
                        }
                    }
                }
                
                VStack(spacing: 11) {
                    HStack(spacing: 11) {
                        PremiumDetailBadge(
                            icon: "calendar",
                            text: item.sessionDate.formatted(date: .abbreviated, time: .omitted),
                            color: Color(hex: "667EEA")
                        )
                        Spacer()
                        PremiumDetailBadge(
                            icon: "square.stack.3d.up.fill",
                            text: item.potLayeringStyle,
                            color: Color(hex: "11998E")
                        )
                    }
                    
                    HStack(spacing: 11) {
                        PremiumDetailBadge(
                            icon: "clock.fill",
                            text: "\(item.steamDurationMinutes)m",
                            color: Color(hex: "F2994A")
                        )
                        Spacer()
                        PremiumDetailBadge(
                            icon: "drop.triangle.fill",
                            text: String(format: "%.1f cups", item.waterLevelCups),
                            color: Color(hex: "2BD2FF")
                        )
                    }
                    
                    HStack(spacing: 11) {
                        PremiumDetailBadge(
                            icon: "fork.knife",
                            text: item.servingOccasion,
                            color: Color(hex: "FA8BFF")
                        )
                        Spacer()
                        PremiumDetailBadge(
                            icon: item.reheatSuitability ? "arrow.triangle.2.circlepath" : "snowflake",
                            text: item.reheatSuitability ? "Reheats well" : "Best fresh",
                            color: Color(hex: "E94560")
                        )
                    }
                    
                    if !item.aromaNotes.isEmpty {
                        HStack(spacing: 8) {
                            Image(systemName: "quote.opening")
                                .font(.system(size: 12))
                                .foregroundColor(accentColor.opacity(0.7))
                            
                            Text(item.aromaNotes)
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(.white.opacity(0.8))
                                .italic()
                                .lineLimit(2)
                            
                            Spacer()
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 10)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .fill(Color.white.opacity(0.05))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 10)
                                        .stroke(accentColor.opacity(0.2), lineWidth: 1)
                                )
                        )
                    }
                }
            }
            .padding(20)
        }
        .shadow(color: accentColor.opacity(0.25), radius: 20, x: 0, y: 10)
        .onTapGesture(perform: onEdit)
        .contextMenu {
            Button(action: onEdit) {
                Label("Edit", systemImage: "pencil")
            }
            Button(role: .destructive, action: onDelete) {
                Label("Delete", systemImage: "trash.fill")
            }
        }
    }
    
    private var accentColor: Color {
        switch item.familyOrigin.lowercased() {
        case "armenian": return Color(hex: "667EEA")
        case "turkish": return Color(hex: "E94560")
        case "levantine": return Color(hex: "11998E")
        default: return Color(hex: "F2994A")
        }
    }
}

@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
struct HeirloomNoteListView: View {
    @ObservedObject var manager: HeirloomNoteManager
    @State private var showAddEdit = false
    @State private var selectedEntry: HeirloomNoteEntry?
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(hex: "1A1A2E"),
                        Color(hex: "16213E"),
                        Color(hex: "0F3460")
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    if manager.entries.isEmpty {
                        emptyState(icon: "book.circle.fill", title: "No Heirloom Notes", subtitle: "Record your first family story")
                    } else {
                        ScrollView(showsIndicators: false) {
                            VStack(spacing: 20) {
                                // Overview Cards Section
                                overviewSection
                                
                                // Stats Graph Section
                                statsGraphSection
                                
                                // Heirloom Notes List
                                heirloomNotesSection
                            }
                            .padding(.horizontal, 16)
                            .padding(.top, 16)
                            .padding(.bottom, 24)
                        }
                    }
                }
                .navigationTitle("Heirloom Notes")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: {
                            selectedEntry = nil
                            showAddEdit = true
                        }) {
                            ZStack {
                                Circle()
                                    .fill(LinearGradient(
                                        gradient: Gradient(colors: [Color(hex: "E94560"), Color(hex: "D63447")]),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ))
                                    .frame(width: 36, height: 36)
                                
                                Image(systemName: "plus")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.white)
                            }
                        }
                    }
                }
                .sheet(isPresented: $showAddEdit) {
                    if let selected = selectedEntry {
                        HeirloomNoteAddEditView(manager: manager, selectedEntry: selected, entry: selected)
                    } else {
                        HeirloomNoteAddEditView(manager: manager, selectedEntry: nil, entry: HeirloomNoteEntry(
                            entryTitle: "",
                            elderName: "",
                            originVillage: "Van",
                            oralStory: "",
                            familyGeneration: 1,
                            culturalMeaning: "",
                            dialectWordsUsed: [],
                            symbolicIngredient: "",
                            cookingToolMentioned: "",
                            associatedCelebration: "Nowruz",
                            recipeDifferenceNote: "",
                            historicalEra: "Ottoman-era",
                            emotionalTone: "Nostalgic",
                            regionalVariantName: "",
                            sharedByFamilyMember: "",
                            transmissionMethod: "Oral",
                            preservationEffortNote: "",
                            dateRecorded: Date(),
                            editorNote: ""
                        ))
                    }
                }
            }
        }
    }
    
    // Overview Cards
    private var overviewSection: some View {
        VStack(spacing: 70) {
            HStack(spacing: 12) {
                OverviewCard(
                    title: "Total Stories",
                    value: "\(manager.entries.count)",
                    icon: "book.closed.fill",
                    gradient: [Color(hex: "667EEA"), Color(hex: "764BA2")]
                )
                
                OverviewCard(
                    title: "Generations",
                    value: "\(maxGeneration)",
                    icon: "person.3.fill",
                    gradient: [Color(hex: "11998E"), Color(hex: "38EF7D")]
                )
            }
            
            HStack(spacing: 12) {
                OverviewCard(
                    title: "Villages",
                    value: "\(uniqueVillages)",
                    icon: "location.circle.fill",
                    gradient: [Color(hex: "FA8BFF"), Color(hex: "2BD2FF")]
                )
                
                OverviewCard(
                    title: "Celebrations",
                    value: "\(uniqueCelebrations)",
                    icon: "party.popper.fill",
                    gradient: [Color(hex: "F2994A"), Color(hex: "F2C94C")]
                )
            }
        }
    }
    
    // Stats Graph Section
    private var statsGraphSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Era Distribution")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                    Text("Historical timeline analysis")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.white.opacity(0.6))
                }
                Spacer()
                
                // Total count badge
                HStack(spacing: 6) {
                    Image(systemName: "chart.bar.fill")
                        .font(.system(size: 12))
                    Text("\(manager.entries.count)")
                        .font(.system(size: 14, weight: .bold))
                }
                .foregroundColor(Color(hex: "667EEA"))
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    Capsule()
                        .fill(Color(hex: "667EEA").opacity(0.2))
                )
            }
            .padding(.top)
            .padding(.horizontal, 4)
            
            ZStack {
                // Outer glow
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(hex: "667EEA").opacity(0.2))
                    .blur(radius: 20)
                
                // Main card
                RoundedRectangle(cornerRadius: 24)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(hex: "1E1E2E"),
                                Color(hex: "2A2A3E")
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        Color.white.opacity(0.1),
                                        Color.white.opacity(0.05)
                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1
                            )
                    )
                
                VStack(spacing: 18) {
                    ForEach(historicalEraCounts.sorted(by: { $0.value > $1.value }), id: \.key) { era, count in
                        HStack(spacing: 14) {
                            // Icon with gradient background
                            ZStack {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                colorForEra(era).opacity(0.3),
                                                colorForEra(era).opacity(0.1)
                                            ]),
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 44, height: 44)
                                
                                Image(systemName: iconForEra(era))
                                    .font(.system(size: 20, weight: .semibold))
                                    .foregroundColor(colorForEra(era))
                            }
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(era)
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(.white)
                                
                                Text("\(count) stories")
                                    .font(.system(size: 11, weight: .medium))
                                    .foregroundColor(.white.opacity(0.6))
                            }
                            .frame(width: 80, alignment: .leading)
                            
                            // Progress bar
                            GeometryReader { geo in
                                ZStack(alignment: .leading) {
                                    // Background
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color.white.opacity(0.08))
                                        .frame(height: 20)
                                    
                                    // Foreground bar with gradient
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(
                                            LinearGradient(
                                                gradient: Gradient(colors: [
                                                    colorForEra(era),
                                                    colorForEra(era).opacity(0.6)
                                                ]),
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                        .frame(
                                            width: max(40, CGFloat(count) / CGFloat(manager.entries.count) * geo.size.width),
                                            height: 20
                                        )
                                        .shadow(color: colorForEra(era).opacity(0.5), radius: 4, x: 0, y: 2)
                                    
                                    // Percentage text
                                    Text("\(Int(Double(count) / Double(manager.entries.count) * 100))%")
                                        .font(.system(size: 10, weight: .bold))
                                        .foregroundColor(.white)
                                        .padding(.leading, 8)
                                }
                            }
                            .frame(height: 20)
                            
                            // Count badge
                            Text("\(count)")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(colorForEra(era))
                                .frame(width: 38)
                                .padding(.vertical, 6)
                                .background(
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(colorForEra(era).opacity(0.15))
                                )
                        }
                    }
                }
                .padding(22)
            }
            .shadow(color: Color.black.opacity(0.3), radius: 20, x: 0, y: 10)
        }
    }
    
    // Heirloom Notes Section
    private var heirloomNotesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("All Stories")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.white)
                .padding(.horizontal, 4)
            
            ForEach(manager.entries) { item in
                HeirloomNoteCard(
                    item: item,
                    onEdit: {
                        selectedEntry = item
                        showAddEdit = true
                    },
                    onDelete: {
                        manager.delete(item.id)
                    }
                )
            }
        }
    }
    
    // Computed Properties
    private var maxGeneration: Int {
        manager.entries.map { $0.familyGeneration }.max() ?? 0
    }
    
    private var uniqueVillages: Int {
        Set(manager.entries.map { $0.originVillage }).count
    }
    
    private var uniqueCelebrations: Int {
        Set(manager.entries.map { $0.associatedCelebration }).count
    }
    
    private var historicalEraCounts: [String: Int] {
        var counts: [String: Int] = [:]
        for entry in manager.entries {
            counts[entry.historicalEra, default: 0] += 1
        }
        return counts
    }
    
    private func iconForEra(_ era: String) -> String {
        switch era.lowercased() {
        case let e where e.contains("ottoman"): return "crown.fill"
        case let e where e.contains("migration"): return "arrow.triangle.branch"
        case let e where e.contains("modern"): return "clock.fill"
        default: return "clock.arrow.circlepath"
        }
    }
    
    private func colorForEra(_ era: String) -> Color {
        switch era.lowercased() {
        case let e where e.contains("ottoman"): return Color(hex: "E94560")
        case let e where e.contains("migration"): return Color(hex: "F2994A")
        case let e where e.contains("modern"): return Color(hex: "11998E")
        default: return Color(hex: "667EEA")
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
// MARK: - Enhanced Heirloom Note Card
struct HeirloomNoteCard: View {
    let item: HeirloomNoteEntry
    let onEdit: () -> Void
    let onDelete: () -> Void
    
    var body: some View {
        ZStack {
            // Outer glow effect
            RoundedRectangle(cornerRadius: 24)
                .fill(accentColor.opacity(0.3))
                .blur(radius: 20)
                .offset(y: 5)
            
            // Main card background with glassmorphism
            RoundedRectangle(cornerRadius: 24)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(hex: "1E1E2E"),
                            Color(hex: "2A2A3E")
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    accentColor.opacity(0.5),
                                    accentColor.opacity(0.2),
                                    Color.white.opacity(0.1)
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1.5
                        )
                )
            
            VStack(alignment: .leading, spacing: 16) {
                // Header Section
                HStack(alignment: .top, spacing: 14) {
                    // Icon with premium background
                    ZStack {
                        // Outer ring
                        Circle()
                            .stroke(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        accentColor.opacity(0.6),
                                        accentColor.opacity(0.3)
                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 2
                            )
                            .frame(width: 62, height: 62)
                        
                        // Inner circle with gradient
                        Circle()
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        accentColor.opacity(0.25),
                                        accentColor.opacity(0.1)
                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 56, height: 56)
                        
                        Image(systemName: "book.pages.fill")
                            .font(.system(size: 26, weight: .semibold))
                            .foregroundColor(accentColor)
                            .shadow(color: accentColor.opacity(0.5), radius: 4, x: 0, y: 2)
                    }
                    
                    VStack(alignment: .leading, spacing: 6) {
                        Text(item.entryTitle)
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                        
                        HStack(spacing: 6) {
                            Circle()
                                .fill(accentColor)
                                .frame(width: 6, height: 6)
                            
                            Text(item.elderName)
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 8) {
                        // Generation badge
                        HStack(spacing: 5) {
                            Image(systemName: "person.3.fill")
                                .font(.system(size: 11, weight: .semibold))
                            Text("Gen \(item.familyGeneration)")
                                .font(.system(size: 12, weight: .bold))
                        }
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .background(
                            Capsule()
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            accentColor.opacity(0.4),
                                            accentColor.opacity(0.2)
                                        ]),
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .overlay(
                                    Capsule()
                                        .stroke(accentColor.opacity(0.5), lineWidth: 1)
                                )
                        )
                        .shadow(color: accentColor.opacity(0.4), radius: 6, x: 0, y: 3)
                        
                        // Emotional tone badge
                        HStack(spacing: 5) {
                            Image(systemName: "heart.circle.fill")
                                .font(.system(size: 11, weight: .semibold))
                            Text(item.emotionalTone)
                                .font(.system(size: 11, weight: .bold))
                        }
                        .foregroundColor(Color(hex: "FA8BFF"))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(
                            Capsule()
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            Color(hex: "FA8BFF").opacity(0.3),
                                            Color(hex: "FA8BFF").opacity(0.15)
                                        ]),
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .overlay(
                                    Capsule()
                                        .stroke(Color(hex: "FA8BFF").opacity(0.5), lineWidth: 1)
                                )
                        )
                        .shadow(color: Color(hex: "FA8BFF").opacity(0.3), radius: 4, x: 0, y: 2)
                    }
                }
                
                // Premium Divider with gradient
                ZStack {
                    Rectangle()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color.white.opacity(0),
                                    accentColor.opacity(0.4),
                                    Color.white.opacity(0)
                                ]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(height: 1)
                    
                    HStack(spacing: 4) {
                        ForEach(0..<5) { _ in
                            Circle()
                                .fill(accentColor.opacity(0.3))
                                .frame(width: 3, height: 3)
                        }
                    }
                }
                
                // Details Grid with enhanced badges
                VStack(spacing: 11) {
                    HStack(spacing: 11) {
                        PremiumDetailBadge(icon: "location.fill", text: item.originVillage, color: Color(hex: "667EEA"))
                        Spacer()
                        PremiumDetailBadge(icon: "clock.arrow.circlepath", text: item.historicalEra, color: Color(hex: "E94560"))
                    }
                    
                    HStack(spacing: 11) {
                        PremiumDetailBadge(icon: "party.popper.fill", text: item.associatedCelebration, color: Color(hex: "11998E"))
                        Spacer()
                        PremiumDetailBadge(icon: "person.2.fill", text: item.transmissionMethod, color: Color(hex: "2BD2FF"))
                    }
                    
                    if !item.symbolicIngredient.isEmpty {
                        HStack(spacing: 11) {
                            PremiumDetailBadge(icon: "leaf.fill", text: item.symbolicIngredient, color: Color(hex: "38EF7D"))
                            Spacer()
                            if !item.cookingToolMentioned.isEmpty {
                                PremiumDetailBadge(icon: "wrench.and.screwdriver.fill", text: item.cookingToolMentioned, color: Color(hex: "F2994A"))
                            }
                        }
                    }
                }
            }
            .padding(20)
        }
        .shadow(color: accentColor.opacity(0.25), radius: 20, x: 0, y: 10)
        .onTapGesture(perform: onEdit)
        .contextMenu {
            Button(action: onEdit) {
                Label("Edit", systemImage: "pencil")
            }
            Button(role: .destructive, action: onDelete) {
                Label("Delete", systemImage: "trash.fill")
            }
        }
    }
    
    private var accentColor: Color {
        switch item.emotionalTone.lowercased() {
        case let t where t.contains("nostalgic"): return Color(hex: "F2994A")
        case let t where t.contains("joyful"): return Color(hex: "11998E")
        case let t where t.contains("solemn"): return Color(hex: "667EEA")
        default: return Color(hex: "E94560")
        }
    }
}

@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
struct PreservationGuideListView: View {
    @ObservedObject var manager: PreservationGuideManager
    @State private var showAddEdit = false
    @State private var selectedEntry: PreservationGuideEntry?
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color(hex: "1A1A2E"),
                        Color(hex: "16213E"),
                        Color(hex: "0F3460")
                    ]),
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    if manager.entries.isEmpty {
                        emptyState(icon: "archivebox.circle.fill", title: "No Preservation Guides", subtitle: "Add your first preservation method")
                    } else {
                        ScrollView(showsIndicators: false) {
                            VStack(spacing: 20) {
                                // Overview Cards Section
                                overviewSection
                                
                                // Stats Graph Section
                                statsGraphSection
                                
                                // Preservation Guides List
                                preservationGuidesSection
                            }
                            .padding(.horizontal, 16)
                            .padding(.top, 16)
                            .padding(.bottom, 24)
                        }
                    }
                }
                .navigationTitle("Preservation Guides")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button(action: {
                            selectedEntry = nil
                            showAddEdit = true
                        }) {
                            ZStack {
                                Circle()
                                    .fill(LinearGradient(
                                        gradient: Gradient(colors: [Color(hex: "E94560"), Color(hex: "D63447")]),
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    ))
                                    .frame(width: 36, height: 36)
                                
                                Image(systemName: "plus")
                                    .font(.system(size: 16, weight: .semibold))
                                    .foregroundColor(.white)
                            }
                        }
                    }
                }
                .sheet(isPresented: $showAddEdit) {
                    if let selected = selectedEntry {
                        PreservationGuideAddEditView(manager: manager, selectedEntry: selected, entry: selected)
                    } else {
                        PreservationGuideAddEditView(manager: manager, selectedEntry: nil, entry: PreservationGuideEntry(
                            preservationMethod: "Olive oil sealing",
                            storageContainerType: "Glass jar",
                            sealQualityRating: 1,
                            oliveOilLayerThicknessMM: 0.0,
                            ambientTemperatureC: 0.0,
                            preservationDurationDays: 0,
                            spoilageObserved: false,
                            spoilageNotes: "",
                            seasonalVersion: "Winter Dolma",
                            saltRatioPerLitre: 0.0,
                            acidRatioPerLitre: 0.0,
                            reuseOfOil: false,
                            tasteChangeNote: "",
                            textureChangeNote: "",
                            sustainableStorageTip: "",
                            localContainerSource: "",
                            preservationDate: Date(),
                            regionPracticed: "Hatay",
                            preservationSuccess: false,
                            preservationComment: ""
                        ))
                    }
                }
            }
        }
    }
    
    // Overview Cards
    private var overviewSection: some View {
        VStack(spacing: 70) {
            HStack(spacing: 12) {
                OverviewCard(
                    title: "Total Methods",
                    value: "\(manager.entries.count)",
                    icon: "archivebox.fill",
                    gradient: [Color(hex: "667EEA"), Color(hex: "764BA2")]
                )
                
                OverviewCard(
                    title: "Success Rate",
                    value: "\(successRate)%",
                    icon: "checkmark.seal.fill",
                    gradient: [Color(hex: "11998E"), Color(hex: "38EF7D")]
                )
            }
            
            HStack(spacing: 12) {
                OverviewCard(
                    title: "Avg Duration",
                    value: "\(avgDuration)d",
                    icon: "clock.fill",
                    gradient: [Color(hex: "FA8BFF"), Color(hex: "2BD2FF")]
                )
                
                OverviewCard(
                    title: "Avg Seal",
                    value: String(format: "%.1f", avgSealQuality),
                    icon: "seal.fill",
                    gradient: [Color(hex: "F2994A"), Color(hex: "F2C94C")]
                )
            }
        }
    }
    
    // Stats Graph Section
    private var statsGraphSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Method Distribution")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.white)
                    Text("Preservation techniques analysis")
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.white.opacity(0.6))
                }
                Spacer()
                
                // Total count badge
                HStack(spacing: 6) {
                    Image(systemName: "chart.bar.fill")
                        .font(.system(size: 12))
                    Text("\(manager.entries.count)")
                        .font(.system(size: 14, weight: .bold))
                }
                .foregroundColor(Color(hex: "667EEA"))
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(
                    Capsule()
                        .fill(Color(hex: "667EEA").opacity(0.2))
                )
            }
            .padding(.top)
            .padding(.horizontal, 4)
            
            ZStack {
                // Outer glow
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(hex: "667EEA").opacity(0.2))
                    .blur(radius: 20)
                
                // Main card
                RoundedRectangle(cornerRadius: 24)
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [
                                Color(hex: "1E1E2E"),
                                Color(hex: "2A2A3E")
                            ]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        Color.white.opacity(0.1),
                                        Color.white.opacity(0.05)
                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1
                            )
                    )
                
                VStack(spacing: 18) {
                    ForEach(methodCounts.sorted(by: { $0.value > $1.value }), id: \.key) { method, count in
                        HStack(spacing: 14) {
                            // Icon with gradient background
                            ZStack {
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(
                                        LinearGradient(
                                            gradient: Gradient(colors: [
                                                colorForMethod(method).opacity(0.3),
                                                colorForMethod(method).opacity(0.1)
                                            ]),
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 44, height: 44)
                                
                                Image(systemName: iconForMethod(method))
                                    .font(.system(size: 20, weight: .semibold))
                                    .foregroundColor(colorForMethod(method))
                            }
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(method)
                                    .font(.system(size: 15, weight: .semibold))
                                    .foregroundColor(.white)
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.8)
                                
                                Text("\(count) methods")
                                    .font(.system(size: 11, weight: .medium))
                                    .foregroundColor(.white.opacity(0.6))
                            }
                            .frame(width: 80, alignment: .leading)
                            
                            // Progress bar
                            GeometryReader { geo in
                                ZStack(alignment: .leading) {
                                    // Background
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color.white.opacity(0.08))
                                        .frame(height: 20)
                                    
                                    // Foreground bar with gradient
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(
                                            LinearGradient(
                                                gradient: Gradient(colors: [
                                                    colorForMethod(method),
                                                    colorForMethod(method).opacity(0.6)
                                                ]),
                                                startPoint: .leading,
                                                endPoint: .trailing
                                            )
                                        )
                                        .frame(
                                            width: max(40, CGFloat(count) / CGFloat(manager.entries.count) * geo.size.width),
                                            height: 20
                                        )
                                        .shadow(color: colorForMethod(method).opacity(0.5), radius: 4, x: 0, y: 2)
                                    
                                    // Percentage text
                                    Text("\(Int(Double(count) / Double(manager.entries.count) * 100))%")
                                        .font(.system(size: 10, weight: .bold))
                                        .foregroundColor(.white)
                                        .padding(.leading, 8)
                                }
                            }
                            .frame(height: 20)
                            
                            // Count badge
                            Text("\(count)")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(colorForMethod(method))
                                .frame(width: 38)
                                .padding(.vertical, 6)
                                .background(
                                    RoundedRectangle(cornerRadius: 8)
                                        .fill(colorForMethod(method).opacity(0.15))
                                )
                        }
                    }
                }
                .padding(22)
            }
            .shadow(color: Color.black.opacity(0.3), radius: 20, x: 0, y: 10)
        }
    }
    
    // Preservation Guides Section
    private var preservationGuidesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("All Methods")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(.white)
                .padding(.horizontal, 4)
            
            ForEach(manager.entries) { item in
                PreservationGuideCard(
                    item: item,
                    onEdit: {
                        selectedEntry = item
                        showAddEdit = true
                    },
                    onDelete: {
                        manager.delete(item.id)
                    }
                )
            }
        }
    }
    
    // Computed Properties
    private var successRate: Int {
        guard !manager.entries.isEmpty else { return 0 }
        let successCount = manager.entries.filter { $0.preservationSuccess }.count
        return Int((Double(successCount) / Double(manager.entries.count)) * 100)
    }
    
    private var avgDuration: Int {
        guard !manager.entries.isEmpty else { return 0 }
        let total = manager.entries.reduce(0) { $0 + $1.preservationDurationDays }
        return total / manager.entries.count
    }
    
    private var avgSealQuality: Double {
        guard !manager.entries.isEmpty else { return 0 }
        let total = manager.entries.reduce(0) { $0 + $1.sealQualityRating }
        return Double(total) / Double(manager.entries.count)
    }
    
    private var methodCounts: [String: Int] {
        var counts: [String: Int] = [:]
        for entry in manager.entries {
            counts[entry.preservationMethod, default: 0] += 1
        }
        return counts
    }
    
    private func iconForMethod(_ method: String) -> String {
        switch method.lowercased() {
        case let m where m.contains("oil"): return "drop.fill"
        case let m where m.contains("pickling") || m.contains("pickle"): return "leaf.arrow.triangle.circlepath"
        case let m where m.contains("drying") || m.contains("dried"): return "sun.max.fill"
        case let m where m.contains("freezing") || m.contains("frozen"): return "snowflake"
        case let m where m.contains("canning") || m.contains("jar"): return "archivebox.fill"
        default: return "square.stack.3d.up.fill"
        }
    }
    
    private func colorForMethod(_ method: String) -> Color {
        switch method.lowercased() {
        case let m where m.contains("oil"): return Color(hex: "F2C94C")
        case let m where m.contains("pickling") || m.contains("pickle"): return Color(hex: "11998E")
        case let m where m.contains("drying") || m.contains("dried"): return Color(hex: "F2994A")
        case let m where m.contains("freezing") || m.contains("frozen"): return Color(hex: "2BD2FF")
        case let m where m.contains("canning") || m.contains("jar"): return Color(hex: "667EEA")
        default: return Color(hex: "E94560")
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
// MARK: - Enhanced Preservation Guide Card
struct PreservationGuideCard: View {
    let item: PreservationGuideEntry
    let onEdit: () -> Void
    let onDelete: () -> Void
    
    var body: some View {
        ZStack {
            // Outer glow effect
            RoundedRectangle(cornerRadius: 24)
                .fill(accentColor.opacity(0.3))
                .blur(radius: 20)
                .offset(y: 5)
            
            // Main card background with glassmorphism
            RoundedRectangle(cornerRadius: 24)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(hex: "1E1E2E"),
                            Color(hex: "2A2A3E")
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    accentColor.opacity(0.5),
                                    accentColor.opacity(0.2),
                                    Color.white.opacity(0.1)
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1.5
                        )
                )
            
            VStack(alignment: .leading, spacing: 16) {
                // Header Section
                HStack(alignment: .top, spacing: 14) {
                    // Icon with premium background
                    ZStack {
                        // Outer ring
                        Circle()
                            .stroke(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        accentColor.opacity(0.6),
                                        accentColor.opacity(0.3)
                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 2
                            )
                            .frame(width: 62, height: 62)
                        
                        // Inner circle with gradient
                        Circle()
                            .fill(
                                LinearGradient(
                                    gradient: Gradient(colors: [
                                        accentColor.opacity(0.25),
                                        accentColor.opacity(0.1)
                                    ]),
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 56, height: 56)
                        
                        Image(systemName: methodIcon)
                            .font(.system(size: 26, weight: .semibold))
                            .foregroundColor(accentColor)
                            .shadow(color: accentColor.opacity(0.5), radius: 4, x: 0, y: 2)
                    }
                    
                    VStack(alignment: .leading, spacing: 6) {
                        Text(item.preservationMethod)
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(.white)
                        
                        HStack(spacing: 6) {
                            Circle()
                                .fill(accentColor)
                                .frame(width: 6, height: 6)
                            
                            Text(item.seasonalVersion)
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: 8) {
                        // Success badge
                        HStack(spacing: 5) {
                            Image(systemName: item.preservationSuccess ? "checkmark.seal.fill" : "xmark.seal.fill")
                                .font(.system(size: 11, weight: .semibold))
                            Text(item.preservationSuccess ? "Success" : "Failed")
                                .font(.system(size: 12, weight: .bold))
                        }
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .background(
                            Capsule()
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            (item.preservationSuccess ? Color(hex: "11998E") : Color(hex: "E94560")).opacity(0.4),
                                            (item.preservationSuccess ? Color(hex: "11998E") : Color(hex: "E94560")).opacity(0.2)
                                        ]),
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .overlay(
                                    Capsule()
                                        .stroke((item.preservationSuccess ? Color(hex: "11998E") : Color(hex: "E94560")).opacity(0.5), lineWidth: 1)
                                )
                        )
                        .shadow(color: (item.preservationSuccess ? Color(hex: "11998E") : Color(hex: "E94560")).opacity(0.4), radius: 6, x: 0, y: 3)
                        
                        // Duration badge
                        HStack(spacing: 5) {
                            Image(systemName: "clock.fill")
                                .font(.system(size: 11, weight: .semibold))
                            Text("\(item.preservationDurationDays)d")
                                .font(.system(size: 11, weight: .bold))
                        }
                        .foregroundColor(Color(hex: "2BD2FF"))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(
                            Capsule()
                                .fill(
                                    LinearGradient(
                                        gradient: Gradient(colors: [
                                            Color(hex: "2BD2FF").opacity(0.3),
                                            Color(hex: "2BD2FF").opacity(0.15)
                                        ]),
                                        startPoint: .leading,
                                        endPoint: .trailing
                                    )
                                )
                                .overlay(
                                    Capsule()
                                        .stroke(Color(hex: "2BD2FF").opacity(0.5), lineWidth: 1)
                                )
                        )
                        .shadow(color: Color(hex: "2BD2FF").opacity(0.3), radius: 4, x: 0, y: 2)
                    }
                }
                
                // Premium Divider with gradient
                ZStack {
                    Rectangle()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color.white.opacity(0),
                                    accentColor.opacity(0.4),
                                    Color.white.opacity(0)
                                ]),
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .frame(height: 1)
                    
                    HStack(spacing: 4) {
                        ForEach(0..<5) { _ in
                            Circle()
                                .fill(accentColor.opacity(0.3))
                                .frame(width: 3, height: 3)
                        }
                    }
                }
                
                // Details Grid with enhanced badges
                VStack(spacing: 11) {
                    HStack(spacing: 11) {
                        PremiumDetailBadge(icon: "archivebox.fill", text: item.storageContainerType, color: Color(hex: "667EEA"))
                        Spacer()
                        PremiumDetailBadge(icon: "seal.fill", text: "\(item.sealQualityRating)/10", color: Color(hex: "E94560"))
                    }
                    
                    HStack(spacing: 11) {
                        PremiumDetailBadge(icon: "location.fill", text: item.regionPracticed, color: Color(hex: "11998E"))
                        Spacer()
                        PremiumDetailBadge(icon: "thermometer", text: String(format: "%.0f°C", item.ambientTemperatureC), color: Color(hex: "F2994A"))
                    }
                    
                    HStack(spacing: 11) {
                        PremiumDetailBadge(icon: "cube.fill", text: String(format: "%.1fg/L Salt", item.saltRatioPerLitre), color: Color(hex: "2BD2FF"))
                        Spacer()
                        PremiumDetailBadge(icon: "drop.fill", text: String(format: "%.1fmL/L Acid", item.acidRatioPerLitre), color: Color(hex: "F2C94C"))
                    }
                    
                    if item.spoilageObserved {
                        HStack(spacing: 11) {
                            PremiumDetailBadge(icon: "exclamationmark.triangle.fill", text: "Spoilage Observed", color: Color(hex: "E94560"))
                            Spacer()
                        }
                    }
                }
            }
            .padding(20)
        }
        .shadow(color: accentColor.opacity(0.25), radius: 20, x: 0, y: 10)
        .onTapGesture(perform: onEdit)
        .contextMenu {
            Button(action: onEdit) {
                Label("Edit", systemImage: "pencil")
            }
            Button(role: .destructive, action: onDelete) {
                Label("Delete", systemImage: "trash.fill")
            }
        }
    }
    
    private var methodIcon: String {
        switch item.preservationMethod.lowercased() {
        case let m where m.contains("oil"): return "drop.fill"
        case let m where m.contains("pickling") || m.contains("pickle"): return "leaf.arrow.triangle.circlepath"
        case let m where m.contains("drying") || m.contains("dried"): return "sun.max.fill"
        case let m where m.contains("freezing") || m.contains("frozen"): return "snowflake"
        case let m where m.contains("canning") || m.contains("jar"): return "archivebox.fill"
        default: return "square.stack.3d.up.fill"
        }
    }
    
    private var accentColor: Color {
        switch item.preservationMethod.lowercased() {
        case let m where m.contains("oil"): return Color(hex: "F2C94C")
        case let m where m.contains("pickling") || m.contains("pickle"): return Color(hex: "11998E")
        case let m where m.contains("drying") || m.contains("dried"): return Color(hex: "F2994A")
        case let m where m.contains("freezing") || m.contains("frozen"): return Color(hex: "2BD2FF")
        case let m where m.contains("canning") || m.contains("jar"): return Color(hex: "667EEA")
        default: return Color(hex: "E94560")
        }
    }
}
