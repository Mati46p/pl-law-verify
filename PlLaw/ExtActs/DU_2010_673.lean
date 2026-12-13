import PlLaw.Ext

/-! DU/2010/673: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_673
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1991/287" => .obowiazujacy
  | "DU/1994/323" => .obowiazujacy
  | "DU/1994/324" => .obowiazujacy
  | "DU/1995/479" => .obowiazujacy
  | "DU/1995/480" => .obowiazujacy
  | "DU/1995/481" => .obowiazujacy
  | "DU/1995/482" => .obowiazujacy
  | "DU/1997/251" => .obowiazujacy
  | "DU/1997/252" => .obowiazujacy
  | "DU/1997/253" => .obowiazujacy
  | "DU/1997/254" => .obowiazujacy
  | "DU/1998/375" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/623" => .obowiazujacy
  | "DU/2005/1965" => .uchylony
  | "DU/2009/817" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/622"⟩, ⟨5, "DU/2009/817"⟩, ⟨5, "DU/1989/155"⟩, ⟨6, "DU/1989/154"⟩, ⟨7, "DU/1991/287"⟩, ⟨8, "DU/1994/323"⟩, ⟨9, "DU/1994/324"⟩, ⟨9, "DU/1998/375"⟩, ⟨9, "DU/1998/668"⟩, ⟨9, "DU/2004/623"⟩, ⟨10, "DU/1995/479"⟩, ⟨11, "DU/1995/480"⟩, ⟨12, "DU/1995/481"⟩, ⟨13, "DU/1995/482"⟩, ⟨14, "DU/1997/251"⟩, ⟨14, "DU/1998/375"⟩, ⟨14, "DU/1998/668"⟩, ⟨14, "DU/2004/623"⟩, ⟨15, "DU/1997/252"⟩, ⟨16, "DU/1997/253"⟩, ⟨17, "DU/1997/254"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/2005/1965"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_673
