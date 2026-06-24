import Foundation

public struct OnPlacesPromptParams: Decodable {
    public var selectedPlaces: Int
    public var minPlaces: Int
    public var maxPlaces: Int
    public var objectToSelect: SeatsioObject
}

public struct OnPlacesWithTicketTypesPromptParams: Decodable {
    public var ticketTypes: [TicketType]
    public var selectedPlacesByTicketType: [String: Int]
    public var minPlaces: Int
    public var maxPlaces: Int
    public var objectsToSelect: [SeatsioObject]
}

public struct OnTicketTypePromptParams: Decodable {
    public var ticketTypes: [TicketType]
    public var objectToSelect: SeatsioObject
}
