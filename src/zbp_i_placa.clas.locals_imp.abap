CLASS lhc_i_placa DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS set_to_blocked FOR MODIFY
      IMPORTING keys FOR ACTION i_placa~set_to_blocked.


ENDCLASS.

CLASS lhc_i_placa IMPLEMENTATION.

  METHOD set_to_blocked.

    DATA lo_msg TYPE REF TO zcm_modal. "referencia a classe de messagem ZCM_MODAL

    " definição de tabelas e estruturas de entrada para a leitura da Entidade Z_I_MODAL
    DATA: lt_read           TYPE TABLE FOR READ IMPORT Z_i_PLACA,
          ls_read           LIKE LINE OF lt_read,

          ls_reported_modal LIKE LINE OF reported-i_placa,

          lt_result         TYPE TABLE FOR READ RESULT Z_i_PLACA,

          lt_update         TYPE TABLE FOR UPDATE Z_i_PLACA,
          ls_update         LIKE LINE OF lt_update.

    DATA: ls_failed TYPE RESPONSE FOR FAILED Z_i_PLACA. "
    FIELD-SYMBOLS <ls_key> LIKE LINE OF keys.


    LOOP AT keys ASSIGNING <ls_key>. "looping nas instancias selecionadas na operação da action
      MOVE-CORRESPONDING <ls_key> TO ls_read. "move os campos correspondentes de keys para ls_read_in
      APPEND ls_read TO lt_read. "popula a tabela lt_read_in com as linhas que representam cada instancia envolvida na operação da action
    ENDLOOP.


    READ ENTITY IN LOCAL MODE Z_i_PLACA "

    ALL FIELDS WITH lt_read "ler campos correspondentes aos campos presentes em lt_read

    RESULT lt_result

    FAILED ls_failed.


    FIELD-SYMBOLS <ls_result> LIKE LINE OF lt_result. "cria um alias para acesso direto aos dados de lt_result

    LOOP AT lt_result ASSIGNING <ls_result>.
      IF <ls_result>-Status = 'BLOCKED'.


        CREATE OBJECT lo_msg EXPORTING textid = zcm_modal=>already_blocked severity = if_abap_behv_message=>severity-error placa = <ls_result>-Placa.


        ls_reported_modal-%tky = <ls_result>-%tky.ls_reported_modal-%msg = lo_msg.

        APPEND ls_reported_modal TO reported-i_placa.

      ELSE.

        CLEAR lt_update.

        ls_update-%tky = <ls_result>-%tky.ls_update-Status = 'BLOCKED'.

        APPEND ls_update TO lt_update.

        MODIFY ENTITY IN LOCAL MODE Z_i_PLACA
        UPDATE FIELDS ( Status ) WITH lt_update FAILED ls_failed.

        IF ls_failed IS INITIAL.
          CREATE OBJECT lo_msg EXPORTING textid = zcm_modal=>blocked_success severity = if_abap_behv_message=>severity-success placa = <ls_result>-Placa.

          ls_reported_modal-%tky = <ls_result>-%tky.ls_reported_modal-%msg = lo_msg.

          APPEND ls_reported_modal TO reported-i_placa.

        ENDIF.



      ENDIF.
    ENDLOOP.
  ENDMETHOD.


ENDCLASS.
