import Foundation

public struct OnPlacesPromptParams: Decodable {
    public let selectedPlaces: Int
    public let minPlaces: Int
    public let maxPlaces: Int
    public let objectToSelect: SeatsioObject
}

public struct OnPlacesWithTicketTypesPromptParams: Decodable {
    public let ticketTypes: [TicketType]
    public let selectedPlacesByTicketType: [String: Int]
    public let minPlaces: Int
    public let maxPlaces: Int
    public let objectsToSelect: [SeatsioObject]
}

public struct OnTicketTypePromptParams: Decodable {
    public let ticketTypes: [TicketType]
    public let objectToSelect: SeatsioObject
}
