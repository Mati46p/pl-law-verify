import PlLaw.Ext

/-! DU/1989/92: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1989_92
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/646"⟩, ⟨3, "DU/2018/646"⟩, ⟨7, "DU/2018/646"⟩, ⟨8, "DU/2018/646"⟩, ⟨9, "DU/2018/646"⟩, ⟨10, "DU/2018/646"⟩, ⟨11, "DU/2018/646"⟩, ⟨20, "DU/2018/646"⟩, ⟨21, "DU/2018/646"⟩, ⟨22, "DU/2018/646"⟩, ⟨23, "DU/2000/1037"⟩, ⟨23, "DU/2018/646"⟩, ⟨25, "DU/2018/646"⟩, ⟨33, "DU/2018/647"⟩, ⟨37, "DU/2017/59"⟩, ⟨60, "DU/2016/64"⟩, ⟨123, "DU/2018/647"⟩, ⟨144, "DU/2025/769"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1989_92
