@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText.label: '9 - Data Definition - Rrojeção para APP'
@ObjectModel: {
  sapObjectNodeType.name: 'ZTCADCOISA'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZCCADCOISA
  provider contract transactional_query
  as projection on ZRCADCOISA
  association [1..1] to ZRCADCOISA as _BaseEntity on $projection.Id = _BaseEntity.Id
{
  key Id,
      Descricaocurta,
      Descricaolonga,
      @Semantics: { amount.currencyCode: 'Moeda' }
      Valor,
      @Consumption: {
                valueHelpDefinition: [ {
                  entity.element: 'Currency',
                  entity.name: 'I_CurrencyStdVH',
                  useForValidation: true
                } ]
              }
      Moeda,
      @Semantics: { systemDateTime.createdAt: true }
      CreatedAt,
      @Semantics: { user.createdBy: true }
      CreatedBy,
      @Semantics: { systemDateTime.localInstanceLastChangedAt: true }
      LastChangedAt,
      @Semantics: { user.lastChangedBy: true }
      LastChangedBy,
      @Semantics: { user.localInstanceLastChangedBy: true }
      LocalLastChangedAt,
      _BaseEntity
}
