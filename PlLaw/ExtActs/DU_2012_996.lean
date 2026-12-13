import PlLaw.Ext

/-! DU/2012/996: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_996
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2003/262" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2007/1322" => .uchylony
  | "DU/2009/1232" => .uchylony
  | "DU/2010/1652" => .obowiazujacy
  | "DU/2010/66" => .obowiazujacy
  | "DU/2011/1054" => .uchylony
  | "DU/2011/1401" => .obowiazujacy
  | "DU/2011/397" => .uchylony
  | "DU/2011/585" => .obowiazujacy
  | "DU/2011/604" => .uchylony
  | "DU/2012/361" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2010/1652"⟩, ⟨2, "DU/2011/585"⟩, ⟨2, "DU/1991/350"⟩, ⟨2, "DU/1992/86"⟩, ⟨2, "DU/1997/602"⟩, ⟨3, "DU/2003/262"⟩, ⟨4, "DU/2011/1401"⟩, ⟨6, "DU/2011/641"⟩, ⟨49, "DU/2010/66"⟩, ⟨51, "DU/1991/350"⟩, ⟨51, "DU/2010/1652"⟩, ⟨343, "DU/2004/535"⟩, ⟨343, "DU/1992/86"⟩, ⟨343, "DU/1991/350"⟩, ⟨343, "DU/2010/1652"⟩, ⟨343, "DU/2011/585"⟩, ⟨343, "DU/2001/1371"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2012/361"⟩, ⟨2, "DU/2011/397"⟩, ⟨2, "DU/2011/1054"⟩, ⟨5, "DU/2007/1322"⟩, ⟨49, "DU/2003/1151"⟩, ⟨96, "DU/2009/1232"⟩, ⟨96, "DU/2011/604"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_996
