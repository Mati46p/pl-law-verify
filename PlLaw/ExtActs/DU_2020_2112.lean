import PlLaw.Ext

/-! DU/2020/2112: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2112
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/336" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/779" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/2150" => .uchylony
  | "DU/2019/1238" => .obowiazujacy
  | "DU/2019/1795" => .uchylony
  | "DU/2019/59" => .uchylony
  | "DU/2019/821" => .uchylony
  | "DU/2019/965" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1123" => .uchylony
  | "DU/2020/1221" => .uchylony
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/1337" => .obowiazujacy
  | "DU/2020/1398" => .uchylony
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1444" => .uchylony
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/1493" => .obowiazujacy
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2020/1578" => .obowiazujacy
  | "DU/2020/1610" => .obowiazujacy
  | "DU/2020/1842" => .uchylony
  | "DU/2020/1845" => .uchylony
  | "DU/2020/1875" => .obowiazujacy
  | "DU/2020/2112" => .obowiazujacy
  | "DU/2020/295" => .uchylony
  | "DU/2020/305" => .uchylony
  | "DU/2020/322" => .obowiazujacy
  | "DU/2020/360" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/384" => .uchylony
  | "DU/2020/514" => .uchylony
  | "DU/2020/562" => .uchylony
  | "DU/2020/567" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/729" => .uchylony
  | "DU/2020/848" => .uchylony
  | "DU/2020/860" => .uchylony
  | "DU/2020/870" => .uchylony
  | "DU/2020/882" => .uchylony
  | "DU/2020/944" => .uchylony
  | "DU/2020/945" => .obowiazujacy
  | "DU/2020/956" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1238"⟩, ⟨0, "DU/2020/568"⟩, ⟨0, "DU/2020/956"⟩, ⟨0, "DU/2020/1086"⟩, ⟨0, "DU/2020/1517"⟩, ⟨0, "DU/1971/114"⟩, ⟨4, "DU/2020/322"⟩, ⟨4, "DU/2020/374"⟩, ⟨4, "DU/2020/567"⟩, ⟨4, "DU/2020/1337"⟩, ⟨4, "DU/1985/49"⟩, ⟨5, "DU/2020/956"⟩, ⟨5, "DU/2020/1610"⟩, ⟨5, "DU/1990/179"⟩, ⟨9, "DU/2020/1610"⟩, ⟨9, "DU/1990/462"⟩, ⟨13, "DU/2020/1610"⟩, ⟨13, "DU/1991/400"⟩, ⟨17, "DU/2020/567"⟩, ⟨17, "DU/2020/1291"⟩, ⟨17, "DU/2020/1493"⟩, ⟨17, "DU/1997/152"⟩, ⟨21, "DU/1997/779"⟩, ⟨24, "DU/1999/636"⟩, ⟨25, "DU/2020/956"⟩, ⟨25, "DU/2020/1423"⟩, ⟨25, "DU/2001/1148"⟩, ⟨26, "DU/2020/1493"⟩, ⟨26, "DU/2001/1381"⟩, ⟨31, "DU/2020/1492"⟩, ⟨31, "DU/2020/1493"⟩, ⟨31, "DU/2020/1578"⟩, ⟨31, "DU/2020/1875"⟩, ⟨31, "DU/2004/2135"⟩, ⟨40, "DU/2006/710"⟩, ⟨44, "DU/2006/1410"⟩, ⟨63, "DU/2008/1570"⟩, ⟨84, "DU/2020/1291"⟩, ⟨84, "DU/2009/1708"⟩, ⟨89, "DU/2020/1610"⟩, ⟨89, "DU/2010/523"⟩, ⟨93, "DU/2020/567"⟩, ⟨93, "DU/2020/1493"⟩, ⟨93, "DU/2011/654"⟩, ⟨97, "DU/2020/695"⟩, ⟨97, "DU/2020/1610"⟩, ⟨97, "DU/2018/138"⟩, ⟨101, "DU/2020/374"⟩, ⟨107, "DU/2020/1291"⟩, ⟨107, "DU/2020/1493"⟩, ⟨114, "DU/2020/2112"⟩, ⟨114, "DU/2008/1570"⟩, ⟨114, "DU/2020/374"⟩, ⟨120, "DU/2020/1517"⟩, ⟨120, "DU/2020/567"⟩, ⟨120, "DU/2020/1291"⟩, ⟨120, "DU/2020/1493"⟩, ⟨120, "DU/2020/945"⟩, ⟨120, "DU/2020/2112"⟩, ⟨120, "DU/1997/553"⟩, ⟨120, "DU/1997/152"⟩, ⟨120, "DU/1950/336"⟩, ⟨120, "DU/2011/1039"⟩, ⟨120, "DU/2006/1410"⟩, ⟨120, "DU/2008/1570"⟩, ⟨128, "DU/2020/374"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/821"⟩, ⟨4, "DU/2019/59"⟩, ⟨5, "DU/2020/360"⟩, ⟨9, "DU/2020/305"⟩, ⟨13, "DU/2020/1123"⟩, ⟨17, "DU/2020/514"⟩, ⟨21, "DU/2019/1795"⟩, ⟨24, "DU/2020/870"⟩, ⟨25, "DU/2020/729"⟩, ⟨26, "DU/2020/944"⟩, ⟨27, "DU/2020/860"⟩, ⟨27, "DU/2003/1750"⟩, ⟨31, "DU/2020/1398"⟩, ⟨40, "DU/2020/1221"⟩, ⟨44, "DU/2020/882"⟩, ⟨63, "DU/2020/1845"⟩, ⟨84, "DU/2019/965"⟩, ⟨89, "DU/2020/848"⟩, ⟨93, "DU/2020/295"⟩, ⟨97, "DU/2020/384"⟩, ⟨101, "DU/2020/1842"⟩, ⟨114, "DU/2020/1845"⟩, ⟨114, "DU/2020/1842"⟩, ⟨120, "DU/2020/1444"⟩, ⟨120, "DU/2020/514"⟩, ⟨120, "DU/2018/2150"⟩, ⟨120, "DU/2020/562"⟩, ⟨120, "DU/2020/882"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2112
