import PlLaw.Ext

/-! DU/2022/2015: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2015
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/55" => .obowiazujacy
  | "DU/2001/353" => .obowiazujacy
  | "DU/2006/1539" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/623" => .obowiazujacy
  | "DU/2022/2014" => .obowiazujacy
  | "DU/2022/24" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1539"⟩, ⟨42, "DU/2001/353"⟩, ⟨79, "DU/2016/1947"⟩, ⟨84, "DU/2017/623"⟩, ⟨85, "DU/2022/24"⟩, ⟨105, "DU/2022/2014"⟩, ⟨122, "DU/2009/11"⟩, ⟨124, "DU/2009/11"⟩, ⟨125, "DU/2009/11"⟩, ⟨129, "DU/1996/55"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2015
