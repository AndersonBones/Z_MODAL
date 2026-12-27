*&---------------------------------------------------------------------*
*& Report z_modal_eml
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT z_modal_eml.


PARAMETERS: pa_modal TYPE String DEFAULT '007056011E911FE1B1EE4609B614EFE3'.




START-OF-SELECTION.



* Read Entity

*  DATA: gt_read_import   TYPE TABLE FOR READ IMPORT Z_i_MODAL,
*        gs_read_result   TYPE STRUCTURE FOR READ RESULT Z_i_MODAL,
*        gt_read_result   TYPE TABLE FOR READ RESULT Z_i_MODAL,
*        gs_read_failed   TYPE RESPONSE FOR FAILED Z_i_MODAL,
*        gt_modify_update TYPE TABLE FOR UPDATE Z_i_MODAL.
*
*
*  gt_read_import = VALUE #(
*      ( %tky-ModalId = pa_modal
*        %tky-ModalCod = '11'
*       )
*   ).
*
*
*  READ ENTITY Z_i_MODAL
*  ALL FIELDS WITH gt_read_import
*
*  RESULT gt_read_result
*
*  FAILED gs_read_failed.
*
*  IF gs_read_failed-modal IS NOT INITIAL.
*    WRITE: 'Error. Instance not found.'.
*
*  ELSE.
*    READ TABLE gt_read_result INTO gs_read_result INDEX 1.
*    WRITE: 'Placa: ', gs_read_result-Placa.
*    NEW-LINE.
*    WRITE: 'Modal: ', gs_read_result-ModalTxr.
*  ENDIF.





* Modify Entity


*DELETE FROM ztab_placas.
*
*
*  modify entity Z_i_MODAL
*  delete
*  from  value #( (
*        %tky = VALUE #( ModalId = pa_modal )
*
*   ) )
*
*
*  REPORTED DATA(ls_reported)
*  FAILED DATA(ls_failed).
*
*  if ( ls_failed is not initial ).
*    write: 'Error Deleted new Instance.'.
* else.
*    COMMIT ENTITIES.
*    write: 'Instance Deleted.'.
* ENDIF.



*  MODIFY ENTITY Z_i_MODAL
*  UPDATE
*  FIELDS ( Status Enddat )
*  WITH VALUE #(
*      (
*          %tky = VALUE #( ModalId = pa_modal )
*          Status = 'VÁLIDO'
*          Enddat = '31122026'
*
*          %control-Status = if_abap_behv=>mk-on
*          %control-Enddat = if_abap_behv=>mk-on
*      )
*
*  )




* Create Entity

 MODIFY ENTITY Z_I_PLACA
 CREATE
 FIELDS ( Modalid ModalType PlacaTxt Stdat Enddat Placa Status )

 WITH VALUE #( (

     Modalid = pa_modal
     ModalType = '13'
     PlacaTxt = 'OPORTUNIDADE'
     Stdat =  cl_abap_context_info=>get_system_date(  )
     Enddat = '20271231'
     Placa = 'BRA0777'
     Status =  'VÁLIDO'

 ) )

 MAPPED DATA(ls_mapped)
  REPORTED DATA(ls_reported2)
 FAILED DATA(ls_failed2).

 if ( ls_failed2 is not initial ).
    write: 'Error Create new Instance.'.
 else.
    COMMIT ENTITIES.
    write: 'Instance Create.'.
 ENDIF.
