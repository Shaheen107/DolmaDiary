import SwiftUI
import Combine

@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)

// MARK: - Analysis Tab View
struct AnalysisTabView: View {
    @ObservedObject var ingredientManager: IngredientLedgerManager
    @ObservedObject var cookingManager: CookingSessionManager
    @ObservedObject var heirloomManager: HeirloomNoteManager
    @ObservedObject var preservationManager: PreservationGuideManager
    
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
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 20) {
                        // Total Overview Cards
                        overviewCardsSection
                        
                        // Ingredient Analysis
                        ingredientAnalysisSection
                        
                        // Cooking Sessions Analysis
                        cookingAnalysisSection
                        
                        // Heritage & Culture Analysis
                        heritageAnalysisSection
                        
                        // Preservation Analysis
                        preservationAnalysisSection
                        
                        // Cross-Category Insights
                        crossCategoryInsightsSection
                        
                        // Timeline Analysis
                        timelineAnalysisSection
                    }
                    .padding(16)
                    .padding(.bottom, 20)
                }
                .navigationTitle("Analysis")
                .navigationBarTitleDisplayMode(.inline)
            }
        }
    }
    
    // MARK: - Overview Cards Section
    private var overviewCardsSection: some View {
        VStack(spacing: 14) {
            HStack(spacing: 8) {
                Image(systemName: "chart.bar.fill")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(Color(hex: "667EEA"))
                
                Text("Overall Statistics")
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(.white)
                
                Spacer()
            }
            
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                StatCard(
                    title: "Total Entries",
                    value: "\(totalEntries)",
                    icon: "square.stack.3d.up.fill",
                    gradient: [Color(hex: "667EEA"), Color(hex: "764BA2")]
                )
                
                StatCard(
                    title: "Ingredients",
                    value: "\(ingredientManager.entries.count)",
                    icon: "leaf.fill",
                    gradient: [Color(hex: "11998E"), Color(hex: "38EF7D")]
                )
                
                StatCard(
                    title: "Sessions",
                    value: "\(cookingManager.entries.count)",
                    icon: "flame.fill",
                    gradient: [Color(hex: "FA8BFF"), Color(hex: "2BD2FF")]
                )
                
                StatCard(
                    title: "Stories",
                    value: "\(heirloomManager.entries.count)",
                    icon: "book.fill",
                    gradient: [Color(hex: "F2994A"), Color(hex: "F2C94C")]
                )
                
                StatCard(
                    title: "Methods",
                    value: "\(preservationManager.entries.count)",
                    icon: "archivebox.fill",
                    gradient: [Color(hex: "E94560"), Color(hex: "D63447")]
                )
                
                StatCard(
                    title: "Completion",
                    value: "\(completionRate)%",
                    icon: "checkmark.seal.fill",
                    gradient: [Color(hex: "667EEA"), Color(hex: "11998E")]
                )
            }
        }
    }
    
    // MARK: - Ingredient Analysis Section
    private var ingredientAnalysisSection: some View {
        VStack(spacing: 14) {
            SectionHeaderWithIcon(title: "Ingredient Insights", icon: "leaf.circle.fill", color: Color(hex: "11998E"))
            
            AnalysisCard(gradient: [Color(hex: "11998E"), Color(hex: "38EF7D")]) {
                VStack(spacing: 16) {
                    // Type Distribution
                    AnalysisRow(
                        icon: "square.grid.2x2.fill",
                        title: "Most Common Type",
                        value: mostCommonIngredientType,
                        color: Color(hex: "11998E")
                    )
                    
                    AnalysisDivider()
                    
                    // Regional Distribution
                    AnalysisRow(
                        icon: "location.fill",
                        title: "Top Region",
                        value: topIngredientRegion,
                        color: Color(hex: "11998E")
                    )
                    
                    AnalysisDivider()
                    
                    // Quality Metrics
                    AnalysisRow(
                        icon: "star.fill",
                        title: "Avg Spice Strength",
                        value: String(format: "%.1f/10", avgSpiceStrength),
                        color: Color(hex: "11998E")
                    )
                    
                    AnalysisDivider()
                    
                    // Certifications
                    HStack(spacing: 12) {
                        MiniStatBadge(
                            icon: "leaf.circle.fill",
                            value: "\(organicCount)",
                            label: "Organic",
                            color: Color(hex: "38EF7D")
                        )
                        
                        MiniStatBadge(
                            icon: "globe.europe.africa.fill",
                            value: "\(sustainableCount)",
                            label: "Sustainable",
                            color: Color(hex: "2BD2FF")
                        )
                    }
                }
            }
            
            // Seasonal Distribution
            SeasonalDistributionCard(
                seasons: ingredientSeasonalDistribution,
                gradient: [Color(hex: "11998E"), Color(hex: "38EF7D")]
            )
        }
    }
    
    // MARK: - Cooking Analysis Section
    private var cookingAnalysisSection: some View {
        VStack(spacing: 14) {
            SectionHeaderWithIcon(title: "Cooking Insights", icon: "flame.circle.fill", color: Color(hex: "E94560"))
            
            AnalysisCard(gradient: [Color(hex: "E94560"), Color(hex: "D63447")]) {
                VStack(spacing: 16) {
                    // Taste Rating
                    AnalysisRow(
                        icon: "star.fill",
                        title: "Avg Taste Rating",
                        value: String(format: "%.1f/10", avgTasteRating),
                        color: Color(hex: "E94560")
                    )
                    
                    AnalysisDivider()
                    
                    // Most Popular Origin
                    AnalysisRow(
                        icon: "person.3.fill",
                        title: "Popular Origin",
                        value: mostPopularFamilyOrigin,
                        color: Color(hex: "E94560")
                    )
                    
                    AnalysisDivider()
                    
                    // Average Steam Time
                    AnalysisRow(
                        icon: "timer",
                        title: "Avg Steam Time",
                        value: "\(avgSteamDuration) min",
                        color: Color(hex: "E94560")
                    )
                    
                    AnalysisDivider()
                    
                    // Guest Statistics
                    HStack(spacing: 12) {
                        MiniStatBadge(
                            icon: "person.2.fill",
                            value: "\(totalGuests)",
                            label: "Total Guests",
                            color: Color(hex: "FA8BFF")
                        )
                        
                        MiniStatBadge(
                            icon: "calendar",
                            value: "\(avgGuestCount)",
                            label: "Avg/Session",
                            color: Color(hex: "2BD2FF")
                        )
                    }
                }
            }
            
            // Occasion Distribution
            OccasionDistributionCard(
                occasions: cookingOccasionDistribution,
                gradient: [Color(hex: "E94560"), Color(hex: "D63447")]
            )
        }
    }
    
    // MARK: - Heritage Analysis Section
    private var heritageAnalysisSection: some View {
        VStack(spacing: 14) {
            SectionHeaderWithIcon(title: "Heritage Insights", icon: "book.circle.fill", color: Color(hex: "F2994A"))
            
            AnalysisCard(gradient: [Color(hex: "F2994A"), Color(hex: "F2C94C")]) {
                VStack(spacing: 16) {
                    // Generation Depth
                    AnalysisRow(
                        icon: "person.3.fill",
                        title: "Max Generation",
                        value: "\(maxGeneration) generations",
                        color: Color(hex: "F2994A")
                    )
                    
                    AnalysisDivider()
                    
                    // Village Diversity
                    AnalysisRow(
                        icon: "location.fill",
                        title: "Villages Documented",
                        value: "\(uniqueVillages)",
                        color: Color(hex: "F2994A")
                    )
                    
                    AnalysisDivider()
                    
                    // Historical Eras
                    AnalysisRow(
                        icon: "clock.arrow.circlepath",
                        title: "Historical Eras",
                        value: "\(uniqueEras)",
                        color: Color(hex: "F2994A")
                    )
                    
                    AnalysisDivider()
                    
                    // Transmission Methods
                    HStack(spacing: 12) {
                        MiniStatBadge(
                            icon: "mouth.fill",
                            value: "\(oralTransmissions)",
                            label: "Oral",
                            color: Color(hex: "667EEA")
                        )
                        
                        MiniStatBadge(
                            icon: "doc.text.fill",
                            value: "\(writtenTransmissions)",
                            label: "Written",
                            color: Color(hex: "11998E")
                        )
                    }
                }
            }
            
            // Emotional Tone Distribution
            EmotionalToneCard(
                tones: emotionalToneDistribution,
                gradient: [Color(hex: "F2994A"), Color(hex: "F2C94C")]
            )
        }
    }
    
    // MARK: - Preservation Analysis Section
    private var preservationAnalysisSection: some View {
        VStack(spacing: 14) {
            SectionHeaderWithIcon(title: "Preservation Insights", icon: "archivebox.circle.fill", color: Color(hex: "2BD2FF"))
            
            AnalysisCard(gradient: [Color(hex: "2BD2FF"), Color(hex: "667EEA")]) {
                VStack(spacing: 16) {
                    // Success Rate
                    AnalysisRow(
                        icon: "checkmark.seal.fill",
                        title: "Success Rate",
                        value: "\(preservationSuccessRate)%",
                        color: Color(hex: "11998E")
                    )
                    
                    AnalysisDivider()
                    
                    // Average Duration
                    AnalysisRow(
                        icon: "clock.fill",
                        title: "Avg Duration",
                        value: "\(avgPreservationDuration) days",
                        color: Color(hex: "2BD2FF")
                    )
                    
                    AnalysisDivider()
                    
                    // Best Method
                    AnalysisRow(
                        icon: "star.fill",
                        title: "Most Used Method",
                        value: mostUsedPreservationMethod,
                        color: Color(hex: "667EEA")
                    )
                    
                    AnalysisDivider()
                    
                    // Quality Metrics
                    HStack(spacing: 12) {
                        MiniStatBadge(
                            icon: "seal.fill",
                            value: String(format: "%.1f", avgSealQuality),
                            label: "Avg Seal",
                            color: Color(hex: "E94560")
                        )
                        
                        MiniStatBadge(
                            icon: "exclamationmark.triangle.fill",
                            value: "\(spoilageCount)",
                            label: "Spoilage",
                            color: Color(hex: "F2994A")
                        )
                    }
                }
            }
            
            // Container Type Distribution
            ContainerTypeCard(
                containers: containerTypeDistribution,
                gradient: [Color(hex: "2BD2FF"), Color(hex: "667EEA")]
            )
        }
    }
    
    // MARK: - Cross-Category Insights Section
    private var crossCategoryInsightsSection: some View {
        VStack(spacing: 14) {
            SectionHeaderWithIcon(title: "Cross-Category Insights", icon: "arrow.triangle.branch", color: Color(hex: "FA8BFF"))
            
            AnalysisCard(gradient: [Color(hex: "FA8BFF"), Color(hex: "2BD2FF")]) {
                VStack(spacing: 16) {
                    // Ingredient to Session Ratio
                    AnalysisRow(
                        icon: "arrow.left.arrow.right",
                        title: "Ingredient/Session Ratio",
                        value: String(format: "%.2f", ingredientToSessionRatio),
                        color: Color(hex: "FA8BFF")
                    )
                    
                    AnalysisDivider()
                    
                    // Story to Session Ratio
                    AnalysisRow(
                        icon: "arrow.left.arrow.right",
                        title: "Story/Session Ratio",
                        value: String(format: "%.2f", storyToSessionRatio),
                        color: Color(hex: "FA8BFF")
                    )
                    
                    AnalysisDivider()
                    
                    // Documentation Completeness
                    AnalysisRow(
                        icon: "checkmark.circle.fill",
                        title: "Documentation Score",
                        value: "\(documentationScore)/100",
                        color: Color(hex: "11998E")
                    )
                    
                    AnalysisDivider()
                    
                    // Regional Coverage
                    AnalysisRow(
                        icon: "map.fill",
                        title: "Regions Covered",
                        value: "\(totalRegionsCovered)",
                        color: Color(hex: "667EEA")
                    )
                }
            }
        }
    }
    
    // MARK: - Timeline Analysis Section
    private var timelineAnalysisSection: some View {
        VStack(spacing: 14) {
            SectionHeaderWithIcon(title: "Timeline Analysis", icon: "calendar.circle.fill", color: Color(hex: "667EEA"))
            
            AnalysisCard(gradient: [Color(hex: "667EEA"), Color(hex: "764BA2")]) {
                VStack(spacing: 16) {
                    // Recent Activity
                    AnalysisRow(
                        icon: "clock.fill",
                        title: "Last Entry",
                        value: lastEntryDate,
                        color: Color(hex: "667EEA")
                    )
                    
                    AnalysisDivider()
                    
                    // Most Active Month
                    AnalysisRow(
                        icon: "calendar",
                        title: "Most Active Period",
                        value: mostActiveMonth,
                        color: Color(hex: "667EEA")
                    )
                    
                    AnalysisDivider()
                    
                    // Activity Rate
                    AnalysisRow(
                        icon: "chart.line.uptrend.xyaxis",
                        title: "Avg Entries/Month",
                        value: String(format: "%.1f", avgEntriesPerMonth),
                        color: Color(hex: "667EEA")
                    )
                    
                    AnalysisDivider()
                    
                    // Period Statistics
                    HStack(spacing: 12) {
                        MiniStatBadge(
                            icon: "calendar.badge.clock",
                            value: "\(entriesThisMonth)",
                            label: "This Month",
                            color: Color(hex: "11998E")
                        )
                        
                        MiniStatBadge(
                            icon: "calendar",
                            value: "\(entriesThisYear)",
                            label: "This Year",
                            color: Color(hex: "E94560")
                        )
                    }
                }
            }
            
            // Monthly Activity Card
            MonthlyActivityCard(
                monthlyData: monthlyActivityData,
                gradient: [Color(hex: "667EEA"), Color(hex: "764BA2")]
            )
        }
    }
    
    // MARK: - Computed Properties
    
    private var totalEntries: Int {
        ingredientManager.entries.count +
        cookingManager.entries.count +
        heirloomManager.entries.count +
        preservationManager.entries.count
    }
    
    private var completionRate: Int {
        guard totalEntries > 0 else { return 0 }
        let filledFields = calculateFilledFields()
        let totalFields = totalEntries * 15 // Approximate average fields per entry
        return min(100, Int((Double(filledFields) / Double(totalFields)) * 100))
    }
    
    private func calculateFilledFields() -> Int {
        var count = 0
        for entry in ingredientManager.entries {
            if !entry.ingredientName.isEmpty { count += 1 }
            if !entry.supplierName.isEmpty { count += 1 }
            if !entry.culturalNote.isEmpty { count += 1 }
        }
        for entry in cookingManager.entries {
            if !entry.recipeTitle.isEmpty { count += 1 }
            if !entry.aromaNotes.isEmpty { count += 1 }
            if !entry.lessonLearned.isEmpty { count += 1 }
        }
        return count
    }
    
    // Ingredient Analytics
    private var mostCommonIngredientType: String {
        let types = ingredientManager.entries.map { $0.ingredientType }
        guard !types.isEmpty else { return "N/A" }
        let counts = Dictionary(grouping: types, by: { $0 }).mapValues { $0.count }
        return counts.max(by: { $0.value < $1.value })?.key ?? "N/A"
    }
    
    private var topIngredientRegion: String {
        let regions = ingredientManager.entries.map { $0.regionalOrigin }
        guard !regions.isEmpty else { return "N/A" }
        let counts = Dictionary(grouping: regions, by: { $0 }).mapValues { $0.count }
        return counts.max(by: { $0.value < $1.value })?.key ?? "N/A"
    }
    
    private var avgSpiceStrength: Double {
        guard !ingredientManager.entries.isEmpty else { return 0 }
        let total = ingredientManager.entries.reduce(0) { $0 + $1.spiceStrengthLevel }
        return Double(total) / Double(ingredientManager.entries.count)
    }
    
    private var organicCount: Int {
        ingredientManager.entries.filter { $0.organicCertified }.count
    }
    
    private var sustainableCount: Int {
        ingredientManager.entries.filter { $0.sustainableSource }.count
    }
    
    private var ingredientSeasonalDistribution: [String: Int] {
        Dictionary(grouping: ingredientManager.entries, by: { $0.harvestSeason })
            .mapValues { $0.count }
    }
    
    // Cooking Analytics
    private var avgTasteRating: Double {
        guard !cookingManager.entries.isEmpty else { return 0 }
        let total = cookingManager.entries.reduce(0) { $0 + $1.tasteRating }
        return Double(total) / Double(cookingManager.entries.count)
    }
    
    private var mostPopularFamilyOrigin: String {
        let origins = cookingManager.entries.map { $0.familyOrigin }
        guard !origins.isEmpty else { return "N/A" }
        let counts = Dictionary(grouping: origins, by: { $0 }).mapValues { $0.count }
        return counts.max(by: { $0.value < $1.value })?.key ?? "N/A"
    }
    
    private var avgSteamDuration: Int {
        guard !cookingManager.entries.isEmpty else { return 0 }
        let total = cookingManager.entries.reduce(0) { $0 + $1.steamDurationMinutes }
        return total / cookingManager.entries.count
    }
    
    private var totalGuests: Int {
        cookingManager.entries.reduce(0) { $0 + $1.guestCount }
    }
    
    private var avgGuestCount: Int {
        guard !cookingManager.entries.isEmpty else { return 0 }
        return totalGuests / cookingManager.entries.count
    }
    
    private var cookingOccasionDistribution: [String: Int] {
        Dictionary(grouping: cookingManager.entries, by: { $0.servingOccasion })
            .mapValues { $0.count }
    }
    
    // Heritage Analytics
    private var maxGeneration: Int {
        heirloomManager.entries.map { $0.familyGeneration }.max() ?? 0
    }
    
    private var uniqueVillages: Int {
        Set(heirloomManager.entries.map { $0.originVillage }).count
    }
    
    private var uniqueEras: Int {
        Set(heirloomManager.entries.map { $0.historicalEra }).count
    }
    
    private var oralTransmissions: Int {
        heirloomManager.entries.filter { $0.transmissionMethod == "Oral" }.count
    }
    
    private var writtenTransmissions: Int {
        heirloomManager.entries.filter { $0.transmissionMethod == "Written" }.count
    }
    
    private var emotionalToneDistribution: [String: Int] {
        Dictionary(grouping: heirloomManager.entries, by: { $0.emotionalTone })
            .mapValues { $0.count }
    }
    
    // Preservation Analytics
    private var preservationSuccessRate: Int {
        guard !preservationManager.entries.isEmpty else { return 0 }
        let successCount = preservationManager.entries.filter { $0.preservationSuccess }.count
        return Int((Double(successCount) / Double(preservationManager.entries.count)) * 100)
    }
    
    private var avgPreservationDuration: Int {
        guard !preservationManager.entries.isEmpty else { return 0 }
        let total = preservationManager.entries.reduce(0) { $0 + $1.preservationDurationDays }
        return total / preservationManager.entries.count
    }
    
    private var mostUsedPreservationMethod: String {
        let methods = preservationManager.entries.map { $0.preservationMethod }
        guard !methods.isEmpty else { return "N/A" }
        let counts = Dictionary(grouping: methods, by: { $0 }).mapValues { $0.count }
        return counts.max(by: { $0.value < $1.value })?.key ?? "N/A"
    }
    
    private var avgSealQuality: Double {
        guard !preservationManager.entries.isEmpty else { return 0 }
        let total = preservationManager.entries.reduce(0) { $0 + $1.sealQualityRating }
        return Double(total) / Double(preservationManager.entries.count)
    }
    
    private var spoilageCount: Int {
        preservationManager.entries.filter { $0.spoilageObserved }.count
    }
    
    private var containerTypeDistribution: [String: Int] {
        Dictionary(grouping: preservationManager.entries, by: { $0.storageContainerType })
            .mapValues { $0.count }
    }
    
    // Cross-Category Analytics
    private var ingredientToSessionRatio: Double {
        guard cookingManager.entries.count > 0 else { return 0 }
        return Double(ingredientManager.entries.count) / Double(cookingManager.entries.count)
    }
    
    private var storyToSessionRatio: Double {
        guard cookingManager.entries.count > 0 else { return 0 }
        return Double(heirloomManager.entries.count) / Double(cookingManager.entries.count)
    }
    
    private var documentationScore: Int {
        let hasIngredients = ingredientManager.entries.count > 0 ? 25 : 0
        let hasSessions = cookingManager.entries.count > 0 ? 25 : 0
        let hasStories = heirloomManager.entries.count > 0 ? 25 : 0
        let hasPreservation = preservationManager.entries.count > 0 ? 25 : 0
        return hasIngredients + hasSessions + hasStories + hasPreservation
    }
    
    private var totalRegionsCovered: Int {
        var regions = Set<String>()
        regions.formUnion(ingredientManager.entries.map { $0.regionalOrigin })
        regions.formUnion(heirloomManager.entries.map { $0.originVillage })
        regions.formUnion(preservationManager.entries.map { $0.regionPracticed })
        return regions.count
    }
    
    // Timeline Analytics
    private var lastEntryDate: String {
        let allDates: [Date] = ingredientManager.entries.map { $0.recordDate } +
                                cookingManager.entries.map { $0.sessionDate } +
                                heirloomManager.entries.map { $0.dateRecorded } +
                                preservationManager.entries.map { $0.preservationDate }
        
        guard let latest = allDates.max() else { return "N/A" }
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: latest)
    }
    
    private var mostActiveMonth: String {
        let allDates: [Date] = ingredientManager.entries.map { $0.recordDate } +
                                cookingManager.entries.map { $0.sessionDate } +
                                heirloomManager.entries.map { $0.dateRecorded } +
                                preservationManager.entries.map { $0.preservationDate }
        
        guard !allDates.isEmpty else { return "N/A" }
        
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        
        let monthCounts = Dictionary(grouping: allDates, by: { formatter.string(from: $0) })
            .mapValues { $0.count }
        
        return monthCounts.max(by: { $0.value < $1.value })?.key ?? "N/A"
    }
    
    private var avgEntriesPerMonth: Double {
        let allDates: [Date] = ingredientManager.entries.map { $0.recordDate } +
                                cookingManager.entries.map { $0.sessionDate } +
                                heirloomManager.entries.map { $0.dateRecorded } +
                                preservationManager.entries.map { $0.preservationDate }
        
        guard !allDates.isEmpty else { return 0 }
        
        let calendar = Calendar.current
        let uniqueMonths = Set(allDates.map { calendar.dateComponents([.year, .month], from: $0) })
        
        return Double(allDates.count) / Double(uniqueMonths.count)
    }
    
    private var entriesThisMonth: Int {
        let calendar = Calendar.current
        let now = Date()
        let currentMonth = calendar.component(.month, from: now)
        let currentYear = calendar.component(.year, from: now)
        
        let allDates: [Date] = ingredientManager.entries.map { $0.recordDate } +
                                cookingManager.entries.map { $0.sessionDate } +
                                heirloomManager.entries.map { $0.dateRecorded } +
                                preservationManager.entries.map { $0.preservationDate }
        
        return allDates.filter {
            calendar.component(.month, from: $0) == currentMonth &&
            calendar.component(.year, from: $0) == currentYear
        }.count
    }
    
    private var entriesThisYear: Int {
        let calendar = Calendar.current
        let currentYear = calendar.component(.year, from: Date())
        
        let allDates: [Date] = ingredientManager.entries.map { $0.recordDate } +
                                cookingManager.entries.map { $0.sessionDate } +
                                heirloomManager.entries.map { $0.dateRecorded } +
                                preservationManager.entries.map { $0.preservationDate }
        
        return allDates.filter { calendar.component(.year, from: $0) == currentYear }.count
    }
    
    private var monthlyActivityData: [(month: String, count: Int)] {
        let allDates: [Date] = ingredientManager.entries.map { $0.recordDate } +
                                cookingManager.entries.map { $0.sessionDate } +
                                heirloomManager.entries.map { $0.dateRecorded } +
                                preservationManager.entries.map { $0.preservationDate }
        
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM"
        
        let grouped = Dictionary(grouping: allDates, by: { formatter.string(from: $0) })
        let sorted = grouped.map { (month: $0.key, count: $0.value.count) }
            .sorted { monthOrder($0.month) < monthOrder($1.month) }
        
        return Array(sorted.prefix(6))
    }
    
    private func monthOrder(_ month: String) -> Int {
        let months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"]
        return months.firstIndex(of: month) ?? 0
    }
}

// MARK: - Supporting Components

struct StatCard: View {
    let title: String
    let value: String
    let icon: String
    let gradient: [Color]
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 16)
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
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(
                            LinearGradient(
                                gradient: Gradient(colors: gradient.map { $0.opacity(0.5) }),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1.5
                        )
                )
            
            VStack(spacing: 8) {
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
                        .frame(width: 40, height: 40)
                    
                    Image(systemName: icon)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(gradient[0])
                }
                
                Text(value)
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(.white)
                
                Text(title)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundColor(.white.opacity(0.7))
                    .multilineTextAlignment(.center)
            }
            .padding(.vertical, 14)
        }
        .frame(height: 130)
        .shadow(color: gradient[0].opacity(0.3), radius: 10, x: 0, y: 5)
    }
}

struct SectionHeaderWithIcon: View {
    let title: String
    let icon: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 10) {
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
                    .frame(width: 32, height: 32)
                
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(color)
            }
            
            Text(title)
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(.white)
            
            Spacer()
        }
        .padding(.top, 8)
    }
}

struct AnalysisCard<Content: View>: View {
    let gradient: [Color]
    let content: Content
    
    init(gradient: [Color], @ViewBuilder content: () -> Content) {
        self.gradient = gradient
        self.content = content()
    }
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(gradient[0].opacity(0.2))
                .blur(radius: 15)
            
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
                                    Color.white.opacity(0.1),
                                    Color.white.opacity(0.05)
                                ]),
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            ),
                            lineWidth: 1
                        )
                )
            
            content
                .padding(20)
        }
        .shadow(color: Color.black.opacity(0.3), radius: 15, x: 0, y: 8)
    }
}

struct AnalysisRow: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 12) {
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
                    .frame(width: 36, height: 36)
                
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundColor(color)
            }
            
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(.white.opacity(0.8))
            
            Spacer()
            
            Text(value)
                .font(.system(size: 15, weight: .bold))
                .foregroundColor(.white)
        }
    }
}

struct AnalysisDivider: View {
    var body: some View {
        Rectangle()
            .fill(
                LinearGradient(
                    gradient: Gradient(colors: [
                        Color.white.opacity(0),
                        Color.white.opacity(0.1),
                        Color.white.opacity(0)
                    ]),
                    startPoint: .leading,
                    endPoint: .trailing
                )
            )
            .frame(height: 1)
    }
}

struct MiniStatBadge: View {
    let icon: String
    let value: String
    let label: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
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
                    .frame(width: 44, height: 44)
                
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundColor(color)
            }
            
            Text(value)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.white)
            
            Text(label)
                .font(.system(size: 11, weight: .medium))
                .foregroundColor(.white.opacity(0.7))
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white.opacity(0.05))
        )
    }
}

struct SeasonalDistributionCard: View {
    let seasons: [String: Int]
    let gradient: [Color]
    
    var body: some View {
        AnalysisCard(gradient: gradient) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Image(systemName: "calendar.circle.fill")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(gradient[0])
                    
                    Text("Seasonal Distribution")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                }
                
                if seasons.isEmpty {
                    Text("No data available")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.6))
                        .padding(.vertical, 8)
                } else {
                    VStack(spacing: 10) {
                        ForEach(seasons.sorted(by: { $0.value > $1.value }), id: \.key) { season, count in
                            HStack {
                                Text(season)
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(.white.opacity(0.9))
                                
                                Spacer()
                                
                                Text("\(count)")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(gradient[0])
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 4)
                                    .background(
                                        Capsule()
                                            .fill(gradient[0].opacity(0.2))
                                    )
                            }
                        }
                    }
                }
            }
        }
    }
}

struct OccasionDistributionCard: View {
    let occasions: [String: Int]
    let gradient: [Color]
    
    var body: some View {
        AnalysisCard(gradient: gradient) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Image(systemName: "party.popper.fill")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(gradient[0])
                    
                    Text("Occasion Distribution")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                }
                
                if occasions.isEmpty {
                    Text("No data available")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.6))
                        .padding(.vertical, 8)
                } else {
                    VStack(spacing: 10) {
                        ForEach(occasions.sorted(by: { $0.value > $1.value }), id: \.key) { occasion, count in
                            HStack {
                                Text(occasion)
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(.white.opacity(0.9))
                                
                                Spacer()
                                
                                Text("\(count)")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(gradient[0])
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 4)
                                    .background(
                                        Capsule()
                                            .fill(gradient[0].opacity(0.2))
                                    )
                            }
                        }
                    }
                }
            }
        }
    }
}

struct EmotionalToneCard: View {
    let tones: [String: Int]
    let gradient: [Color]
    
    var body: some View {
        AnalysisCard(gradient: gradient) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Image(systemName: "heart.circle.fill")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(gradient[0])
                    
                    Text("Emotional Tone Distribution")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                }
                
                if tones.isEmpty {
                    Text("No data available")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.6))
                        .padding(.vertical, 8)
                } else {
                    VStack(spacing: 10) {
                        ForEach(tones.sorted(by: { $0.value > $1.value }), id: \.key) { tone, count in
                            HStack {
                                Text(tone)
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(.white.opacity(0.9))
                                
                                Spacer()
                                
                                Text("\(count)")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(gradient[0])
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 4)
                                    .background(
                                        Capsule()
                                            .fill(gradient[0].opacity(0.2))
                                    )
                            }
                        }
                    }
                }
            }
        }
    }
}

struct ContainerTypeCard: View {
    let containers: [String: Int]
    let gradient: [Color]
    
    var body: some View {
        AnalysisCard(gradient: gradient) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Image(systemName: "archivebox.circle.fill")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(gradient[0])
                    
                    Text("Container Type Distribution")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                }
                
                if containers.isEmpty {
                    Text("No data available")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.6))
                        .padding(.vertical, 8)
                } else {
                    VStack(spacing: 10) {
                        ForEach(containers.sorted(by: { $0.value > $1.value }), id: \.key) { container, count in
                            HStack {
                                Text(container)
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(.white.opacity(0.9))
                                
                                Spacer()
                                
                                Text("\(count)")
                                    .font(.system(size: 14, weight: .bold))
                                    .foregroundColor(gradient[0])
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 4)
                                    .background(
                                        Capsule()
                                            .fill(gradient[0].opacity(0.2))
                                    )
                            }
                        }
                    }
                }
            }
        }
    }
}

struct MonthlyActivityCard: View {
    let monthlyData: [(month: String, count: Int)]
    let gradient: [Color]
    
    var body: some View {
        AnalysisCard(gradient: gradient) {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Image(systemName: "chart.bar.fill")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundColor(gradient[0])
                    
                    Text("Recent Monthly Activity")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.white)
                }
                
                if monthlyData.isEmpty {
                    Text("No data available")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.6))
                        .padding(.vertical, 8)
                } else {
                    VStack(spacing: 10) {
                        ForEach(monthlyData, id: \.month) { data in
                            HStack {
                                Text(data.month)
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(.white.opacity(0.9))
                                    .frame(width: 50, alignment: .leading)
                                
                                GeometryReader { geo in
                                    ZStack(alignment: .leading) {
                                        RoundedRectangle(cornerRadius: 6)
                                            .fill(Color.white.opacity(0.1))
                                            .frame(height: 16)
                                        
                                        let maxCount = monthlyData.map { $0.count }.max() ?? 1
                                        let width = CGFloat(data.count) / CGFloat(maxCount) * geo.size.width
                                        
                                        RoundedRectangle(cornerRadius: 6)
                                            .fill(
                                                LinearGradient(
                                                    gradient: Gradient(colors: gradient),
                                                    startPoint: .leading,
                                                    endPoint: .trailing
                                                )
                                            )
                                            .frame(width: max(20, width), height: 16)
                                    }
                                }
                                .frame(height: 16)
                                
                                Text("\(data.count)")
                                    .font(.system(size: 13, weight: .bold))
                                    .foregroundColor(.white)
                                    .frame(width: 30, alignment: .trailing)
                            }
                        }
                    }
                }
            }
        }
    }
}
