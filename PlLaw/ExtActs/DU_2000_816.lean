import PlLaw.Ext

/-! DU/2000/816: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_816
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1992/341" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1061" => .uchylony
  | "DU/1998/650" => .uchylony
  | "DU/1999/572" => .uchylony
  | "DU/1999/928" => .uchylony
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/117" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/270" => .uchylony
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/946"⟩, ⟨0, "DU/2000/117"⟩, ⟨80, "DU/2000/703"⟩, ⟨80, "DU/1991/350"⟩, ⟨81, "DU/1999/931"⟩, ⟨93, "DU/2000/136"⟩, ⟨93, "DU/2000/718"⟩, ⟨93, "DU/1997/943"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/650"⟩, ⟨0, "DU/1998/1014"⟩, ⟨0, "DU/1998/1061"⟩, ⟨0, "DU/1992/341"⟩, ⟨80, "DU/2000/176"⟩, ⟨80, "DU/2000/270"⟩, ⟨81, "DU/1999/572"⟩, ⟨81, "DU/1991/442"⟩, ⟨93, "DU/1999/928"⟩, ⟨93, "DU/2000/489"⟩, ⟨93, "DU/2000/550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_816
