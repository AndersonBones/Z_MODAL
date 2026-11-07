@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS For Consumption'
@Metadata.ignorePropagatedAnnotations: false


@Metadata: {
    allowExtensions: true
}

define root view entity Z_C_MODAL as projection on Z_I_MODAL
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
                localElement: 'ModalTxr',
                usage:        #RESULT
            }]     
        }
    ]
    ModalCod,
    
    
    ModalTxr,
    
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
