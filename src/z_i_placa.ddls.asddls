@AbapCatalog.sqlViewName: 'ZV_I_PLACA'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Root for Interface'
@Metadata.ignorePropagatedAnnotations: false
define root view Z_I_PLACA as select from ztb_placa as modal
{
    key modal_id as ModalId,
    
    
    modal_type as ModalType,
    placa_txt as PlacaTxt,
    
    stdat as Stdat,
    enddat as Enddat,
    placa as Placa,
    status as Status,
    
   
    
    @Semantics.systemDate.localInstanceLastChangedAt: true
    @Semantics.systemDate: { lastChangedAt:true }
    changed_at as ChangedAt
}
