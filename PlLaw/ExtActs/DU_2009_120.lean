import PlLaw.Ext

/-! DU/2009/120: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_120
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/85" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2001/1798" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/763" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2003/2217" => .uchylony
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1712" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2416" => .uchylony
  | "DU/2005/1496" => .uchylony
  | "DU/2005/1997" => .uchylony
  | "DU/2005/267" => .uchylony
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/993" => .uchylony
  | "DU/2007/1238" => .obowiazujacy
  | "DU/2007/277" => .uchylony
  | "DU/2007/450" => .uchylony
  | "DU/2007/74" => .uchylony
  | "DU/2008/1027" => .uchylony
  | "DU/2008/857" => .uchylony
  | "DU/2009/33" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨104, "DU/1990/179"⟩, ⟨105, "DU/1990/462"⟩, ⟨108, "DU/2009/33"⟩, ⟨108, "DU/1997/152"⟩, ⟨109, "DU/1998/887"⟩, ⟨112, "DU/1999/636"⟩, ⟨113, "DU/2007/1238"⟩, ⟨113, "DU/2008/1319"⟩, ⟨113, "DU/2000/959"⟩, ⟨117, "DU/2001/763"⟩, ⟨117, "DU/2001/1798"⟩, ⟨118, "DU/2002/1673"⟩, ⟨119, "DU/2003/873"⟩, ⟨121, "DU/2004/2135"⟩, ⟨122, "DU/2006/1635"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/2416"⟩, ⟨0, "DU/1967/220"⟩, ⟨97, "DU/2006/993"⟩, ⟨97, "DU/1974/85"⟩, ⟨104, "DU/2007/277"⟩, ⟨105, "DU/2005/1997"⟩, ⟨108, "DU/2008/857"⟩, ⟨109, "DU/2007/74"⟩, ⟨112, "DU/2005/267"⟩, ⟨113, "DU/2007/450"⟩, ⟨114, "DU/2004/1712"⟩, ⟨114, "DU/2001/298"⟩, ⟨120, "DU/2003/2217"⟩, ⟨120, "DU/2005/1496"⟩, ⟨121, "DU/2008/1027"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_120
