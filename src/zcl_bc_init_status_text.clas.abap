CLASS zcl_bc_init_status_text DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.



CLASS ZCL_BC_INIT_STATUS_TEXT IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    DATA lt_status_text TYPE STANDARD TABLE OF zbc_consta_t
      WITH EMPTY KEY.

    lt_status_text = VALUE #(
      ( language          = 'E'
        processing_status = 'READY'
        status_text       = 'Ready' )

      ( language          = 'S'
        processing_status = 'READY'
        status_text       = 'Listo' )

      ( language          = 'E'
        processing_status = 'IN_PROCESS'
        status_text       = 'In Process' )

      ( language          = 'S'
        processing_status = 'IN_PROCESS'
        status_text       = 'En proceso' )

      ( language          = 'E'
        processing_status = 'BDR_CREATE'
        status_text       = 'BDR Created' )

      ( language          = 'S'
        processing_status = 'BDR_CREATE'
        status_text       = 'Solicitud de facturación creada' )

      ( language          = 'E'
        processing_status = 'FINAL_BILL'
        status_text       = 'Final Billing Document Created' )

      ( language          = 'S'
        processing_status = 'FINAL_BILL'
        status_text       = 'Documento de facturación final creado' )

      ( language          = 'E'
        processing_status = 'HEADER_UPD'
        status_text       = 'Final Invoice Header Updated' )

      ( language          = 'S'
        processing_status = 'HEADER_UPD'
        status_text       = 'Cabecera de factura final actualizada' )

      ( language          = 'E'
        processing_status = 'ACCT_PEND'
        status_text       = 'Accounting Posting Pending' )

      ( language          = 'S'
        processing_status = 'ACCT_PEND'
        status_text       = 'Contabilización pendiente' )

      ( language          = 'E'
        processing_status = 'COMPLETED'
        status_text       = 'Completed' )

      ( language          = 'S'
        processing_status = 'COMPLETED'
        status_text       = 'Completado' )

      ( language          = 'E'
        processing_status = 'ERROR'
        status_text       = 'Error' )

      ( language          = 'S'
        processing_status = 'ERROR'
        status_text       = 'Error' )

      ( language          = 'E'
        processing_status  = 'CANCELLED'
        status_text        = 'Cancelled' )

      ( language          = 'S'
        processing_status  = 'CANCELLED'
        status_text        = 'Cancelado' )

    ).

    MODIFY zbc_consta_t FROM TABLE @lt_status_text.

    IF sy-subrc = 0.
      out->write(
        |Status initialization completed. {
          lines( lt_status_text ) } records inserted or updated.|
      ).
    ELSE.
      out->write(
        |Status initialization failed. SY-SUBRC: { sy-subrc }.|
      ).
    ENDIF.

    UPDATE zbc_billcons
  SET processing_status = 'HEADER_UPD'
  WHERE processing_status = 'HEADER_UPDAT'.

    out->write(
      |Monitor records corrected: { sy-dbcnt }|
    ).

  ENDMETHOD.
ENDCLASS.
