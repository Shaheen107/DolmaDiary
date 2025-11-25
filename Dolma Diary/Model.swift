import Foundation
import SwiftUI

// MARK: - 1️⃣ IngredientLedgerEntry
// Tracks Dolma ingredient sources, agricultural origins, and flavor traditions
struct IngredientLedgerEntry: Identifiable, Codable {
    var id = UUID()
    var ingredientName: String               // "Vine Leaves", "Sumac", "Bulgur"
    var ingredientType: String               // "Leaf", "Grain", "Spice", "Oil"
    var regionalOrigin: String               // "Hatay", "Gaziantep", "Beirut", "Yerevan"
    var localVariety: String                 // "Early Harvest Olive", "Purple Grape Leaf"
    var harvestSeason: String                // "Spring", "Summer", "Autumn"
    var supplierName: String                 // Farmer or co-op
    var villageName: String                  // Production village
    var moistureLevelPercent: Double         // For leaf texture tracking
    var oilAcidityPercent: Double            // Olive oil quality
    var spiceStrengthLevel: Int              // 1–10 heat or aroma intensity
    var preservationMethod: String           // "Dried", "Pickled", "Cold Stored"
    var culturalNote: String                 // "Leaves used in Ramadan dishes"
    var sustainableSource: Bool              // Locally grown, non-industrial
    var organicCertified: Bool               // Eco certification
    var historicalUsage: String              // "Traditional in 18th-century Armenian Dolma"
    var associatedDishVariation: String      // "Vegetarian Dolma", "Yalancı Dolma"
    var pairingSuggestion: String            // "Best with lemon yogurt sauce"
    var recordDate: Date                     // Entry date
    var notes: String                        // Freeform notes
}

// MARK: - 2️⃣ CookingSessionEntry
// Logs every Dolma preparation with sensory and procedural notes
struct CookingSessionEntry: Identifiable, Codable {
    var id = UUID()
    var sessionDate: Date                    // When cooked
    var recipeTitle: String                  // "Mother’s Olive Dolma"
    var familyOrigin: String                 // "Armenian", "Turkish", "Levantine"
    var stuffingRatioRiceToMeat: String      // "2:1", "1:1"
    var oliveOilUsed: String                 // "Early Harvest Aegean"
    var vineLeafBatchOrigin: String          // "Hatay Vineyard"
    var steamDurationMinutes: Int            // Duration
    var waterLevelCups: Double               // Liquid added
    var potLayeringStyle: String             // "Leaf base", "Onion ring base"
    var tasteRating: Int                     // 1–10
    var aromaNotes: String                   // "Lemony, earthy, subtle spice"
    var servingOccasion: String              // "Eid", "Harvest Meal", "Family Reunion"
    var guestCount: Int                      // Guests present
    var culturalContext: String              // "Prepared after Friday prayer"
    var lessonLearned: String                // Reflection on cooking outcome
    var pairedSideDish: String               // "Yogurt with mint"
    var reheatSuitability: Bool              // Good reheating quality
    var storageDurationDays: Int             // Stored for how long
    var outcomeComment: String               // "Perfectly balanced acidity"
    var recordedBy: String                   // User or cook name
}

// MARK: - 3️⃣ HeirloomNoteEntry
// Keeps oral recipes, family memories, and ancestral notes
struct HeirloomNoteEntry: Identifiable, Codable {
    var id = UUID()
    var entryTitle: String                   // "Grandmother’s Dolma Wisdom"
    var elderName: String                    // Who passed the recipe
    var originVillage: String                // Where it came from
    var oralStory: String                    // The story or quote
    var familyGeneration: Int                // How many generations old
    var culturalMeaning: String              // "Dolma served to mark spring renewal"
    var dialectWordsUsed: [String]           // Local ingredient terms
    var symbolicIngredient: String           // "Vine Leaf for patience"
    var cookingToolMentioned: String         // "Copper pot", "Stone lid"
    var associatedCelebration: String        // "Nowruz", "Easter"
    var recipeDifferenceNote: String         // "Uses bulgur instead of rice"
    var historicalEra: String                // "Ottoman-era", "Post-migration"
    var emotionalTone: String                // "Nostalgic", "Joyful", "Solemn"
    var regionalVariantName: String          // "Hatay Dolma", "Beirut-style Dolma"
    var sharedByFamilyMember: String         // "Aunt Leyla"
    var transmissionMethod: String           // "Oral", "Written", "Apprenticeship"
    var preservationEffortNote: String       // How it’s being preserved
    var dateRecorded: Date                   // Date of documentation
    var editorNote: String                   // Any contextual clarification
}

// MARK: - 4️⃣ PreservationGuideEntry
// Tracks storage, preservation, and sustainability methods
struct PreservationGuideEntry: Identifiable, Codable {
    var id = UUID()
    var preservationMethod: String           // "Olive oil sealing", "Pickling"
    var storageContainerType: String         // "Glass jar", "Tin can"
    var sealQualityRating: Int               // 1–10
    var oliveOilLayerThicknessMM: Double     // For airtight sealing
    var ambientTemperatureC: Double          // Room or cellar temp
    var preservationDurationDays: Int        // How long it lasted
    var spoilageObserved: Bool               // If spoiled or not
    var spoilageNotes: String                // Description of spoilage
    var seasonalVersion: String              // "Winter Dolma", "Summer Dolma"
    var saltRatioPerLitre: Double            // Salt level in brine
    var acidRatioPerLitre: Double            // Vinegar or lemon
    var reuseOfOil: Bool                     // Whether reused
    var tasteChangeNote: String              // After storage
    var textureChangeNote: String            // After storage
    var sustainableStorageTip: String        // Eco-friendly advice
    var localContainerSource: String         // "Gaziantep Market", etc.
    var preservationDate: Date               // Recorded date
    var regionPracticed: String              // Area or culture
    var preservationSuccess: Bool            // Outcome
    var preservationComment: String          // Reflection
}
