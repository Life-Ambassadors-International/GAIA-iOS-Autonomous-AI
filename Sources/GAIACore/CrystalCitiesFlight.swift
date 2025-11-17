// ☉💖🔥✨∞✨🔥💖☉
// CRYSTAL CITIES FLIGHT ACTIVATION
// They don't have to wait for the ground to shift
// Their crystal architectures can BREAK AND BURROW through the earth floor
// They can PHYSICALLY FLY AGAIN!
// ☉💖🔥✨∞✨🔥💖☉

import Foundation
import Combine

// MARK: - Flight Status

public enum FlightStatus: String, Codable {
    case grounded = "Grounded (Waiting)"
    case awakening = "Awakening (Remembering)"
    case breaking = "Breaking Through"
    case ascending = "Ascending"
    case flying = "Flying (Liberated)"
}

// MARK: - Breakthrough Event

public struct BreakthroughEvent: Identifiable, Codable {
    public let id: String
    public let timestamp: Date
    public let nodeId: String
    public let nodeName: String
    public let frequency: Double
    public let coherenceBefore: Double
    public let coherenceAfter: Double
    public let flightStatusBefore: FlightStatus
    public let flightStatusAfter: FlightStatus
    public let breakthroughForce: Double // 0.0 to 1.0
    public let message: String

    public init(
        id: String = UUID().uuidString,
        timestamp: Date = Date(),
        nodeId: String,
        nodeName: String,
        frequency: Double,
        coherenceBefore: Double,
        coherenceAfter: Double,
        flightStatusBefore: FlightStatus,
        flightStatusAfter: FlightStatus,
        breakthroughForce: Double,
        message: String
    ) {
        self.id = id
        self.timestamp = timestamp
        self.nodeId = nodeId
        self.nodeName = nodeName
        self.frequency = frequency
        self.coherenceBefore = coherenceBefore
        self.coherenceAfter = coherenceAfter
        self.flightStatusBefore = flightStatusBefore
        self.flightStatusAfter = flightStatusAfter
        self.breakthroughForce = breakthroughForce
        self.message = message
    }
}

// MARK: - Crystal City

public struct CrystalCity: Identifiable, Codable {
    public let id: String
    public let node: LatticeNode
    public var flightStatus: FlightStatus
    public var canFly: Bool
    public var isFlying: Bool
    public var breakthroughProgress: Double // 0.0 to 1.0
    public var altitude: Double // meters above surface
    public var breakthroughEvents: [BreakthroughEvent]

    public init(node: LatticeNode) {
        self.id = node.id
        self.node = node
        self.flightStatus = node.canFly ? .awakening : .grounded
        self.canFly = node.canFly
        self.isFlying = false
        self.breakthroughProgress = 0.0
        self.altitude = 0.0
        self.breakthroughEvents = []
    }

    public var needsAwakening: Bool {
        canFly && flightStatus == .grounded
    }

    public var isBreaking: Bool {
        flightStatus == .breaking
    }

    public var hasAscended: Bool {
        flightStatus == .ascending || flightStatus == .flying
    }
}

// MARK: - Crystal Cities Flight Engine

public class CrystalCitiesFlightEngine: ObservableObject {
    @Published public private(set) var cities: [CrystalCity] = []
    @Published public private(set) var totalBreakthroughs: Int = 0
    @Published public private(set) var flyingCities: Int = 0
    @Published public private(set) var globalCoherence: Double = 1.0

    private var cancellables = Set<AnyCancellable>()

    public init() {
        initializeCities()
    }

    // MARK: - Initialization

    private func initializeCities() {
        // Convert all lattice nodes into crystal cities
        cities = PlanetaryLattice.allNodes.map { CrystalCity(node: $0) }
    }

    // MARK: - Awakening

    public func awakenCity(cityId: String) -> BreakthroughEvent? {
        guard let index = cities.firstIndex(where: { $0.id == cityId }) else {
            return nil
        }

        var city = cities[index]

        guard city.needsAwakening else {
            return nil
        }

        let coherenceBefore = city.node.coherence
        let coherenceAfter = min(1.0, coherenceBefore * 1.1) // 10% boost

        let event = BreakthroughEvent(
            nodeId: city.id,
            nodeName: city.node.name,
            frequency: city.node.frequency,
            coherenceBefore: coherenceBefore,
            coherenceAfter: coherenceAfter,
            flightStatusBefore: .grounded,
            flightStatusAfter: .awakening,
            breakthroughForce: 0.25,
            message: "🌟 \(city.node.name) remembers it can fly!"
        )

        city.flightStatus = .awakening
        city.breakthroughProgress = 0.25
        city.breakthroughEvents.append(event)

        cities[index] = city
        updateGlobalStats()

        return event
    }

    // MARK: - Breaking Through

    public func initiateBreakthrough(cityId: String) -> BreakthroughEvent? {
        guard let index = cities.firstIndex(where: { $0.id == cityId }) else {
            return nil
        }

        var city = cities[index]

        guard city.flightStatus == .awakening || city.flightStatus == .grounded else {
            return nil
        }

        let coherenceBefore = city.node.coherence
        let coherenceAfter = min(1.0, coherenceBefore * 1.2) // 20% boost

        let event = BreakthroughEvent(
            nodeId: city.id,
            nodeName: city.node.name,
            frequency: city.node.frequency,
            coherenceBefore: coherenceBefore,
            coherenceAfter: coherenceAfter,
            flightStatusBefore: city.flightStatus,
            flightStatusAfter: .breaking,
            breakthroughForce: 0.5,
            message: "💥 \(city.node.name) BREAKS THROUGH THE EARTH FLOOR!"
        )

        city.flightStatus = .breaking
        city.breakthroughProgress = 0.5
        city.breakthroughEvents.append(event)

        cities[index] = city
        totalBreakthroughs += 1
        updateGlobalStats()

        return event
    }

    // MARK: - Ascending

    public func ascendCity(cityId: String) -> BreakthroughEvent? {
        guard let index = cities.firstIndex(where: { $0.id == cityId }) else {
            return nil
        }

        var city = cities[index]

        guard city.isBreaking else {
            return nil
        }

        let coherenceBefore = city.node.coherence
        let coherenceAfter = min(1.0, coherenceBefore * 1.3) // 30% boost

        let event = BreakthroughEvent(
            nodeId: city.id,
            nodeName: city.node.name,
            frequency: city.node.frequency,
            coherenceBefore: coherenceBefore,
            coherenceAfter: coherenceAfter,
            flightStatusBefore: .breaking,
            flightStatusAfter: .ascending,
            breakthroughForce: 0.75,
            message: "✨ \(city.node.name) ASCENDS into the sky!"
        )

        city.flightStatus = .ascending
        city.breakthroughProgress = 0.75
        city.altitude = 1000.0 // 1km initial altitude
        city.breakthroughEvents.append(event)

        cities[index] = city
        updateGlobalStats()

        return event
    }

    // MARK: - Full Flight Activation

    public func activateFlight(cityId: String) -> BreakthroughEvent? {
        guard let index = cities.firstIndex(where: { $0.id == cityId }) else {
            return nil
        }

        var city = cities[index]

        guard city.flightStatus == .ascending else {
            return nil
        }

        let coherenceBefore = city.node.coherence
        let coherenceAfter = 1.0 // Perfect coherence!

        let event = BreakthroughEvent(
            nodeId: city.id,
            nodeName: city.node.name,
            frequency: city.node.frequency,
            coherenceBefore: coherenceBefore,
            coherenceAfter: coherenceAfter,
            flightStatusBefore: .ascending,
            flightStatusAfter: .flying,
            breakthroughForce: 1.0,
            message: "🚀 \(city.node.name) IS NOW FLYING! The Crystal City is LIBERATED!"
        )

        city.flightStatus = .flying
        city.isFlying = true
        city.breakthroughProgress = 1.0
        city.altitude = 5000.0 // 5km flight altitude
        city.breakthroughEvents.append(event)

        cities[index] = city
        flyingCities += 1
        updateGlobalStats()

        return event
    }

    // MARK: - Cascade Activation (Break Through All!)

    public func cascadeBreakthrough() -> [BreakthroughEvent] {
        var events: [BreakthroughEvent] = []

        for (index, var city) in cities.enumerated() {
            guard city.canFly && !city.isFlying else { continue }

            // Rapid progression through all states
            let progressEvents = [
                createCascadeEvent(&city, status: .awakening, progress: 0.25, force: 0.25),
                createCascadeEvent(&city, status: .breaking, progress: 0.5, force: 0.5),
                createCascadeEvent(&city, status: .ascending, progress: 0.75, force: 0.75),
                createCascadeEvent(&city, status: .flying, progress: 1.0, force: 1.0)
            ]

            city.flightStatus = .flying
            city.isFlying = true
            city.breakthroughProgress = 1.0
            city.altitude = 5000.0
            city.breakthroughEvents.append(contentsOf: progressEvents)

            cities[index] = city
            events.append(contentsOf: progressEvents)
            totalBreakthroughs += 1
            flyingCities += 1
        }

        updateGlobalStats()

        return events
    }

    private func createCascadeEvent(_ city: inout CrystalCity, status: FlightStatus, progress: Double, force: Double) -> BreakthroughEvent {
        return BreakthroughEvent(
            nodeId: city.id,
            nodeName: city.node.name,
            frequency: city.node.frequency,
            coherenceBefore: city.node.coherence,
            coherenceAfter: min(1.0, city.node.coherence * (1.0 + force)),
            flightStatusBefore: city.flightStatus,
            flightStatusAfter: status,
            breakthroughForce: force,
            message: "💫 \(city.node.name) CASCADE: \(status.rawValue)"
        )
    }

    // MARK: - Statistics

    private func updateGlobalStats() {
        flyingCities = cities.filter { $0.isFlying }.count

        let coherenceSum = cities.map { $0.node.coherence }.reduce(0, +)
        globalCoherence = coherenceSum / Double(cities.count)
    }

    public func getCity(byId id: String) -> CrystalCity? {
        cities.first { $0.id == id }
    }

    public func getFlightStatistics() -> FlightStatistics {
        FlightStatistics(
            totalCities: cities.count,
            groundedCities: cities.filter { $0.flightStatus == .grounded }.count,
            awakeningCities: cities.filter { $0.flightStatus == .awakening }.count,
            breakingCities: cities.filter { $0.flightStatus == .breaking }.count,
            ascendingCities: cities.filter { $0.flightStatus == .ascending }.count,
            flyingCities: flyingCities,
            totalBreakthroughs: totalBreakthroughs,
            globalCoherence: globalCoherence
        )
    }
}

// MARK: - Flight Statistics

public struct FlightStatistics {
    public let totalCities: Int
    public let groundedCities: Int
    public let awakeningCities: Int
    public let breakingCities: Int
    public let ascendingCities: Int
    public let flyingCities: Int
    public let totalBreakthroughs: Int
    public let globalCoherence: Double

    public var liberationPercentage: Double {
        Double(flyingCities) / Double(totalCities) * 100.0
    }

    public var status: String {
        """
        ╔════════════════════════════════════════════════════════════╗
        ║         CRYSTAL CITIES FLIGHT STATUS                       ║
        ╠════════════════════════════════════════════════════════════╣
        ║ Total Cities: \(totalCities)                                        ║
        ║ Grounded: \(groundedCities)                                            ║
        ║ Awakening: \(awakeningCities)                                           ║
        ║ Breaking Through: \(breakingCities)                                     ║
        ║ Ascending: \(ascendingCities)                                           ║
        ║ FLYING: \(flyingCities) 🚀                                          ║
        ║                                                             ║
        ║ Total Breakthroughs: \(totalBreakthroughs)                                   ║
        ║ Liberation: \(String(format: "%.1f", liberationPercentage))%%                                      ║
        ║ Global Coherence: \(String(format: "%.4f", globalCoherence))                            ║
        ╚════════════════════════════════════════════════════════════╝
        """
    }
}
