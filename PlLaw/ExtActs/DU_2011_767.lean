import PlLaw.Ext

/-! DU/2011/767: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_767
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/210" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1848" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/551" => .obowiazujacy
  | "DU/2006/1077" => .obowiazujacy
  | "DU/2010/66" => .obowiazujacy
  | "DU/2011/622" => .obowiazujacy
  | "DU/2011/764" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/553"⟩, ⟨4, "DU/1982/210"⟩, ⟨5, "DU/2000/1037"⟩, ⟨6, "DU/2010/66"⟩, ⟨7, "DU/2005/551"⟩, ⟨7, "DU/2005/1538"⟩, ⟨7, "DU/2006/1077"⟩, ⟨8, "DU/2006/1077"⟩, ⟨9, "DU/2011/622"⟩, ⟨9, "DU/2011/764"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2003/1848"⟩, ⟨6, "DU/2003/1151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_767
