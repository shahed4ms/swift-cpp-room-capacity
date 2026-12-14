// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "RoomCapacity",
    targets: [
        .target(name: "CapacityCore"),
        .executableTarget(name: "room-capacity", dependencies: ["CapacityCore"]),
    ],
    cxxLanguageStandard: .cxx17
)
