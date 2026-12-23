import PlLaw.Ext

/-! DU/2006/1828: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1828
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/31" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/2000/1118" => .obowiazujacy
  | "DU/2002/361" => .obowiazujacy
  | "DU/2003/1115" => .uchylony
  | "DU/2003/1966" => .uchylony
  | "DU/2004/2157" => .obowiazujacy
  | "DU/2004/532" => .uchylony
  | "DU/2005/2104" => .uchylony
  | "DU/2005/788" => .obowiazujacy
  | "DU/2006/1011" => .obowiazujacy
  | "DU/2006/1601" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/1775" => .obowiazujacy
  | "DU/2006/844" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1601"⟩, ⟨0, "DU/2006/1635"⟩, ⟨0, "DU/2006/1775"⟩, ⟨0, "DU/1991/31"⟩, ⟨39, "DU/2004/2157"⟩, ⟨39, "DU/2005/786"⟩, ⟨39, "DU/2006/385"⟩, ⟨39, "DU/1996/32"⟩, ⟨40, "DU/2005/788"⟩, ⟨40, "DU/2000/1118"⟩, ⟨43, "DU/2002/361"⟩, ⟨43, "DU/2002/1087"⟩, ⟨43, "DU/2006/1826"⟩, ⟨44, "DU/2006/1011"⟩, ⟨44, "DU/2006/1635"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2006/844"⟩, ⟨39, "DU/2003/1115"⟩, ⟨40, "DU/2004/532"⟩, ⟨44, "DU/2003/1966"⟩, ⟨44, "DU/2005/2104"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1828
