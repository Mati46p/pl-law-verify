import PlLaw.Ext

/-! DU/2023/1123: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1123
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2018/957" => .obowiazujacy
  | "DU/2021/2328" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/602"⟩, ⟨43, "DU/2001/1371"⟩, ⟨58, "DU/2011/151"⟩, ⟨76, "DU/2003/1152"⟩, ⟨77, "DU/2005/565"⟩, ⟨78, "DU/2011/151"⟩, ⟨114, "DU/2001/1371"⟩, ⟨115, "DU/2011/1367"⟩, ⟨121, "DU/2018/957"⟩, ⟨122, "DU/2021/2328"⟩, ⟨164, "DU/2001/1371"⟩, ⟨164, "DU/2005/565"⟩, ⟨164, "DU/2018/957"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1123
