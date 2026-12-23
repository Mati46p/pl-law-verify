import PlLaw.Ext

/-! DU/2001/42: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_42
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/2006/1043"⟩, ⟨13, "DU/2013/1650"⟩, ⟨15, "DU/2013/1650"⟩, ⟨16, "DU/2013/1650"⟩, ⟨18, "DU/2013/1650"⟩, ⟨20, "DU/2013/1650"⟩, ⟨21, "DU/2013/1650"⟩, ⟨24, "DU/1994/414"⟩, ⟨115, "DU/1960/168"⟩, ⟨184, "DU/2016/65"⟩, ⟨185, "DU/2016/65"⟩, ⟨204, "DU/2013/1650"⟩, ⟨286, "DU/2018/1668"⟩, ⟨317, "DU/2013/1650"⟩, ⟨336, "DU/2016/65"⟩, ⟨340, "DU/2016/65"⟩, ⟨412, "DU/1974/141"⟩, ⟨457, "DU/1964/296"⟩, ⟨475, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_42
