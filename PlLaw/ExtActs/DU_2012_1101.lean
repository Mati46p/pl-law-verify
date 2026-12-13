import PlLaw.Ext

/-! DU/2012/1101: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1101
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/445" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/2217" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2008/848" => .uchylony
  | "DU/2009/1739" => .uchylony
  | "DU/2010/594" => .uchylony
  | "DU/2010/759" => .uchylony
  | "DU/2011/389" => .obowiazujacy
  | "DU/2012/270" => .uchylony
  | "DU/2012/461" => .uchylony
  | "DU/2012/749" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/555"⟩, ⟨2, "DU/1960/168"⟩, ⟨3, "DU/1997/926"⟩, ⟨4, "DU/2001/1148"⟩, ⟨5, "DU/2002/1270"⟩, ⟨12, "DU/2005/1398"⟩, ⟨21, "DU/2004/2702"⟩, ⟨21, "DU/2011/389"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2012/461"⟩, ⟨1, "DU/1967/220"⟩, ⟨2, "DU/2000/1071"⟩, ⟨3, "DU/2012/749"⟩, ⟨4, "DU/2008/848"⟩, ⟨5, "DU/2012/270"⟩, ⟨8, "DU/2003/2217"⟩, ⟨9, "DU/2010/759"⟩, ⟨9, "DU/2004/177"⟩, ⟨12, "DU/2010/594"⟩, ⟨21, "DU/1950/445"⟩, ⟨21, "DU/2009/1739"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1101
