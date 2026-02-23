@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #MANDATORY
@EndUserText.label: '2 - Dt Definition renomear fields tabela'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZRCADCOISA
  as select from ztcadcoisa
{
  key id                    as Id,
      descricaocurta        as Descricaocurta,
      descricaolonga        as Descricaolonga,
      @Semantics.amount.currencyCode: 'Moeda'
      valor                 as Valor,
      @Consumption.valueHelpDefinition: [ { entity: { name: 'I_CurrencyStdVH', element: 'Currency' } } ]
      moeda                 as Moeda,
      @Semantics.systemDateTime.createdAt: true
      created_at            as CreatedAt,
      @Semantics.user.createdBy: true
      created_by            as CreatedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by       as LastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt
}
