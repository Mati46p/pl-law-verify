import PlLaw.Ext

/-! DU/2010/1307: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1307
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1987/123" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/643" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/69" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/147" => .uchylony
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2007/162" => .obowiazujacy
  | "DU/2008/1345" => .obowiazujacy
  | "DU/2008/848" => .uchylony
  | "DU/2010/1016" => .obowiazujacy
  | "DU/2010/1043" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/594" => .uchylony
  | "DU/2010/651" => .uchylony
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/69"⟩, ⟨0, "DU/2008/1345"⟩, ⟨0, "DU/2010/1228"⟩, ⟨5, "DU/1964/296"⟩, ⟨13, "DU/2007/162"⟩, ⟨13, "DU/2010/1228"⟩, ⟨13, "DU/1987/123"⟩, ⟨14, "DU/1997/555"⟩, ⟨22, "DU/2010/675"⟩, ⟨22, "DU/2010/963"⟩, ⟨22, "DU/2010/1043"⟩, ⟨22, "DU/1997/741"⟩, ⟨25, "DU/2001/1148"⟩, ⟨26, "DU/2002/1270"⟩, ⟨38, "DU/2010/1016"⟩, ⟨38, "DU/2005/1398"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/2001/147"⟩, ⟨18, "DU/1997/643"⟩, ⟨22, "DU/2010/651"⟩, ⟨25, "DU/2008/848"⟩, ⟨37, "DU/2002/2052"⟩, ⟨38, "DU/2010/594"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1307
