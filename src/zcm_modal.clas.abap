CLASS zcm_modal DEFINITION INHERITING FROM cx_static_check
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    " intefaces para criação do objeto de mensagem apropriada
    INTERFACES if_abap_behv_message . "interface para adicionar significado semantico ao RAP
    INTERFACES if_t100_dyn_msg . " interface para class messages dinamicas
    INTERFACES if_t100_message . " interface para class messages com parametros


    data mv_placa type zmodal_placa.

    " estruturas de mensagens semanticas
    CONSTANTS:
      BEGIN OF blocked_success,
        msgid TYPE symsgid VALUE 'ZCM_MSG',
        msgno TYPE symsgno VALUE '001',
        attr1 TYPE scx_attrname VALUE '',
        attr2 TYPE scx_attrname VALUE '',
        attr3 TYPE scx_attrname VALUE '',
        attr4 TYPE scx_attrname VALUE '',
      END OF blocked_success.

    CONSTANTS:
      BEGIN OF already_blocked,
        msgid TYPE symsgid VALUE 'ZCM_MSG',
        msgno TYPE symsgno VALUE '002',
        attr1 TYPE scx_attrname VALUE 'MV_PLACA',
        attr2 TYPE scx_attrname VALUE '',
        attr3 TYPE scx_attrname VALUE '',
        attr4 TYPE scx_attrname VALUE '',
      END OF already_blocked.

    METHODS constructor
      IMPORTING
        !textid   LIKE if_t100_message=>t100key OPTIONAL "parametros da mensagem T100
        !previous LIKE previous OPTIONAL "captura a exception message de origem
        !severity LIKE if_abap_behv_message~m_severity OPTIONAL "severidade da mensagem
        !placa type zmodal_placa.



  PROTECTED SECTION.
  PRIVATE SECTION.



ENDCLASS.



CLASS zcm_modal IMPLEMENTATION.
  METHOD constructor ##ADT_SUPPRESS_GENERATION.
    CALL METHOD super->constructor
      EXPORTING
        previous = previous.

    me->if_abap_behv_message~m_severity = severity.
    me->mv_placa = placa.


    CLEAR me->textid. "limpa o objeto message anterior

    IF textid IS INITIAL.
      if_t100_message~t100key = if_t100_message=>default_textid. "inicializando os parametros com os dados default
    ELSE.
      if_t100_message~t100key = textid. "
    ENDIF.
  ENDMETHOD.
ENDCLASS.
