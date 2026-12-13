import PlLaw.Ext

/-! DU/2020/1639: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1639
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/804" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2019/1453" => .uchylony
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2214" => .uchylony
  | "DU/2019/2357" => .uchylony
  | "DU/2019/2412" => .uchylony
  | "DU/2019/2473" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1180" => .obowiazujacy
  | "DU/2020/1262" => .obowiazujacy
  | "DU/2020/1493" => .obowiazujacy
  | "DU/2020/1610" => .obowiazujacy
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/305" => .uchylony
  | "DU/2020/321" => .obowiazujacy
  | "DU/2020/360" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/794" => .uchylony
  | "DU/2020/956" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/374"⟩, ⟨30, "DU/2020/284"⟩, ⟨30, "DU/2020/288"⟩, ⟨30, "DU/2020/321"⟩, ⟨30, "DU/2020/1086"⟩, ⟨30, "DU/1997/939"⟩, ⟨31, "DU/2020/1180"⟩, ⟨31, "DU/2003/1152"⟩, ⟨32, "DU/2020/288"⟩, ⟨32, "DU/2020/321"⟩, ⟨32, "DU/2012/855"⟩, ⟨33, "DU/2011/1175"⟩, ⟨34, "DU/2020/1262"⟩, ⟨34, "DU/2020/1493"⟩, ⟨37, "DU/2020/956"⟩, ⟨37, "DU/2020/1610"⟩, ⟨37, "DU/1990/179"⟩, ⟨38, "DU/2020/1610"⟩, ⟨38, "DU/1990/462"⟩, ⟨39, "DU/2019/2020"⟩, ⟨40, "DU/2018/2192"⟩, ⟨40, "DU/2019/1622"⟩, ⟨40, "DU/2019/1696"⟩, ⟨40, "DU/2019/2473"⟩, ⟨40, "DU/2020/321"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨30, "DU/2019/2357"⟩, ⟨31, "DU/2019/2214"⟩, ⟨32, "DU/2019/2412"⟩, ⟨33, "DU/2020/794"⟩, ⟨37, "DU/2020/360"⟩, ⟨38, "DU/2020/305"⟩, ⟨39, "DU/2019/1453"⟩, ⟨39, "DU/2001/804"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1639
