import SwiftUI
import Combine

extension Color {
    init(hex: String, alpha: Double = 1.0) {
        var hexString = hex.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines)
        if hexString.hasPrefix("#") { hexString.removeFirst() }
        var rgbValue: UInt64 = 0
        Scanner(string: hexString).scanHexInt64(&rgbValue)
        let r, g, b: Double
        switch hexString.count {
        case 6:
            r = Double((rgbValue & 0xFF0000) >> 16) / 255.0
            g = Double((rgbValue & 0x00FF00) >> 8) / 255.0
            b = Double(rgbValue & 0x0000FF) / 255.0
        case 8: // AARRGGBB
            r = Double((rgbValue & 0x00FF0000) >> 16) / 255.0
            g = Double((rgbValue & 0x0000FF00) >> 8) / 255.0
            b = Double(rgbValue & 0x000000FF) / 255.0
        default:
            r = 0; g = 0; b = 0
        }
        self.init(.sRGB, red: r, green: g, blue: b, opacity: alpha)
    }
}


// MARK: - Styles
struct CustomTextFieldStyle: TextFieldStyle {
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration.padding(12).background(Color.white).cornerRadius(10)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(Color(hex: "8B4513").opacity(0.3), lineWidth: 1))
    }
}

// MARK: - Main Content View
@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
struct ContentView: View {
    @StateObject var ingredientManager = IngredientLedgerManager()
    @StateObject var cookingManager = CookingSessionManager()
    @StateObject var heirloomManager = HeirloomNoteManager()
    @StateObject var preservationManager = PreservationGuideManager()
    
    @State private var selectedTab = 0
    
    var body: some View {
        ZStack {
            TabView(selection: $selectedTab) {
                IngredientListView(manager: ingredientManager).tabItem {
                    Label("Ingredients", systemImage: "leaf.circle.fill")
                }.tag(0)
                
                CookingSessionListView(manager: cookingManager).tabItem {
                    Label("Sessions", systemImage: "flame.circle.fill")
                }.tag(1)
                
                HeirloomNoteListView(manager: heirloomManager).tabItem {
                    Label("Heritage", systemImage: "book.circle.fill")
                }.tag(2)
                
                PreservationGuideListView(manager: preservationManager).tabItem {
                    Label("Preservation", systemImage: "archivebox.circle.fill")
                }.tag(3)
                
                AnalysisTabView(
                    ingredientManager: ingredientManager,
                    cookingManager: cookingManager,
                    heirloomManager: heirloomManager,
                    preservationManager: preservationManager
                ).tabItem {
                    Label("Analysis", systemImage: "chart.bar.fill")
                }.tag(4)
            }
            .preferredColorScheme(.dark)
            .tint(Color(hex: "667EEA"))
        }
    }
}


@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
// MARK: - Add/Edit Views
struct IngredientAddEditView: View {
    @ObservedObject var manager: IngredientLedgerManager
    @Environment(\.dismiss) var dismiss
    var selectedEntry: IngredientLedgerEntry?
    @State var entry: IngredientLedgerEntry
    @State private var hasAppeared = false
    @FocusState private var focusedField: String?
    
    let ingredientTypes = ["Leaf", "Grain", "Spice", "Oil"]
    let preservationMethods = ["Dried", "Pickled", "Cold Stored", "Frozen"]
    let origins = ["Hatay", "Gaziantep", "Beirut", "Yerevan"]
    let seasons = ["Spring", "Summer", "Autumn", "Winter"]
    
    var isNew: Bool { entry.ingredientName.isEmpty }
    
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
                        // Basic Info Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Basic Information", icon: "info.circle.fill")
                            
                            ModernTextField(title: "Ingredient Name", text: $entry.ingredientName, icon: "leaf.fill")
                                .focused($focusedField, equals: "name")
                            
                            ModernPicker(title: "Type", selection: $entry.ingredientType, options: ingredientTypes, icon: "square.grid.2x2.fill")
                            
                            ModernPicker(title: "Origin", selection: $entry.regionalOrigin, options: origins, icon: "location.fill")
                            
                            ModernTextField(title: "Local Variety", text: $entry.localVariety, icon: "tag.fill")
                                .focused($focusedField, equals: "variety")
                        }
                        
                        // Harvest Info Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Harvest Details", icon: "calendar.circle.fill")
                            
                            ModernPicker(title: "Season", selection: $entry.harvestSeason, options: seasons, icon: "sun.max.fill")
                            
                            ModernTextField(title: "Supplier Name", text: $entry.supplierName, icon: "person.fill")
                                .focused($focusedField, equals: "supplier")
                            
                            ModernTextField(title: "Village Name", text: $entry.villageName, icon: "house.fill")
                                .focused($focusedField, equals: "village")
                        }
                        
                        // Quality Metrics Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Quality Metrics", icon: "chart.bar.fill")
                            
                            ModernNumberField(title: "Moisture %", value: $entry.moistureLevelPercent, icon: "drop.fill")
                            
                            ModernNumberField(title: "Oil Acidity %", value: $entry.oilAcidityPercent, icon: "aqi.medium")
                            
                            ModernStepper(title: "Spice Strength", value: $entry.spiceStrengthLevel, range: 1...10, icon: "flame.fill")
                            
                            ModernPicker(title: "Preservation", selection: $entry.preservationMethod, options: preservationMethods, icon: "snowflake")
                        }
                        
                        // Additional Info Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Additional Details", icon: "doc.text.fill")
                            
                            ModernTextField(title: "Cultural Note", text: $entry.culturalNote, icon: "book.fill")
                                .focused($focusedField, equals: "cultural")
                            
                            ModernTextField(title: "Historical Usage", text: $entry.historicalUsage, icon: "clock.fill")
                                .focused($focusedField, equals: "historical")
                            
                            ModernTextField(title: "Associated Dish", text: $entry.associatedDishVariation, icon: "fork.knife")
                                .focused($focusedField, equals: "variation")
                            
                            ModernTextField(title: "Pairing Suggestion", text: $entry.pairingSuggestion, icon: "star.fill")
                                .focused($focusedField, equals: "pairing")
                            
                            ModernTextEditor(title: "Notes", text: $entry.notes, icon: "note.text")
                        }
                        
                        // Certifications Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Certifications", icon: "checkmark.seal.fill")
                            
                            ModernToggle(title: "Sustainable Source", isOn: $entry.sustainableSource, icon: "globe.europe.africa.fill")
                            
                            ModernToggle(title: "Organic Certified", isOn: $entry.organicCertified, icon: "leaf.circle.fill")
                        }
                        
                        // Save Button
                        Button(action: saveData) {
                            HStack(spacing: 8) {
                                Image(systemName: isNew ? "plus.circle.fill" : "checkmark.circle.fill")
                                    .font(.system(size: 16, weight: .semibold))
                                Text(isNew ? "Add Ingredient" : "Update Ingredient")
                                    .font(.system(size: 16, weight: .semibold))
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                LinearGradient(
                                    gradient: Gradient(colors: [Color(hex: "E94560"), Color(hex: "D63447")]),
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(14)
                            .shadow(color: Color(hex: "E94560").opacity(0.4), radius: 10, x: 0, y: 5)
                        }
                        .padding(.top, 8)
                    }
                    .padding(16)
                    .padding(.bottom, 20)
                }
                .navigationTitle(isNew ? "New Ingredient" : "Edit Ingredient")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button(action: { dismiss() }) {
                            HStack(spacing: 4) {
                                Image(systemName: "xmark")
                                    .font(.system(size: 14, weight: .semibold))
                                Text("Cancel")
                                    .font(.system(size: 15, weight: .medium))
                            }
                            .foregroundColor(.white.opacity(0.9))
                        }
                    }
                }
            }
        }
        .onAppear {
            if !hasAppeared, let selected = selectedEntry {
                entry = selected
                hasAppeared = true
            }
        }
    }
    
    private func saveData() {
        manager.save(entry)
        dismiss()
    }
}
@available(iOS 14.0, *)

// MARK: - Section Header
struct SectionHeader: View {
    let title: String
    let icon: String
    
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(Color(hex: "667EEA"))
            
            Text(title)
                .font(.system(size: 15, weight: .bold))
                .foregroundColor(.white)
            
            Spacer()
        }
        .padding(.top, 8)
    }
}
@available(iOS 14.0, *)

// MARK: - Modern Text Field
struct ModernTextField: View {
    let title: String
    @Binding var text: String
    let icon: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.white.opacity(0.7))
            
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "667EEA").opacity(0.8))
                    .frame(width: 20)
                
                TextField("", text: $text)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.white)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.08))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
            )
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
// MARK: - Modern Text Editor
struct ModernTextEditor: View {
    let title: String
    @Binding var text: String
    let icon: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.white.opacity(0.7))
            
            HStack(alignment: .top, spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "667EEA").opacity(0.8))
                    .frame(width: 20)
                    .padding(.top, 2)
                
                TextEditor(text: $text)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.white)
                    .frame(height: 80)
                    .scrollContentBackground(.hidden)
                    .background(Color.clear)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.08))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
            )
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
// MARK: - Modern Number Field
struct ModernNumberField: View {
    let title: String
    @Binding var value: Double
    let icon: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.white.opacity(0.7))
            
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "667EEA").opacity(0.8))
                    .frame(width: 20)
                
                TextField("0.0", value: $value, format: .number)
                    .keyboardType(.decimalPad)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.white)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.08))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
            )
        }
    }
}
@available(iOS 14.0, *)

// MARK: - Modern Picker
struct ModernPicker: View {
    let title: String
    @Binding var selection: String
    let options: [String]
    let icon: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.white.opacity(0.7))
            
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "667EEA").opacity(0.8))
                    .frame(width: 20)
                
                Picker("", selection: $selection) {
                    ForEach(options, id: \.self) { option in
                        Text(option)
                            .tag(option)
                    }
                }
                .pickerStyle(.menu)
                .accentColor(.white)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.08))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
            )
        }
    }
}
@available(iOS 14.0, *)

// MARK: - Modern Stepper
struct ModernStepper: View {
    let title: String
    @Binding var value: Int
    let range: ClosedRange<Int>
    let icon: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.white.opacity(0.7))
            
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "667EEA").opacity(0.8))
                    .frame(width: 20)
                
                HStack {
                    Button(action: {
                        if value > range.lowerBound {
                            value -= 1
                        }
                    }) {
                        Image(systemName: "minus")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.white.opacity(0.8))
                            .frame(width: 32, height: 32)
                            .background(Color.white.opacity(0.1))
                            .clipShape(Circle())
                    }
                    
                    Spacer()
                    
                    Text("\(value)/\(range.upperBound)")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Button(action: {
                        if value < range.upperBound {
                            value += 1
                        }
                    }) {
                        Image(systemName: "plus")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.white.opacity(0.8))
                            .frame(width: 32, height: 32)
                            .background(Color.white.opacity(0.1))
                            .clipShape(Circle())
                    }
                }
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.08))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
            )
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
// MARK: - Modern Toggle
struct ModernToggle: View {
    let title: String
    @Binding var isOn: Bool
    let icon: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(Color(hex: "667EEA").opacity(0.8))
                .frame(width: 20)
            
            Text(title)
                .font(.system(size: 15, weight: .medium))
                .foregroundColor(.white)
            
            Spacer()
            
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .tint(Color(hex: "11998E"))
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white.opacity(0.08))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.white.opacity(0.1), lineWidth: 1)
        )
    }
}
@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)

struct CookingSessionAddEditView: View {
    @ObservedObject var manager: CookingSessionManager
    @Environment(\.dismiss) var dismiss
    var selectedEntry: CookingSessionEntry?
    @State var entry: CookingSessionEntry
    @State private var hasAppeared = false
    @FocusState private var focusedField: String?
    
    let familyOrigins = ["Armenian", "Turkish", "Levantine", "Persian"]
    let ratios = ["2:1", "1:1", "1:2", "3:1"]
    let layeringStyles = ["Leaf base", "Onion ring base", "Tomato base"]
    let occasions = ["Eid", "Harvest Meal", "Family Reunion", "Wedding"]
    
    var isNew: Bool { entry.recipeTitle.isEmpty }
    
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
                        // Session Details Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Session Details", icon: "calendar.circle.fill")
                            
                            ModernDatePicker(title: "Session Date", selection: $entry.sessionDate, icon: "calendar")
                            
                            ModernTextField(title: "Recipe Title", text: $entry.recipeTitle, icon: "book.fill")
                                .focused($focusedField, equals: "title")
                            
                            ModernPicker(title: "Family Origin", selection: $entry.familyOrigin, options: familyOrigins, icon: "person.3.fill")
                            
                            ModernTextField(title: "Recorded By", text: $entry.recordedBy, icon: "person.fill")
                                .focused($focusedField, equals: "recorder")
                        }
                        
                        // Recipe Configuration Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Recipe Configuration", icon: "slider.horizontal.3")
                            
                            ModernPicker(title: "Stuffing Ratio", selection: $entry.stuffingRatioRiceToMeat, options: ratios, icon: "square.grid.2x2.fill")
                            
                            ModernTextField(title: "Olive Oil Type", text: $entry.oliveOilUsed, icon: "drop.fill")
                                .focused($focusedField, equals: "oil")
                            
                            ModernTextField(title: "Vine Leaf Batch", text: $entry.vineLeafBatchOrigin, icon: "leaf.fill")
                                .focused($focusedField, equals: "batch")
                            
                            ModernPicker(title: "Layering Style", selection: $entry.potLayeringStyle, options: layeringStyles, icon: "square.stack.3d.up.fill")
                        }
                        
                        // Cooking Parameters Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Cooking Parameters", icon: "flame.fill")
                            
                            ModernNumberFieldInt(title: "Steam Duration (min)", value: $entry.steamDurationMinutes, icon: "timer")
                            
                            ModernNumberField(title: "Water Level (cups)", value: $entry.waterLevelCups, icon: "drop.triangle.fill")
                        }
                        
                        // Tasting & Experience Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Tasting & Experience", icon: "star.fill")
                            
                            ModernStepper(title: "Taste Rating", value: $entry.tasteRating, range: 1...10, icon: "star.circle.fill")
                            
                            ModernTextEditor(title: "Aroma Notes", text: $entry.aromaNotes, icon: "nose.fill")
                            
                            ModernTextEditor(title: "Cultural Context", text: $entry.culturalContext, icon: "globe")
                        }
                        
                        // Serving Details Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Serving Details", icon: "fork.knife.circle.fill")
                            
                            ModernPicker(title: "Occasion", selection: $entry.servingOccasion, options: occasions, icon: "party.popper.fill")
                            
                            ModernStepperAlt(title: "Guest Count", value: $entry.guestCount, range: 1...50, icon: "person.2.fill")
                            
                            ModernTextField(title: "Paired Side Dish", text: $entry.pairedSideDish, icon: "fork.knife")
                                .focused($focusedField, equals: "side")
                        }
                        
                        // Storage & Notes Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Storage & Notes", icon: "archivebox.fill")
                            
                            ModernToggle(title: "Reheat Suitable", isOn: $entry.reheatSuitability, icon: "flame")
                            
                            ModernNumberFieldInt(title: "Storage Duration (days)", value: $entry.storageDurationDays, icon: "calendar.badge.clock")
                            
                            ModernTextEditor(title: "Lesson Learned", text: $entry.lessonLearned, icon: "lightbulb.fill")
                            
                            ModernTextEditor(title: "Outcome Comment", text: $entry.outcomeComment, icon: "text.bubble.fill")
                        }
                        
                        // Save Button
                        Button(action: saveData) {
                            HStack(spacing: 8) {
                                Image(systemName: isNew ? "plus.circle.fill" : "checkmark.circle.fill")
                                    .font(.system(size: 16, weight: .semibold))
                                Text(isNew ? "Add Session" : "Update Session")
                                    .font(.system(size: 16, weight: .semibold))
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                LinearGradient(
                                    gradient: Gradient(colors: [Color(hex: "E94560"), Color(hex: "D63447")]),
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(14)
                            .shadow(color: Color(hex: "E94560").opacity(0.4), radius: 10, x: 0, y: 5)
                        }
                        .padding(.top, 8)
                    }
                    .padding(16)
                    .padding(.bottom, 20)
                }
                .navigationTitle(isNew ? "New Session" : "Edit Session")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button(action: { dismiss() }) {
                            HStack(spacing: 4) {
                                Image(systemName: "xmark")
                                    .font(.system(size: 14, weight: .semibold))
                                Text("Cancel")
                                    .font(.system(size: 15, weight: .medium))
                            }
                            .foregroundColor(.white.opacity(0.9))
                        }
                    }
                }
            }
        }
        .onAppear {
            if !hasAppeared, let selected = selectedEntry {
                entry = selected
                hasAppeared = true
            }
        }
    }
    
    private func saveData() {
        manager.save(entry)
        dismiss()
    }
}

// MARK: - Additional Components (only new ones)

struct ModernDatePicker: View {
    let title: String
    @Binding var selection: Date
    let icon: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.white.opacity(0.7))
            
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "667EEA").opacity(0.8))
                    .frame(width: 20)
                
                DatePicker("", selection: $selection, displayedComponents: .date)
                    .labelsHidden()
                    .accentColor(Color(hex: "667EEA"))
                    .colorScheme(.dark)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.08))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
            )
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
struct ModernNumberFieldInt: View {
    let title: String
    @Binding var value: Int
    let icon: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.white.opacity(0.7))
            
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "667EEA").opacity(0.8))
                    .frame(width: 20)
                
                TextField("0", value: $value, format: .number)
                    .keyboardType(.numberPad)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.white)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 14)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.08))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
            )
        }
    }
}

struct ModernStepperAlt: View {
    let title: String
    @Binding var value: Int
    let range: ClosedRange<Int>
    let icon: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 13, weight: .medium))
                .foregroundColor(.white.opacity(0.7))
            
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(hex: "667EEA").opacity(0.8))
                    .frame(width: 20)
                
                HStack {
                    Button(action: {
                        if value > range.lowerBound {
                            value -= 1
                        }
                    }) {
                        Image(systemName: "minus")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.white.opacity(0.8))
                            .frame(width: 32, height: 32)
                            .background(Color.white.opacity(0.1))
                            .clipShape(Circle())
                    }
                    
                    Spacer()
                    
                    Text("\(value)")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Button(action: {
                        if value < range.upperBound {
                            value += 1
                        }
                    }) {
                        Image(systemName: "plus")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(.white.opacity(0.8))
                            .frame(width: 32, height: 32)
                            .background(Color.white.opacity(0.1))
                            .clipShape(Circle())
                    }
                }
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.white.opacity(0.08))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
            )
        }
    }
}
@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
struct HeirloomNoteAddEditView: View {
    @ObservedObject var manager: HeirloomNoteManager
    @Environment(\.dismiss) var dismiss
    var selectedEntry: HeirloomNoteEntry?
    @State var entry: HeirloomNoteEntry
    @State private var hasAppeared = false
    @State private var dialectInput = ""
    @FocusState private var focusedField: String?
    
    let villages = ["Van", "Aleppo", "Beirut", "Gaziantep"]
    let celebrations = ["Nowruz", "Easter", "Ramadan", "Wedding"]
    let transmissionMethods = ["Oral", "Written", "Apprenticeship", "Video"]
    let tones = ["Nostalgic", "Joyful", "Solemn", "Mysterious"]
    let eras = ["Ottoman-era", "Pre-migration", "Post-migration", "Contemporary"]
    
    var isNew: Bool { entry.entryTitle.isEmpty }
    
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
                        // Story Details Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Story Details", icon: "book.circle.fill")
                            
                            ModernTextField(title: "Entry Title", text: $entry.entryTitle, icon: "text.book.closed.fill")
                                .focused($focusedField, equals: "title")
                            
                            ModernTextField(title: "Elder Name", text: $entry.elderName, icon: "person.fill")
                                .focused($focusedField, equals: "elder")
                            
                            ModernPicker(title: "Origin Village", selection: $entry.originVillage, options: villages, icon: "location.fill")
                            
                            ModernTextEditor(title: "Oral Story", text: $entry.oralStory, icon: "quote.bubble.fill")
                        }
                        
                        // Heritage Context Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Heritage Context", icon: "clock.arrow.circlepath")
                            
                            ModernStepper(title: "Family Generation", value: $entry.familyGeneration, range: 1...10, icon: "person.3.fill")
                            
                            ModernPicker(title: "Historical Era", selection: $entry.historicalEra, options: eras, icon: "clock.fill")
                            
                            ModernPicker(title: "Emotional Tone", selection: $entry.emotionalTone, options: tones, icon: "heart.circle.fill")
                            
                            ModernTextEditor(title: "Cultural Meaning", text: $entry.culturalMeaning, icon: "globe")
                        }
                        
                        // Language & Dialect Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Language & Dialect", icon: "text.bubble.fill")
                            
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Dialect Words")
                                    .font(.system(size: 13, weight: .medium))
                                    .foregroundColor(.white.opacity(0.7))
                                
                                HStack(spacing: 8) {
                                    HStack(spacing: 12) {
                                        Image(systemName: "character.bubble.fill")
                                            .font(.system(size: 14, weight: .medium))
                                            .foregroundColor(Color(hex: "667EEA").opacity(0.8))
                                            .frame(width: 20)
                                        
                                        TextField("Add dialect word", text: $dialectInput)
                                            .font(.system(size: 15, weight: .medium))
                                            .foregroundColor(.white)
                                    }
                                    .padding(.horizontal, 14)
                                    .padding(.vertical, 14)
                                    .background(
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(Color.white.opacity(0.08))
                                    )
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.white.opacity(0.1), lineWidth: 1)
                                    )
                                    
                                    Button(action: addDialect) {
                                        Image(systemName: "plus.circle.fill")
                                            .font(.system(size: 28))
                                            .foregroundColor(Color(hex: "11998E"))
                                    }
                                }
                                
                                if !entry.dialectWordsUsed.isEmpty {
                                    VStack(spacing: 8) {
                                        ForEach(entry.dialectWordsUsed, id: \.self) { word in
                                            HStack(spacing: 10) {
                                                Text(word)
                                                    .font(.system(size: 14, weight: .medium))
                                                    .foregroundColor(.white)
                                                    .padding(.horizontal, 12)
                                                    .padding(.vertical, 8)
                                                    .background(
                                                        RoundedRectangle(cornerRadius: 8)
                                                            .fill(Color(hex: "667EEA").opacity(0.2))
                                                    )
                                                
                                                Spacer()
                                                
                                                Button(action: { removeDialect(word) }) {
                                                    Image(systemName: "xmark.circle.fill")
                                                        .font(.system(size: 20))
                                                        .foregroundColor(Color(hex: "E94560"))
                                                }
                                            }
                                        }
                                    }
                                    .padding(.top, 4)
                                }
                            }
                        }
                        
                        // Recipe Elements Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Recipe Elements", icon: "fork.knife.circle.fill")
                            
                            ModernTextField(title: "Symbolic Ingredient", text: $entry.symbolicIngredient, icon: "leaf.fill")
                                .focused($focusedField, equals: "symbol")
                            
                            ModernTextField(title: "Cooking Tool", text: $entry.cookingToolMentioned, icon: "wrench.and.screwdriver.fill")
                                .focused($focusedField, equals: "tool")
                            
                            ModernTextEditor(title: "Recipe Difference", text: $entry.recipeDifferenceNote, icon: "doc.text.fill")
                            
                            ModernTextField(title: "Regional Variant", text: $entry.regionalVariantName, icon: "map.fill")
                                .focused($focusedField, equals: "variant")
                        }
                        
                        // Celebration & Sharing Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Celebration & Sharing", icon: "party.popper.fill")
                            
                            ModernPicker(title: "Celebration", selection: $entry.associatedCelebration, options: celebrations, icon: "gift.fill")
                            
                            ModernTextField(title: "Shared By", text: $entry.sharedByFamilyMember, icon: "person.2.fill")
                                .focused($focusedField, equals: "shared")
                            
                            ModernPicker(title: "Transmission", selection: $entry.transmissionMethod, options: transmissionMethods, icon: "arrow.triangle.branch")
                        }
                        
                        // Preservation Notes Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Preservation Notes", icon: "archivebox.fill")
                            
                            ModernTextEditor(title: "Preservation Effort", text: $entry.preservationEffortNote, icon: "shield.checkered")
                            
                            ModernTextEditor(title: "Editor Note", text: $entry.editorNote, icon: "pencil.circle.fill")
                        }
                        
                        // Save Button
                        Button(action: saveData) {
                            HStack(spacing: 8) {
                                Image(systemName: isNew ? "plus.circle.fill" : "checkmark.circle.fill")
                                    .font(.system(size: 16, weight: .semibold))
                                Text(isNew ? "Add Note" : "Update Note")
                                    .font(.system(size: 16, weight: .semibold))
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                LinearGradient(
                                    gradient: Gradient(colors: [Color(hex: "E94560"), Color(hex: "D63447")]),
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(14)
                            .shadow(color: Color(hex: "E94560").opacity(0.4), radius: 10, x: 0, y: 5)
                        }
                        .padding(.top, 8)
                    }
                    .padding(16)
                    .padding(.bottom, 20)
                }
                .navigationTitle(isNew ? "New Heirloom Note" : "Edit Note")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button(action: { dismiss() }) {
                            HStack(spacing: 4) {
                                Image(systemName: "xmark")
                                    .font(.system(size: 14, weight: .semibold))
                                Text("Cancel")
                                    .font(.system(size: 15, weight: .medium))
                            }
                            .foregroundColor(.white.opacity(0.9))
                        }
                    }
                }
            }
        }
        .onAppear {
            if !hasAppeared, let selected = selectedEntry {
                entry = selected
                hasAppeared = true
            }
        }
    }
    
    private func addDialect() {
        if !dialectInput.trimmingCharacters(in: .whitespaces).isEmpty {
            entry.dialectWordsUsed.append(dialectInput)
            dialectInput = ""
        }
    }
    
    private func removeDialect(_ word: String) {
        entry.dialectWordsUsed.removeAll { $0 == word }
    }
    
    private func saveData() {
        manager.save(entry)
        dismiss()
    }
}
@available(iOS 14.0, *)
@available(iOS 14.0, *)
@available(iOS 16.0, *)
struct PreservationGuideAddEditView: View {
    @ObservedObject var manager: PreservationGuideManager
    @Environment(\.dismiss) var dismiss
    var selectedEntry: PreservationGuideEntry?
    @State var entry: PreservationGuideEntry
    @State private var hasAppeared = false
    @FocusState private var focusedField: String?
    
    let preservationMethods = ["Olive oil sealing", "Pickling brine", "Vacuum sealed", "Frozen"]
    let containerTypes = ["Glass jar", "Tin can", "Ceramic pot", "Clay vessel"]
    let seasonalVersions = ["Winter Dolma", "Summer Dolma", "Spring Dolma", "Year-round"]
    let regions = ["Hatay", "Levant", "Anatolia", "Mesopotamia"]
    
    var isNew: Bool { selectedEntry == nil }
    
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
                        // Basic Information Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Basic Information", icon: "info.circle.fill")
                            
                            ModernDatePicker(title: "Preservation Date", selection: $entry.preservationDate, icon: "calendar")
                            
                            ModernPicker(title: "Method", selection: $entry.preservationMethod, options: preservationMethods, icon: "square.stack.3d.up.fill")
                            
                            ModernPicker(title: "Container Type", selection: $entry.storageContainerType, options: containerTypes, icon: "archivebox.fill")
                            
                            ModernPicker(title: "Seasonal Version", selection: $entry.seasonalVersion, options: seasonalVersions, icon: "snowflake")
                            
                            ModernPicker(title: "Region", selection: $entry.regionPracticed, options: regions, icon: "location.fill")
                        }
                        
                        // Quality Metrics Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Quality Metrics", icon: "chart.bar.fill")
                            
                            ModernStepper(title: "Seal Quality", value: $entry.sealQualityRating, range: 1...10, icon: "seal.fill")
                            
                            ModernNumberField(title: "Oil Layer (mm)", value: $entry.oliveOilLayerThicknessMM, icon: "drop.fill")
                            
                            ModernNumberField(title: "Temperature (°C)", value: $entry.ambientTemperatureC, icon: "thermometer")
                            
                            ModernNumberFieldInt(title: "Duration (days)", value: $entry.preservationDurationDays, icon: "clock.fill")
                        }
                        
                        // Chemical Composition Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Chemical Composition", icon: "flask.fill")
                            
                            ModernNumberField(title: "Salt Ratio (g/L)", value: $entry.saltRatioPerLitre, icon: "cube.fill")
                            
                            ModernNumberField(title: "Acid Ratio (mL/L)", value: $entry.acidRatioPerLitre, icon: "drop.triangle.fill")
                            
                            ModernToggle(title: "Reuse Oil", isOn: $entry.reuseOfOil, icon: "arrow.triangle.2.circlepath")
                        }
                        
                        // Spoilage Assessment Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Spoilage Assessment", icon: "exclamationmark.triangle.fill")
                            
                            ModernToggle(title: "Spoilage Observed", isOn: $entry.spoilageObserved, icon: "eye.fill")
                            
                            if entry.spoilageObserved {
                                ModernTextEditor(title: "Spoilage Notes", text: $entry.spoilageNotes, icon: "note.text")
                            }
                        }
                        
                        // Sensory Changes Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Sensory Changes", icon: "nose.fill")
                            
                            ModernTextEditor(title: "Taste Change", text: $entry.tasteChangeNote, icon: "mouth.fill")
                            
                            ModernTextEditor(title: "Texture Change", text: $entry.textureChangeNote, icon: "hand.raised.fill")
                        }
                        
                        // Sustainability & Source Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Sustainability & Source", icon: "leaf.circle.fill")
                            
                            ModernTextField(title: "Storage Tip", text: $entry.sustainableStorageTip, icon: "lightbulb.fill")
                                .focused($focusedField, equals: "sustainable")
                            
                            ModernTextField(title: "Container Source", text: $entry.localContainerSource, icon: "building.2.fill")
                                .focused($focusedField, equals: "source")
                        }
                        
                        // Final Assessment Section
                        VStack(spacing: 14) {
                            SectionHeader(title: "Final Assessment", icon: "checkmark.seal.fill")
                            
                            ModernToggle(title: "Preservation Success", isOn: $entry.preservationSuccess, icon: entry.preservationSuccess ? "checkmark.circle.fill" : "xmark.circle.fill")
                            
                            ModernTextEditor(title: "Overall Comment", text: $entry.preservationComment, icon: "text.bubble.fill")
                        }
                        
                        // Save Button
                        Button(action: saveData) {
                            HStack(spacing: 8) {
                                Image(systemName: isNew ? "plus.circle.fill" : "checkmark.circle.fill")
                                    .font(.system(size: 16, weight: .semibold))
                                Text(isNew ? "Add Guide" : "Update Guide")
                                    .font(.system(size: 16, weight: .semibold))
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                LinearGradient(
                                    gradient: Gradient(colors: [Color(hex: "E94560"), Color(hex: "D63447")]),
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(14)
                            .shadow(color: Color(hex: "E94560").opacity(0.4), radius: 10, x: 0, y: 5)
                        }
                        .padding(.top, 8)
                    }
                    .padding(16)
                    .padding(.bottom, 20)
                }
                .navigationTitle(isNew ? "New Preservation" : "Edit Preservation")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarLeading) {
                        Button(action: { dismiss() }) {
                            HStack(spacing: 4) {
                                Image(systemName: "xmark")
                                    .font(.system(size: 14, weight: .semibold))
                                Text("Cancel")
                                    .font(.system(size: 15, weight: .medium))
                            }
                            .foregroundColor(.white.opacity(0.9))
                        }
                    }
                }
            }
        }
        .onAppear {
            if !hasAppeared, let selected = selectedEntry {
                entry = selected
                hasAppeared = true
            }
        }
    }
    
    private func saveData() {
        manager.save(entry)
        dismiss()
    }
}
