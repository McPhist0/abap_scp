@AbapCatalog.sqlViewName: 'ZV_JR_DET_CUSTL'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Details Customers'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view ZV_DET_CUSTOMER as select from zrent_jr_custome
{
    key doc_id as ID,
    key matricula as Matricula,
    nombres as nombre,
    apellidos as Apellidos,
    email as Correo,
    cntr_type as TipoContrato
}
