import PlLaw.Ext

/-! DU/2018/398: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_398
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/42" => .obowiazujacy
  | "DU/1996/703" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/110" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/551" => .obowiazujacy
  | "DU/2006/1077" => .obowiazujacy
  | "DU/2006/1121" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/769"⟩, ⟨37, "DU/2003/535"⟩, ⟨62, "DU/1964/93"⟩, ⟨66, "DU/1964/296"⟩, ⟨106, "DU/1983/173"⟩, ⟨107, "DU/1991/91"⟩, ⟨112, "DU/1991/350"⟩, ⟨115, "DU/1992/86"⟩, ⟨116, "DU/1994/591"⟩, ⟨123, "DU/1996/42"⟩, ⟨124, "DU/1996/703"⟩, ⟨131, "DU/1997/926"⟩, ⟨132, "DU/1998/887"⟩, ⟨133, "DU/2000/580"⟩, ⟨136, "DU/2000/1037"⟩, ⟨149, "DU/2002/110"⟩, ⟨150, "DU/2002/1007"⟩, ⟨155, "DU/2003/535"⟩, ⟨169, "DU/2005/551"⟩, ⟨171, "DU/2005/1398"⟩, ⟨172, "DU/2006/1121"⟩, ⟨173, "DU/1997/769"⟩, ⟨175, "DU/2006/1077"⟩, ⟨175, "DU/1964/93"⟩, ⟨175, "DU/1964/296"⟩, ⟨177, "DU/2015/978"⟩, ⟨179, "DU/1964/93"⟩, ⟨183, "DU/2015/1274"⟩, ⟨184, "DU/2017/1089"⟩, ⟨227, "DU/1964/93"⟩, ⟨227, "DU/1991/350"⟩, ⟨227, "DU/1996/42"⟩, ⟨227, "DU/1997/926"⟩, ⟨227, "DU/2002/110"⟩, ⟨227, "DU/2005/1398"⟩, ⟨227, "DU/2015/978"⟩, ⟨227, "DU/1997/769"⟩, ⟨227, "DU/2000/1037"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨103, "DU/1967/220"⟩, ⟨166, "DU/2004/1807"⟩, ⟨227, "DU/1967/220"⟩, ⟨227, "DU/2001/679"⟩, ⟨227, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_398
