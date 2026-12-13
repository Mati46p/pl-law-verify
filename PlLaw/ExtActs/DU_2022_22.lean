import PlLaw.Ext

/-! DU/2022/22: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_22
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/2020/2027" => .uchylony
  | "DU/2021/1236" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/2054" => .obowiazujacy
  | "DU/2021/472" => .obowiazujacy
  | "DU/2021/53" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/1598"⟩, ⟨0, "DU/1997/938"⟩, ⟨1, "DU/2021/472"⟩, ⟨1, "DU/2021/1236"⟩, ⟨1, "DU/2021/2054"⟩, ⟨1, "DU/1997/557"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/2027"⟩, ⟨1, "DU/2021/53"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_22
