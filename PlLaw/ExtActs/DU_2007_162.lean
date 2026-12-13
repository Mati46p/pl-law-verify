import PlLaw.Ext

/-! DU/2007/162: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_162
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/2000/553" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1326" => .uchylony
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1914" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/1832" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/711" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1592"⟩, ⟨0, "DU/2006/1832"⟩, ⟨67, "DU/1998/1016"⟩, ⟨67, "DU/1999/360"⟩, ⟨67, "DU/2000/553"⟩, ⟨67, "DU/2002/676"⟩, ⟨67, "DU/2002/1271"⟩, ⟨67, "DU/2005/567"⟩, ⟨67, "DU/2005/1398"⟩, ⟨67, "DU/2005/1914"⟩, ⟨67, "DU/2006/708"⟩, ⟨67, "DU/2006/711"⟩, ⟨67, "DU/2006/1592"⟩, ⟨70, "DU/2006/1592"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨67, "DU/2003/1326"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_162
