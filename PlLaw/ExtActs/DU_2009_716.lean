import PlLaw.Ext

/-! DU/2009/716: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_716
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1997/555" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1712" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/65" => .uchylony
  | "DU/2005/1997" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2007/162" => .obowiazujacy
  | "DU/2007/277" => .uchylony
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/553" => .obowiazujacy
  | "DU/2009/59" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨102, "DU/1990/179"⟩, ⟨110, "DU/1990/462"⟩, ⟨116, "DU/1997/555"⟩, ⟨120, "DU/2001/1353"⟩, ⟨127, "DU/2002/676"⟩, ⟨130, "DU/2003/535"⟩, ⟨131, "DU/2006/708"⟩, ⟨132, "DU/2006/709"⟩, ⟨132, "DU/2006/1592"⟩, ⟨132, "DU/2007/162"⟩, ⟨136, "DU/2007/590"⟩, ⟨136, "DU/2009/59"⟩, ⟨136, "DU/2009/553"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/1800"⟩, ⟨102, "DU/2007/277"⟩, ⟨110, "DU/2005/1997"⟩, ⟨113, "DU/2004/65"⟩, ⟨113, "DU/1991/442"⟩, ⟨119, "DU/2004/1712"⟩, ⟨119, "DU/2001/298"⟩, ⟨139, "DU/2000/852"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_716
