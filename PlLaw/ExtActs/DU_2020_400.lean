import PlLaw.Ext

/-! DU/2020/400: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_400
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/948" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2475" => .uchylony
  | "DU/2019/710" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/292" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/730"⟩, ⟨0, "DU/2019/1214"⟩, ⟨0, "DU/2019/1979"⟩, ⟨0, "DU/2019/2020"⟩, ⟨0, "DU/2020/284"⟩, ⟨0, "DU/2003/789"⟩, ⟨68, "DU/2000/948"⟩, ⟨69, "DU/2019/2493"⟩, ⟨69, "DU/2011/13"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/710"⟩, ⟨68, "DU/2020/292"⟩, ⟨69, "DU/2019/2475"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_400
