@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Interface view'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_BOOKING_ASHIK_M
  as select from zbooking_ashik_m
  association        to parent ZI_TRAVEL_ASHIK_M as _Travel        on  $projection.TravelId = _Travel.TravelId
  composition [0..*] of ZI_BOOKSUPPL_ASHIK_M      as _BookingSuppl
  association [1..1] to /DMO/I_Carrier           as _Carrier       on  $projection.CarrierId = _Carrier.AirlineID
  association [1..1] to /DMO/I_Customer          as _Customer      on  $projection.CustomerId = _Customer.CustomerID
  association [1..1] to /DMO/I_Connection        as _Connection    on  $projection.CarrierId    = _Connection.AirlineID
                                                                   and $projection.ConnectionId = _Connection.ConnectionID
  association [1..1] to /DMO/I_Booking_Status_VH as _BookingStatus on  $projection.BookingStatus = _BookingStatus.BookingStatus
{ // key travel_id as TravelId,    this will give error  - Search help assignment for field 'TravelId' is not inherited from base object
  key cast(travel_id as /dmo/travel_id preserving type) as TravelId,
  key booking_id                                        as BookingId,
      booking_date                                      as BookingDate,
      customer_id                                       as CustomerId,
      carrier_id                                        as CarrierId,
      connection_id                                     as ConnectionId,
      flight_date                                       as FlightDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      flight_price                                      as FlightPrice,
      currency_code                                     as CurrencyCode,
      booking_status                                    as BookingStatus,
      last_changed_at                                   as LastChangedAt,
      _Travel,
      _BookingSuppl,
      _Carrier,
      _Customer,
      _Connection,
      _BookingStatus
}
