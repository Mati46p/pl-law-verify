import PlLaw.Ext

/-! DU/2018/1432: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1432
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2017/1453" => .uchylony
  | "DU/2017/1785" => .uchylony
  | "DU/2017/1821" => .uchylony
  | "DU/2017/1892" => .uchylony
  | "DU/2017/2077" => .uchylony
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/2260" => .uchylony
  | "DU/2017/2372" => .obowiazujacy
  | "DU/2017/2432" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1260" => .uchylony
  | "DU/2018/1314" => .uchylony
  | "DU/2018/1349" => .obowiazujacy
  | "DU/2018/1356" => .obowiazujacy
  | "DU/2018/1360" => .uchylony
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/62" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/754" => .uchylony
  | "DU/2018/913" => .uchylony
  | "DU/2018/994" => .uchylony
  | "DU/2018/995" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2018/1000"⟩, ⟨6, "DU/2018/1349"⟩, ⟨6, "DU/1990/95"⟩, ⟨49, "DU/1964/296"⟩, ⟨60, "DU/2018/1356"⟩, ⟨60, "DU/1966/151"⟩, ⟨87, "DU/2018/1000"⟩, ⟨87, "DU/2018/1349"⟩, ⟨87, "DU/2011/112"⟩, ⟨90, "DU/2011/112"⟩, ⟨92, "DU/2011/112"⟩, ⟨97, "DU/1990/95"⟩, ⟨98, "DU/2017/2141"⟩, ⟨98, "DU/2017/2372"⟩, ⟨98, "DU/2017/2432"⟩, ⟨98, "DU/2018/650"⟩, ⟨98, "DU/1984/268"⟩, ⟨98, "DU/1991/31"⟩, ⟨98, "DU/2002/1682"⟩, ⟨100, "DU/2008/1458"⟩, ⟨102, "DU/2018/62"⟩, ⟨102, "DU/2018/1000"⟩, ⟨102, "DU/2018/1366"⟩, ⟨102, "DU/2009/1240"⟩, ⟨103, "DU/2018/1000"⟩, ⟨103, "DU/2018/1349"⟩, ⟨103, "DU/1990/95"⟩, ⟨108, "DU/2018/1000"⟩, ⟨108, "DU/1998/576"⟩, ⟨113, "DU/2018/1000"⟩, ⟨113, "DU/2018/1349"⟩, ⟨113, "DU/1998/578"⟩, ⟨120, "DU/2009/1240"⟩, ⟨127, "DU/2017/2203"⟩, ⟨127, "DU/2018/317"⟩, ⟨145, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2018/994"⟩, ⟨49, "DU/2018/1360"⟩, ⟨60, "DU/2018/1314"⟩, ⟨87, "DU/2018/754"⟩, ⟨98, "DU/2017/1892"⟩, ⟨98, "DU/2017/1785"⟩, ⟨98, "DU/2017/1821"⟩, ⟨100, "DU/2018/1260"⟩, ⟨102, "DU/2017/2077"⟩, ⟨103, "DU/2018/994"⟩, ⟨108, "DU/2018/913"⟩, ⟨113, "DU/2018/995"⟩, ⟨127, "DU/2017/1453"⟩, ⟨127, "DU/2017/2260"⟩, ⟨127, "DU/2003/1966"⟩, ⟨136, "DU/2003/1966"⟩, ⟨142, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1432
