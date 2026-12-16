import Foundation
import SwiftyJSON

public struct SeatsioObject: Decodable {
    public let objectType: String
    public let label: String
    public let labels: Labels
    public let id: String
    public let resaleListingId: String?
    public let floor: String?

    public let category: Category?
    public let center: Point?
    public let pricing: SeatsioObjectPricing?
    public let status: String?
    public let forSale: Bool?
    public let selectable: Bool?
    public let inSelectableChannel: Bool?
    public let selected: Bool?
    public let selectedTicketType: String?
    public let accessible: Bool?
    public let companionSeat: Bool?
    public let restrictedView: Bool?
    public let plusSize: Bool?
    public let liftUpArmrests: Bool?
    public let semiAmbulatorySeat: Bool?
    public let hearingImpaired: Bool?
    public let signLanguageInterpretation: Bool?
    public let cartServices: Bool?
    public let vertigo: Bool?
    public let limitedLegroom: Bool?
    public let aisleSeat: Bool?
    public let wheelchairSpaceType: WheelchairSpaceType?
    public let disabledBySocialDistancingRules: Bool?
    public let parent: SeatParent?
    public let displayObjectType: String?
    public let extraData: JSON?

    public let capacity: Int?
    public let numBooked: Int?
    public let numFree: Int?
    public let numSelected: Int?
    public let selectionPerTicketType: [String: Int]?

    public let sectionCategory: Category?
    public let numberOfSelectableObjects: Int?
    public let numberOfSelectedObjects: Int?
    public let selectableCategories: [Category]?
    public let isInteractive: Bool?
    public let channel: Channel?
    public let priceModifier: PriceModifier?
    public let dataPerEvent: JSON?
    public let entrance: String?
    public let zone: String?
    public let seasonStatusOverriddenQuantity: Int?
    public let viewFromSeatUrl: String?
    public let areaType: String?
    public let labelShown: Bool?
    public let tableType: String?

    public init(objectType: String, label: String, labels: Labels, id: String, category: Category? = nil, center: Point? = nil, pricing: SeatsioObjectPricing? = nil, status: String? = nil, forSale: Bool? = nil,
                selectable: Bool? = nil, inSelectableChannel: Bool? = nil, selected: Bool? = nil, selectedTicketType: String? = nil, accessible: Bool? = nil, companionSeat: Bool? = nil, restrictedView: Bool? = nil,
                disabledBySocialDistancingRules: Bool? = nil, wheelchairSpaceType: WheelchairSpaceType? = nil, parent: SeatParent?, displayObjectType: String?, extraData: JSON?, capacity: Int? = nil, numBooked: Int? = nil, numFree: Int? = nil, numSelected: Int? = nil, selectionPerTicketType: [String: Int]? = nil,
                sectionCategory: Category? = nil, numberOfSelectableObjects: Int? = nil, numberOfSelectedObjects: Int? = nil, selectableCategories: [Category]? = nil, isInteractive: Bool? = nil, resaleListingId: String? = nil, floor: String? = nil,
                plusSize: Bool? = nil, liftUpArmrests: Bool? = nil, semiAmbulatorySeat: Bool? = nil, hearingImpaired: Bool? = nil, signLanguageInterpretation: Bool? = nil, cartServices: Bool? = nil, vertigo: Bool? = nil, limitedLegroom: Bool? = nil, aisleSeat: Bool? = nil, channel: Channel? = nil, priceModifier: PriceModifier? = nil, dataPerEvent: JSON? = nil, entrance: String? = nil, zone: String? = nil, seasonStatusOverriddenQuantity: Int? = nil, viewFromSeatUrl: String? = nil, areaType: String? = nil, labelShown: Bool? = nil, tableType: String? = nil) {
        self.objectType = objectType
        self.label = label
        self.labels = labels
        self.id = id
        self.resaleListingId = resaleListingId
        self.floor = floor

        self.category = category
        self.center = center
        self.pricing = pricing
        self.status = status
        self.forSale = forSale
        self.selectable = selectable
        self.inSelectableChannel = inSelectableChannel
        self.selected = selected
        self.selectedTicketType = selectedTicketType
        self.accessible = accessible
        self.companionSeat = companionSeat
        self.restrictedView = restrictedView
        self.plusSize = plusSize
        self.liftUpArmrests = liftUpArmrests
        self.semiAmbulatorySeat = semiAmbulatorySeat
        self.hearingImpaired = hearingImpaired
        self.signLanguageInterpretation = signLanguageInterpretation
        self.cartServices = cartServices
        self.vertigo = vertigo
        self.limitedLegroom = limitedLegroom
        self.aisleSeat = aisleSeat
        self.wheelchairSpaceType = wheelchairSpaceType
        self.disabledBySocialDistancingRules = disabledBySocialDistancingRules
        self.parent = parent
        self.displayObjectType = displayObjectType
        self.extraData = extraData

        self.capacity = capacity
        self.numBooked = numBooked
        self.numFree = numFree
        self.numSelected = numSelected
        self.selectionPerTicketType = selectionPerTicketType

        self.sectionCategory = sectionCategory
        self.numberOfSelectableObjects = numberOfSelectableObjects
        self.numberOfSelectedObjects = numberOfSelectedObjects
        self.selectableCategories = selectableCategories
        self.isInteractive = isInteractive

        self.channel = channel
        self.priceModifier = priceModifier
        self.dataPerEvent = dataPerEvent
        self.entrance = entrance
        self.zone = zone
        self.seasonStatusOverriddenQuantity = seasonStatusOverriddenQuantity
        self.viewFromSeatUrl = viewFromSeatUrl
        self.areaType = areaType
        self.labelShown = labelShown
        self.tableType = tableType
    }
}

extension SeatsioObject: Equatable {

    public static func ==(lhs: SeatsioObject, rhs: SeatsioObject) -> Bool {
        lhs.id == rhs.id
    }
}
