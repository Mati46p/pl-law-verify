import PlLaw.Ext

/-! DU/2023/1463: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1463
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2005/1459" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2018/1540" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/95"⟩, ⟨1, "DU/1995/654"⟩, ⟨22, "DU/1997/741"⟩, ⟨39, "DU/2000/959"⟩, ⟨44, "DU/1991/464"⟩, ⟨47, "DU/2001/27"⟩, ⟨48, "DU/2005/1459"⟩, ⟨57, "DU/2006/1844"⟩, ⟨120, "DU/2015/1322"⟩, ⟨121, "DU/2018/1540"⟩, ⟨122, "DU/1995/654"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1463
