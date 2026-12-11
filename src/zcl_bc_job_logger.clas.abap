CLASS zcl_bc_job_logger DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    METHODS constructor
      IMPORTING
        iv_subobject  TYPE string
        iv_external_id TYPE string.

    METHODS add_info
      IMPORTING
        iv_text TYPE string.

    METHODS add_warning
      IMPORTING
        iv_text TYPE string.

    METHODS add_error
      IMPORTING
        iv_text TYPE string.

    METHODS add_success
      IMPORTING
        iv_text TYPE string.

    METHODS save.

  PRIVATE SECTION.

    DATA mo_log TYPE REF TO if_bali_log.

    METHODS add_message
      IMPORTING
        iv_text     TYPE string
        iv_severity TYPE cl_bali_free_text_setter=>ty_severity.

ENDCLASS.



CLASS ZCL_BC_JOB_LOGGER IMPLEMENTATION.


  METHOD constructor.

    TRY.
        mo_log = cl_bali_log=>create_with_header(
          header = cl_bali_header_setter=>create(
            object      = 'ZBC_BILLING'
            subobject   = CONV #( iv_subobject )
            external_id = CONV #( iv_external_id )
          )
        ).

      CATCH cx_bali_runtime.
        CLEAR mo_log.
    ENDTRY.

  ENDMETHOD.


  METHOD add_message.

    CHECK mo_log IS BOUND.

    TRY.
        mo_log->add_item(
          item = cl_bali_free_text_setter=>create(
            severity = iv_severity
            text     = CONV #( iv_text )
          )
        ).

      CATCH cx_bali_runtime.
        "Logging failure must not stop the business job

          "##NO_HANDLER
       return.
    ENDTRY.

  ENDMETHOD.


  METHOD add_info.

    add_message(
      iv_text     = iv_text
      iv_severity = if_bali_constants=>c_severity_information
    ).

  ENDMETHOD.


  METHOD add_warning.

    add_message(
      iv_text     = iv_text
      iv_severity = if_bali_constants=>c_severity_warning
    ).

  ENDMETHOD.


  METHOD add_error.

    add_message(
      iv_text     = iv_text
      iv_severity = if_bali_constants=>c_severity_error
    ).

  ENDMETHOD.


  METHOD add_success.

    add_message(
      iv_text     = iv_text
      iv_severity = if_bali_constants=>c_severity_status
    ).

  ENDMETHOD.


  METHOD save.

    CHECK mo_log IS BOUND.

    TRY.
        cl_bali_log_db=>get_instance( )->save_log(
          log                        = mo_log
          assign_to_current_appl_job = abap_true
        ).

      CATCH cx_bali_runtime.
        "Logging failure must not replace the business result

         "##NO_HANDLER
       return.
    ENDTRY.

  ENDMETHOD.
ENDCLASS.
