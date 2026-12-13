import PlLaw.Ext

/-! DU/2017/961: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_961
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1987/127" => .uchylony
  | "DU/1996/722" => .obowiazujacy
  | "DU/2003/1188" => .uchylony
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2008/1056" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1387" => .uchylony
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/438" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/1111"⟩, ⟨5, "DU/2016/2260"⟩, ⟨6, "DU/2005/1111"⟩, ⟨7, "DU/2005/1111"⟩, ⟨8, "DU/1996/722"⟩, ⟨8, "DU/2008/1056"⟩, ⟨8, "DU/2012/1529"⟩, ⟨9, "DU/2005/1111"⟩, ⟨10, "DU/2005/1111"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/438"⟩, ⟨5, "DU/2015/1387"⟩, ⟨5, "DU/1987/127"⟩, ⟨8, "DU/2003/1188"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_961
