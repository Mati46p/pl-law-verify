import PlLaw.Ext

/-! DU/2017/2056: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2056
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/639" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2016/1478" => .uchylony
  | "DU/2016/1863" => .uchylony
  | "DU/2016/1888" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1954" => .obowiazujacy
  | "DU/2016/1987" => .uchylony
  | "DU/2016/2032" => .uchylony
  | "DU/2016/2255" => .obowiazujacy
  | "DU/2017/1063" => .uchylony
  | "DU/2017/1257" => .uchylony
  | "DU/2017/1289" => .uchylony
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/519" => .uchylony
  | "DU/2017/785" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1948"⟩, ⟨0, "DU/2016/2255"⟩, ⟨0, "DU/2013/888"⟩, ⟨72, "DU/1991/350"⟩, ⟨75, "DU/1992/86"⟩, ⟨78, "DU/1996/622"⟩, ⟨87, "DU/2001/25"⟩, ⟨88, "DU/2001/627"⟩, ⟨89, "DU/2001/639"⟩, ⟨96, "DU/2016/1954"⟩, ⟨96, "DU/2017/785"⟩, ⟨96, "DU/2017/1566"⟩, ⟨96, "DU/2013/21"⟩, ⟨110, "DU/2015/1688"⟩, ⟨112, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1863"⟩, ⟨72, "DU/2016/2032"⟩, ⟨75, "DU/2016/1888"⟩, ⟨78, "DU/2017/1289"⟩, ⟨87, "DU/2017/1063"⟩, ⟨88, "DU/2017/519"⟩, ⟨89, "DU/2016/1478"⟩, ⟨96, "DU/2016/1987"⟩, ⟨112, "DU/2017/1257"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2056
