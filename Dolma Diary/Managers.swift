import SwiftUI
import Combine


// MARK: - Managers
class IngredientLedgerManager: ObservableObject {
    @Published private(set) var entries: [IngredientLedgerEntry] = []
    private let key = "IngredientLedger"
    
    init() { loadData() }
    
    private func loadData() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([IngredientLedgerEntry].self, from: data) {
            entries = decoded
        } else {
            entries = sampleData()
        }
    }
    
    func save(_ entry: IngredientLedgerEntry) {
        if let index = entries.firstIndex(where: { $0.id == entry.id }) {
            entries[index] = entry
        } else {
            entries.append(entry)
        }
        persistData()
    }
    
    func delete(_ id: UUID) {
        entries.removeAll { $0.id == id }
        persistData()
    }
    
    private func persistData() {
        if let encoded = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(encoded, forKey: key)
        }
    }
    
    private func sampleData() -> [IngredientLedgerEntry] {
        [
            IngredientLedgerEntry(ingredientName: "Vine Leaves", ingredientType: "Leaf", regionalOrigin: "Hatay", localVariety: "Purple Grape Leaf", harvestSeason: "Spring", supplierName: "Ahmed Farm", villageName: "Antakya", moistureLevelPercent: 45.5, oilAcidityPercent: 0.3, spiceStrengthLevel: 5, preservationMethod: "Pickled", culturalNote: "Sacred in spring rituals", sustainableSource: true, organicCertified: true, historicalUsage: "Ottoman-era tradition", associatedDishVariation: "Vegetarian Dolma", pairingSuggestion: "Lemon yogurt sauce", recordDate: Date(), notes: "Premium quality leaves"),
            IngredientLedgerEntry(ingredientName: "Sumac", ingredientType: "Spice", regionalOrigin: "Gaziantep", localVariety: "Red Sumac", harvestSeason: "Autumn", supplierName: "Spice Co-op", villageName: "Gaziantep", moistureLevelPercent: 8.0, oilAcidityPercent: 0.0, spiceStrengthLevel: 7, preservationMethod: "Dried", culturalNote: "Symbol of tangy flavor", sustainableSource: true, organicCertified: false, historicalUsage: "Used for 500 years", associatedDishVariation: "Traditional Dolma", pairingSuggestion: "Enhances meat filling", recordDate: Date().addingTimeInterval(-86400), notes: "Bright red color")
        ]
    }
}

class CookingSessionManager: ObservableObject {
    @Published private(set) var entries: [CookingSessionEntry] = []
    private let key = "CookingSession"
    
    init() { loadData() }
    
    private func loadData() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([CookingSessionEntry].self, from: data) {
            entries = decoded
        } else {
            entries = sampleData()
        }
    }
    
    func save(_ entry: CookingSessionEntry) {
        if let index = entries.firstIndex(where: { $0.id == entry.id }) {
            entries[index] = entry
        } else {
            entries.append(entry)
        }
        persistData()
    }
    
    func delete(_ id: UUID) {
        entries.removeAll { $0.id == id }
        persistData()
    }
    
    private func persistData() {
        if let encoded = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(encoded, forKey: key)
        }
    }
    
    private func sampleData() -> [CookingSessionEntry] {
        [
            CookingSessionEntry(sessionDate: Date(), recipeTitle: "Mother's Olive Dolma", familyOrigin: "Armenian", stuffingRatioRiceToMeat: "2:1", oliveOilUsed: "Early Harvest Aegean", vineLeafBatchOrigin: "Hatay Vineyard", steamDurationMinutes: 45, waterLevelCups: 2.5, potLayeringStyle: "Leaf base", tasteRating: 9, aromaNotes: "Lemony, earthy, subtle spice", servingOccasion: "Eid", guestCount: 8, culturalContext: "After Friday prayer", lessonLearned: "Lower heat yields better texture", pairedSideDish: "Yogurt with mint", reheatSuitability: true, storageDurationDays: 7, outcomeComment: "Perfectly balanced acidity", recordedBy: "Fatma"),
            CookingSessionEntry(sessionDate: Date().addingTimeInterval(-172800), recipeTitle: "Traditional Levantine Dolma", familyOrigin: "Levantine", stuffingRatioRiceToMeat: "1:1", oliveOilUsed: "Virgin Olive Oil", vineLeafBatchOrigin: "Beirut Market", steamDurationMinutes: 50, waterLevelCups: 3.0, potLayeringStyle: "Onion ring base", tasteRating: 8, aromaNotes: "Rich and complex", servingOccasion: "Family Reunion", guestCount: 12, culturalContext: "Harvest celebration", lessonLearned: "Fresh leaves make difference", pairedSideDish: "Tahini sauce", reheatSuitability: true, storageDurationDays: 5, outcomeComment: "Guests loved it", recordedBy: "Leyla")
        ]
    }
}

class HeirloomNoteManager: ObservableObject {
    @Published private(set) var entries: [HeirloomNoteEntry] = []
    private let key = "HeirloomNote"
    
    init() { loadData() }
    
    private func loadData() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([HeirloomNoteEntry].self, from: data) {
            entries = decoded
        } else {
            entries = sampleData()
        }
    }
    
    func save(_ entry: HeirloomNoteEntry) {
        if let index = entries.firstIndex(where: { $0.id == entry.id }) {
            entries[index] = entry
        } else {
            entries.append(entry)
        }
        persistData()
    }
    
    func delete(_ id: UUID) {
        entries.removeAll { $0.id == id }
        persistData()
    }
    
    private func persistData() {
        if let encoded = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(encoded, forKey: key)
        }
    }
    
    private func sampleData() -> [HeirloomNoteEntry] {
        [
            HeirloomNoteEntry(entryTitle: "Grandmother's Dolma Wisdom", elderName: "Nana Sona", originVillage: "Van", oralStory: "Always use fresh leaves picked at dawn for best flavor", familyGeneration: 4, culturalMeaning: "Marks spring renewal and family bonds", dialectWordsUsed: ["Yapraq", "Dolma"], symbolicIngredient: "Vine Leaf for patience", cookingToolMentioned: "Copper pot", associatedCelebration: "Nowruz", recipeDifferenceNote: "Uses bulgur instead of rice", historicalEra: "Ottoman-era", emotionalTone: "Nostalgic", regionalVariantName: "Van Dolma", sharedByFamilyMember: "Aunt Leyla", transmissionMethod: "Oral", preservationEffortNote: "Recording for future generations", dateRecorded: Date(), editorNote: "Precious family memory"),
            HeirloomNoteEntry(entryTitle: "Father's Secret Recipe", elderName: "Baba Hrant", originVillage: "Aleppo", oralStory: "The key is in the hand movement when rolling, not the ingredients", familyGeneration: 3, culturalMeaning: "Connection to ancestral homeland", dialectWordsUsed: ["Mahshi", "Waraq"], symbolicIngredient: "Lemon for clarity", cookingToolMentioned: "Stone mortar", associatedCelebration: "Easter", recipeDifferenceNote: "Unique meat spice blend", historicalEra: "Pre-migration", emotionalTone: "Joyful", regionalVariantName: "Aleppo Dolma", sharedByFamilyMember: "Uncle Raffi", transmissionMethod: "Apprenticeship", preservationEffortNote: "Video documentation in progress", dateRecorded: Date().addingTimeInterval(-604800), editorNote: "Taught by direct observation")
        ]
    }
}

class PreservationGuideManager: ObservableObject {
    @Published private(set) var entries: [PreservationGuideEntry] = []
    private let key = "PreservationGuide"
    
    init() { loadData() }
    
    private func loadData() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([PreservationGuideEntry].self, from: data) {
            entries = decoded
        } else {
            entries = sampleData()
        }
    }
    
    func save(_ entry: PreservationGuideEntry) {
        if let index = entries.firstIndex(where: { $0.id == entry.id }) {
            entries[index] = entry
        } else {
            entries.append(entry)
        }
        persistData()
    }
    
    func delete(_ id: UUID) {
        entries.removeAll { $0.id == id }
        persistData()
    }
    
    private func persistData() {
        if let encoded = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(encoded, forKey: key)
        }
    }
    
    private func sampleData() -> [PreservationGuideEntry] {
        [
            PreservationGuideEntry(preservationMethod: "Olive oil sealing", storageContainerType: "Glass jar", sealQualityRating: 9, oliveOilLayerThicknessMM: 8.5, ambientTemperatureC: 18.0, preservationDurationDays: 30, spoilageObserved: false, spoilageNotes: "None", seasonalVersion: "Winter Dolma", saltRatioPerLitre: 25.0, acidRatioPerLitre: 0.0, reuseOfOil: true, tasteChangeNote: "Flavor deepened", textureChangeNote: "Leaves became tender", sustainableStorageTip: "Reuse glass jars", localContainerSource: "Gaziantep Market", preservationDate: Date(), regionPracticed: "Hatay", preservationSuccess: true, preservationComment: "Excellent preservation"),
            PreservationGuideEntry(preservationMethod: "Pickling brine", storageContainerType: "Tin can", sealQualityRating: 7, oliveOilLayerThicknessMM: 0.0, ambientTemperatureC: 15.0, preservationDurationDays: 45, spoilageObserved: false, spoilageNotes: "Slight cloudiness", seasonalVersion: "Summer Dolma", saltRatioPerLitre: 30.0, acidRatioPerLitre: 35.0, reuseOfOil: false, tasteChangeNote: "Tangy and preserved", textureChangeNote: "Crunchy texture retained", sustainableStorageTip: "Use local vinegar", localContainerSource: "Beirut Souk", preservationDate: Date().addingTimeInterval(-259200), regionPracticed: "Levant", preservationSuccess: true, preservationComment: "Good shelf life")
        ]
    }
}
