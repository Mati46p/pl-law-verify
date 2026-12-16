import PlLaw.Ext

/-! DU/2010/1395: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1395
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/515" => .uchylony
  | "DU/2005/1342" => .uchylony
  | "DU/2005/89" => .obowiazujacy
  | "DU/2010/1395" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2023/1914" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2010/1395"⟩, ⟨0, "DU/2023/1914"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2010/1395"⟩, ⟨3, "DU/2023/1914"⟩, ⟨116, "DU/2005/89"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨116, "DU/2004/515"⟩, ⟨116, "DU/2005/1342"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1395
