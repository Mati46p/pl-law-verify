import PlLaw.Ext

/-! DU/2000/983: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_983
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/897" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/381" => .uchylony
  | "DU/2022/395" => .uchylony
  | "DU/2023/287" => .uchylony
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/412"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2000/983"⟩, ⟨1, "DU/2023/412"⟩, ⟨9, "DU/2023/412"⟩, ⟨16, "DU/2023/803"⟩, ⟨16, "DU/1960/168"⟩, ⟨18, "DU/1960/168"⟩, ⟨31, "DU/2023/412"⟩, ⟨31, "DU/2004/386"⟩, ⟨31, "DU/2004/897"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/395"⟩, ⟨16, "DU/2023/775"⟩, ⟨31, "DU/2023/287"⟩, ⟨31, "DU/2022/381"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_983
