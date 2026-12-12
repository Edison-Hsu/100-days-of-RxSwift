//
//  SampleNames.swift
//  Shared data for projects 13 and 14, the same names as the UIKit versions.
//

struct NameSection: Identifiable {
    let letter: String
    let names: [String]
    var id: String { letter }
}

let sampleNameSections: [NameSection] = [
    NameSection(letter: "B", names: [
        "Barbara Cole", "Barbara Cooper", "Barbara Diaz", "Barbara Edwards", "Barbara Garcia",
        "Barbara Gray", "Barbara Griffin", "Barbara Hill", "Barbara Howard", "Barbara Hughes",
    ]),
    NameSection(letter: "C", names: ["Carol Lopez", "Carol Lopez"]),
    NameSection(letter: "E", names: ["Elizabeth Jenkins", "Elizabeth Kelly"]),
    NameSection(letter: "H", names: ["Helen Anderson", "Helen Bailey", "Helen Cole", "Helen Cox"]),
    NameSection(letter: "J", names: ["James Anderson", "James Barnes", "James Bell"]),
    NameSection(letter: "K", names: ["Karen Green", "Karen Jenkins", "Karen Jones", "Karen Jordan"]),
    NameSection(letter: "L", names: ["Linda Taylor", "Linda Taylor", "Linda Torres", "Linda West", "Lisa Brooks"]),
    NameSection(letter: "M", names: ["Margaret Bell", "Margaret Coleman", "Margaret Cox", "Margaret Foster"]),
    NameSection(letter: "R", names: ["Robert Clark", "Robert Coleman", "Robert Cook", "Robert Cook"]),
    NameSection(letter: "S", names: ["Susan Fisher", "Susan Ford", "Susan Ford", "Susan Hernandez", "Susan Howard"]),
]
