import PlLaw.Ext

/-! DU/2017/993: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_993
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2017/993" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1097" => .uchylony
  | "DU/2022/2642" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1588" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2017/993"⟩, ⟨0, "DU/2023/1588"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2023/1588"⟩, ⟨4, "DU/2022/2642"⟩, ⟨4, "DU/2023/1588"⟩, ⟨4, "DU/2023/2029"⟩, ⟨4, "DU/2001/43"⟩, ⟨6, "DU/1974/141"⟩, ⟨10, "DU/2001/43"⟩, ⟨11, "DU/2001/43"⟩, ⟨29, "DU/1974/141"⟩, ⟨43, "DU/2001/43"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2022/1097"⟩, ⟨6, "DU/2023/1465"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_993
