#Save and remove pickt item
$data modify storage all-item-pool:data args.item set from storage all-item-pool:data items[$(i)]
data modify storage all-item-pool:data args.name set string storage all-item-pool:data args.item 10
function all-items:update with storage all-item-pool:data args