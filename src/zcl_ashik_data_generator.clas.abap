CLASS zcl_ashik_data_generator DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_ashik_data_generator IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    " delete existing entries in the database table
    DELETE FROM ztravel_ashik_m.
    DELETE FROM zbooking_ashik_m.
    DELETE FROM zbooksuppl_ash_m.
    COMMIT WORK.

    " insert travel demo data
    INSERT ztravel_ashik_m FROM ( SELECT * FROM /dmo/travel_m ).
    COMMIT WORK.

    " insert booking demo data
    INSERT zbooking_ashik_m FROM ( SELECT * FROM   /dmo/booking_m ).
    COMMIT WORK.

    "insert booking supplement data
    INSERT zbooksuppl_ash_m FROM ( SELECT * FROM   /dmo/booksuppl_m ).
    COMMIT WORK.

    out->write( 'Travel and booking demo data inserted.').

  ENDMETHOD.
ENDCLASS.
