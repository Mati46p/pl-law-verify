import PlLaw.Ext

/-! DU/2004/41: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_41
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1672" => .uchylony
  | "DU/2002/2060" => .obowiazujacy
  | "DU/2003/1502" => .uchylony
  | "DU/2003/1652" => .obowiazujacy
  | "DU/2003/1936" => .obowiazujacy
  | "DU/2003/2016" => .uchylony
  | "DU/2003/2049" => .obowiazujacy
  | "DU/2003/2278" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/1652"⟩, ⟨0, "DU/1991/131"⟩, ⟨22, "DU/1994/414"⟩, ⟨30, "DU/2002/2060"⟩, ⟨30, "DU/2003/1936"⟩, ⟨34, "DU/2001/43"⟩, ⟨34, "DU/2001/1085"⟩, ⟨34, "DU/2003/2049"⟩, ⟨37, "DU/2003/717"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2003/1502"⟩, ⟨22, "DU/2003/2016"⟩, ⟨30, "DU/2000/1156"⟩, ⟨30, "DU/2003/2278"⟩, ⟨34, "DU/2002/1672"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_41
