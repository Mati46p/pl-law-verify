import PlLaw.Ext

/-! DU/2011/781: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_781
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2009/1176" => .obowiazujacy
  | "DU/2009/711" => .uchylony
  | "DU/2010/1724" => .obowiazujacy
  | "DU/2010/943" => .uchylony
  | "DU/2011/397" => .uchylony
  | "DU/2011/585" => .obowiazujacy
  | "DU/2011/622" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/939"⟩, ⟨9, "DU/2011/585"⟩, ⟨9, "DU/2011/622"⟩, ⟨9, "DU/1992/86"⟩, ⟨12, "DU/2009/1176"⟩, ⟨12, "DU/2010/1724"⟩, ⟨17, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2002/665"⟩, ⟨9, "DU/2011/397"⟩, ⟨12, "DU/2009/711"⟩, ⟨12, "DU/2010/943"⟩, ⟨12, "DU/1995/18"⟩, ⟨17, "DU/2005/60"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_781
