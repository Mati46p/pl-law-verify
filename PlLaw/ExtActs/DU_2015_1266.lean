import PlLaw.Ext

/-! DU/2015/1266: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1266
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1978/130" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2003/598" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2013/1410" => .uchylony
  | "DU/2015/1224" => .obowiazujacy
  | "DU/2015/21" => .obowiazujacy
  | "DU/2015/475" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/508"⟩, ⟨98, "DU/1978/130"⟩, ⟨99, "DU/1992/450"⟩, ⟨100, "DU/2003/598"⟩, ⟨100, "DU/2007/958"⟩, ⟨107, "DU/2010/1228"⟩, ⟨107, "DU/2015/21"⟩, ⟨107, "DU/2015/1224"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2013/1410"⟩, ⟨99, "DU/2015/475"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1266
