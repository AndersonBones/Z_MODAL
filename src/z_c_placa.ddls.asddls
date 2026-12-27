@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS Root for Consumption'
@Metadata.ignorePropagatedAnnotations: false
@Metadata: {
    allowExtensions: true
}
define root view entity Z_C_PLACA as projection on Z_I_PLACA
{
    key ModalId,
    
    
    @Search: {
        defaultSearchElement: true
    }
    @Consumption.valueHelpDefinition: [
        { 
            entity:{name: 'Z_COD_MODAL', element: 'CodModal'},
            additionalBinding: [{
                element:      'TextModal',
                localElement: 'PlacaTxt',
                usage:        #RESULT
            }]     
        }
    ]
    ModalType,
    
    
    ChangedAt,
        
    PlacaTxt,
    
    @Search: {
        defaultSearchElement: true
    }
    Placa,
    
    @Search: {
        defaultSearchElement: true
    }
    Status,
    
    
    Stdat,
    
    Enddat
}
