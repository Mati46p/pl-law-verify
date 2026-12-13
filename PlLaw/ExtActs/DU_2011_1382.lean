import PlLaw.Ext

/-! DU/2011/1382: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1382
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2007/1700" => .uchylony
  | "DU/2008/1112" => .obowiazujacy
  | "DU/2008/291" => .uchylony
  | "DU/2010/1427" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/464"⟩, ⟨53, "DU/1991/24"⟩, ⟨54, "DU/2003/592"⟩, ⟨54, "DU/2008/1112"⟩, ⟨54, "DU/2010/725"⟩, ⟨54, "DU/2010/1427"⟩, ⟨68, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2007/1700"⟩, ⟨53, "DU/2008/291"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1382
