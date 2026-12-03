while read -r dslz_env dslz_sub; do
  dslz_rg="rg-core-${dslz_env}-dslz-westus3"

  az group show --subscription "$dslz_sub" --name "$dslz_rg" \
    --query "{Name:name,ResourceId:id}" -o json \
    > "${dslz_env}-group.json"

  az resource list --subscription "$dslz_sub" --resource-group "$dslz_rg" \
    --query "[].{Name:name,Type:type,ResourceId:id}" -o json \
    > "${dslz_env}-resources.json"

  az network vnet subnet list --subscription "$dslz_sub" \
    --resource-group "$dslz_rg" \
    --vnet-name "vnet-spoke-${dslz_env}-dslz-westus3" \
    --query "[].{Name:name,ResourceId:id,NSG:networkSecurityGroup.id,RouteTable:routeTable.id}" \
    -o json > "${dslz_env}-subnets.json"

  az storage container-rm list --subscription "$dslz_sub" \
    --resource-group "$dslz_rg" \
    --storage-account "stmdpstate${dslz_env}westus301" \
    --query "[].{Name:name,ResourceId:id}" -o json \
    > "${dslz_env}-containers.json"

done <<'ENVIRONMENTS'
dev f956ebe7-509b-41be-8dc2-6310517151c1
qa 6b92cf8c-b6d5-49b0-9e4e-955730029fb4
prod f8c03143-1254-442a-b504-2aae5a9c3310
ENVIRONMENTS
