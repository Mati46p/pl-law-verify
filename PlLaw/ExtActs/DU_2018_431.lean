import PlLaw.Ext

/-! DU/2018/431: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_431
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/147" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2017/1007" => .uchylony
  | "DU/2017/1475" => .obowiazujacy
  | "DU/2017/678" => .uchylony
  | "DU/2017/718" => .obowiazujacy
  | "DU/2018/106" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/398" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/718"⟩, ⟨75, "DU/2018/106"⟩, ⟨75, "DU/1982/147"⟩, ⟨78, "DU/2017/1475"⟩, ⟨78, "DU/2018/106"⟩, ⟨78, "DU/2018/138"⟩, ⟨78, "DU/2018/398"⟩, ⟨78, "DU/2000/580"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨75, "DU/2017/1007"⟩, ⟨78, "DU/2017/678"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_431
