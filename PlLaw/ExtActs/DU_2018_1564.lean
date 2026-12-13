import PlLaw.Ext

/-! DU/2018/1564: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1564
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/627" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1356" => .obowiazujacy
  | "DU/2018/1479" => .obowiazujacy
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/799" => .uchylony
  | "DU/2018/992" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1356"⟩, ⟨0, "DU/2018/1479"⟩, ⟨0, "DU/2001/627"⟩, ⟨1, "DU/2018/1000"⟩, ⟨1, "DU/2018/1479"⟩, ⟨1, "DU/2018/1544"⟩, ⟨1, "DU/2013/21"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/799"⟩, ⟨1, "DU/2018/992"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1564
