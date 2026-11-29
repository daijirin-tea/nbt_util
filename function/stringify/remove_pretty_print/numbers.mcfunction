execute \
    unless data storage nbt_util: w.data{text_second:"b"} \
    unless data storage nbt_util: w.data{text_second:"s"} \
    unless data storage nbt_util: w.data{text_second:"L"} \
    unless data storage nbt_util: w.data{text_second:"f"} \
    unless data storage nbt_util: w.data{text_second:"d"} \
    run return run function nbt_util:stringify/remove_pretty_print/numbers/int

function nbt_util:stringify/remove_pretty_print/numbers/others with storage nbt_util: w.data