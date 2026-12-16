import PlLaw.Ext

/-! DU/2016/960: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_960
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1996/55" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2002/2052" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/419" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2012/742" => .obowiazujacy
  | "DU/2015/1066" => .obowiazujacy
  | "DU/2015/1087" => .obowiazujacy
  | "DU/2015/788" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/654"⟩, ⟨89, "DU/1974/141"⟩, ⟨94, "DU/1989/155"⟩, ⟨95, "DU/1990/179"⟩, ⟨96, "DU/1990/462"⟩, ⟨97, "DU/1991/400"⟩, ⟨98, "DU/1994/535"⟩, ⟨101, "DU/1996/55"⟩, ⟨102, "DU/1997/152"⟩, ⟨103, "DU/1997/43"⟩, ⟨104, "DU/1999/636"⟩, ⟨109, "DU/2001/1070"⟩, ⟨110, "DU/2001/1381"⟩, ⟨111, "DU/2002/676"⟩, ⟨114, "DU/2004/535"⟩, ⟨116, "DU/2004/2135"⟩, ⟨123, "DU/2006/710"⟩, ⟨124, "DU/2006/708"⟩, ⟨125, "DU/2006/1410"⟩, ⟨126, "DU/2009/419"⟩, ⟨127, "DU/2009/417"⟩, ⟨133, "DU/2008/1570"⟩, ⟨134, "DU/2010/523"⟩, ⟨135, "DU/2012/742"⟩, ⟨136, "DU/2015/788"⟩, ⟨137, "DU/2015/1066"⟩, ⟨140, "DU/2015/1087"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨105, "DU/2001/298"⟩, ⟨106, "DU/2001/1083"⟩, ⟨112, "DU/2002/2052"⟩, ⟨113, "DU/2003/1750"⟩, ⟨115, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_960
