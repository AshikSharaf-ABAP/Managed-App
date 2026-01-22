@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking Supplement interface view'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_BOOKSUPPL_ASHIK_M
  as select from zbooksuppl_ash_m
  association        to parent ZI_BOOKING_ASHIK_M as _Booking        on  $projection.TravelId  = _Booking.TravelId
                                                                     and $projection.BookingId = _Booking.BookingId
  association [1..1] to ZI_TRAVEL_ASHIK_M         as _Travel         on  $projection.TravelId = _Travel.TravelId
  association [1..1] to /DMO/I_Supplement         as _Supplement     on  $projection.SupplementId = _Supplement.SupplementID
  association [1..1] to /DMO/I_SupplementText     as _SupplementText on  $projection.SupplementId = _SupplementText.SupplementID

{
  key cast(travel_id as /dmo/travel_id preserving type)   as TravelId,
  key cast(booking_id as /dmo/booking_id preserving type) as BookingId,
  key booking_supplement_id                               as BookingSupplementId,
      supplement_id                                       as SupplementId,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      price                                               as Price,
      currency_code                                       as CurrencyCode,
      last_changed_at                                     as LastChangedAt,
      _Booking,
      _Travel,
      _Supplement,
      _SupplementText
}
