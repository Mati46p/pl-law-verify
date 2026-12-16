import PlLaw.Ext

/-! DU/2018/305: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_305
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1951/28" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/1155" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2024/1965" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2018/646"⟩, ⟨3, "DU/1974/141"⟩, ⟨8, "DU/1974/141"⟩, ⟨10, "DU/1951/28"⟩, ⟨12, "DU/1997/348"⟩, ⟨27, "DU/2012/1529"⟩, ⟨28, "DU/2007/590"⟩, ⟨33, "DU/2011/13"⟩, ⟨33, "DU/1997/44"⟩, ⟨33, "DU/2001/43"⟩, ⟨35, "DU/2002/1112"⟩, ⟨42, "DU/2006/1225"⟩, ⟨53, "DU/1995/439"⟩, ⟨53, "DU/2016/1155"⟩, ⟨80, "DU/2001/1148"⟩, ⟨89, "DU/2024/1965"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_305
