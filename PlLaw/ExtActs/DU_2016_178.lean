import PlLaw.Ext

/-! DU/2016/178: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_178
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1961/320" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/738" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/321" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2004/1843" => .obowiazujacy
  | "DU/2006/1027" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1218" => .uchylony
  | "DU/2009/1474" => .uchylony
  | "DU/2009/157" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1599" => .uchylony
  | "DU/2011/173" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1388" => .uchylony
  | "DU/2013/186" => .uchylony
  | "DU/2013/268" => .uchylony
  | "DU/2013/269" => .uchylony
  | "DU/2013/395" => .uchylony
  | "DU/2013/499" => .uchylony
  | "DU/2014/1077" => .uchylony
  | "DU/2014/1199" => .obowiazujacy
  | "DU/2014/1414" => .uchylony
  | "DU/2014/1502" => .uchylony
  | "DU/2014/1801" => .uchylony
  | "DU/2014/197" => .uchylony
  | "DU/2015/1064" => .uchylony
  | "DU/2015/1220" => .obowiazujacy
  | "DU/2015/1241" => .uchylony
  | "DU/2015/1311" => .obowiazujacy
  | "DU/2015/1320" => .obowiazujacy
  | "DU/2015/133" => .uchylony
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/1830" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/2030" => .uchylony
  | "DU/2015/2199" => .uchylony
  | "DU/2015/330" => .uchylony
  | "DU/2015/735" => .uchylony
  | "DU/2015/827" => .uchylony
  | "DU/2016/147" => .obowiazujacy
  | "DU/2016/150" => .uchylony
  | "DU/2016/152" => .uchylony
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/96" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/177"⟩, ⟨1, "DU/2015/1320"⟩, ⟨1, "DU/1961/320"⟩, ⟨3, "DU/1997/555"⟩, ⟨19, "DU/1997/738"⟩, ⟨22, "DU/1998/1125"⟩, ⟨34, "DU/1998/1016"⟩, ⟨44, "DU/2010/1228"⟩, ⟨44, "DU/1999/321"⟩, ⟨45, "DU/1999/930"⟩, ⟨54, "DU/2015/1844"⟩, ⟨54, "DU/1999/1063"⟩, ⟨55, "DU/1999/1255"⟩, ⟨56, "DU/2000/1099"⟩, ⟨57, "DU/2001/1148"⟩, ⟨64, "DU/2016/147"⟩, ⟨64, "DU/2001/1353"⟩, ⟨122, "DU/2004/1843"⟩, ⟨122, "DU/2009/498"⟩, ⟨124, "DU/2006/1592"⟩, ⟨128, "DU/2009/157"⟩, ⟨153, "DU/2012/1529"⟩, ⟨153, "DU/2015/1830"⟩, ⟨161, "DU/2011/173"⟩, ⟨162, "DU/2011/714"⟩, ⟨170, "DU/2015/1311"⟩, ⟨170, "DU/2015/1513"⟩, ⟨231, "DU/2015/1830"⟩, ⟨231, "DU/2001/1070"⟩, ⟨231, "DU/1994/36"⟩, ⟨257, "DU/2001/1070"⟩, ⟨283, "DU/2012/1529"⟩, ⟨283, "DU/2015/1830"⟩, ⟨305, "DU/2014/1199"⟩, ⟨305, "DU/2015/1220"⟩, ⟨305, "DU/1982/214"⟩, ⟨305, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2015/735"⟩, ⟨2, "DU/2015/827"⟩, ⟨2, "DU/1967/220"⟩, ⟨19, "DU/2014/1801"⟩, ⟨22, "DU/2015/1241"⟩, ⟨34, "DU/2016/152"⟩, ⟨44, "DU/2009/1218"⟩, ⟨45, "DU/2013/186"⟩, ⟨54, "DU/2014/1077"⟩, ⟨55, "DU/2015/2030"⟩, ⟨55, "DU/2015/2199"⟩, ⟨56, "DU/2014/197"⟩, ⟨57, "DU/2013/395"⟩, ⟨64, "DU/2016/96"⟩, ⟨92, "DU/2013/499"⟩, ⟨92, "DU/2002/2052"⟩, ⟨93, "DU/2014/1414"⟩, ⟨93, "DU/2003/1750"⟩, ⟨123, "DU/2013/268"⟩, ⟨123, "DU/2006/1027"⟩, ⟨124, "DU/2013/1388"⟩, ⟨128, "DU/2016/150"⟩, ⟨153, "DU/2009/1474"⟩, ⟨166, "DU/2015/1064"⟩, ⟨190, "DU/2014/1414"⟩, ⟨190, "DU/2003/1750"⟩, ⟨231, "DU/2015/133"⟩, ⟨231, "DU/2015/330"⟩, ⟨283, "DU/2009/1474"⟩, ⟨305, "DU/2013/269"⟩, ⟨305, "DU/2014/1502"⟩, ⟨315, "DU/2011/1599"⟩, ⟨315, "DU/1985/138"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_178
