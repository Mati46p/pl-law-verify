import PlLaw.Ext

/-! DU/2011/1386: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1386
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/939" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2025/525" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2009/1240"⟩, ⟨12, "DU/2003/873"⟩, ⟨13, "DU/2018/646"⟩, ⟨14, "DU/2010/618"⟩, ⟨44, "DU/2003/873"⟩, ⟨45, "DU/2009/1240"⟩, ⟨105, "DU/2015/1240"⟩, ⟨118, "DU/1997/939"⟩, ⟨146, "DU/2009/1240"⟩, ⟨148, "DU/2009/1240"⟩, ⟨176, "DU/2025/525"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1386
