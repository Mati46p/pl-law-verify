import PlLaw.Ext

/-! DU/2015/1240: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1240
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/235" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2025/1661" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1991/234"⟩, ⟨75, "DU/2025/1661"⟩, ⟨107, "DU/1991/234"⟩, ⟨113, "DU/1991/235"⟩, ⟨113, "DU/1989/92"⟩, ⟨114, "DU/1991/234"⟩, ⟨123, "DU/1964/296"⟩, ⟨150, "DU/1974/141"⟩, ⟨264, "DU/1991/236"⟩, ⟨270, "DU/1991/236"⟩, ⟨293, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨353, "DU/2001/1080"⟩, ⟨354, "DU/2001/1080"⟩, ⟨357, "DU/2001/1080"⟩, ⟨358, "DU/2001/1080"⟩, ⟨359, "DU/2001/1080"⟩, ⟨361, "DU/2001/1080"⟩, ⟨412, "DU/2001/1080"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1240
