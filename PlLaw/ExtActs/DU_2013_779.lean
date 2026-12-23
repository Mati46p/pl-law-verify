import PlLaw.Ext

/-! DU/2013/779: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_779
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2004/1529" => .uchylony
  | "DU/2008/856" => .uchylony
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2009/767" => .uchylony
  | "DU/2010/1326" => .obowiazujacy
  | "DU/2010/679" => .uchylony
  | "DU/2011/1038" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/1708"⟩, ⟨0, "DU/2011/654"⟩, ⟨0, "DU/2011/657"⟩, ⟨3, "DU/2010/1326"⟩, ⟨3, "DU/1991/27"⟩, ⟨10, "DU/2011/657"⟩, ⟨10, "DU/1991/179"⟩, ⟨26, "DU/2011/1038"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2009/767"⟩, ⟨10, "DU/2008/856"⟩, ⟨10, "DU/2010/679"⟩, ⟨17, "DU/2004/1529"⟩, ⟨17, "DU/2001/1083"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_779
