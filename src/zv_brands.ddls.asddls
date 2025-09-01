@AbapCatalog.sqlViewName: 'ZV_JR_BRANDSL'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Brands'
@Metadata.ignorePropagatedAnnotations: true
define view ZV_brands as select from zrent_jr_brands
{
    key marca as Marca,
    url as Imagen
}
