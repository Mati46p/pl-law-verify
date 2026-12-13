import PlLaw.Ext

/-! DU/2004/881: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_881
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/1188" => .uchylony
  | "DU/2003/1652" => .obowiazujacy
  | "DU/2003/2016" => .uchylony
  | "DU/2003/2275" => .uchylony
  | "DU/2003/718" => .obowiazujacy
  | "DU/2004/41" => .obowiazujacy
  | "DU/2004/631" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2004/41"⟩, ⟨3, "DU/1994/414"⟩, ⟨27, "DU/2002/1360"⟩, ⟨27, "DU/2003/718"⟩, ⟨27, "DU/2003/1652"⟩, ⟨93, "DU/2002/1360"⟩, ⟨96, "DU/2002/1360"⟩, ⟨260, "DU/1960/168"⟩, ⟨269, "DU/2004/41"⟩, ⟨269, "DU/1994/414"⟩, ⟨277, "DU/2002/1360"⟩, ⟨277, "DU/2003/718"⟩, ⟨277, "DU/2003/1652"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2003/2016"⟩, ⟨27, "DU/2003/1188"⟩, ⟨27, "DU/2003/2275"⟩, ⟨27, "DU/2004/631"⟩, ⟨269, "DU/2003/2016"⟩, ⟨277, "DU/2003/1188"⟩, ⟨277, "DU/2003/2275"⟩, ⟨277, "DU/2004/631"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_881
