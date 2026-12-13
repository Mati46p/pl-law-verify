import PlLaw.Ext

/-! DU/2016/1933: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1933
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2010/615" => .uchylony
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2012/361" => .uchylony
  | "DU/2014/1620" => .uchylony
  | "DU/2015/1268" => .obowiazujacy
  | "DU/2015/1767" => .obowiazujacy
  | "DU/2015/249" => .obowiazujacy
  | "DU/2015/613" => .uchylony
  | "DU/2016/1020" => .obowiazujacy
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/1311" => .obowiazujacy
  | "DU/2016/154" => .uchylony
  | "DU/2016/1842" => .uchylony
  | "DU/2016/1888" => .uchylony
  | "DU/2016/1926" => .obowiazujacy
  | "DU/2016/572" => .uchylony
  | "DU/2016/672" => .uchylony
  | "DU/2016/831" => .obowiazujacy
  | "DU/2016/888" => .obowiazujacy
  | "DU/2016/900" => .uchylony
  | "DU/2016/903" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨11, "DU/2016/1926"⟩, ⟨11, "DU/1992/86"⟩, ⟨21, "DU/2016/888"⟩, ⟨22, "DU/1997/926"⟩, ⟨23, "DU/2016/831"⟩, ⟨23, "DU/2016/903"⟩, ⟨23, "DU/2016/1250"⟩, ⟨23, "DU/2016/1427"⟩, ⟨23, "DU/2001/627"⟩, ⟨36, "DU/2016/1250"⟩, ⟨36, "DU/2010/616"⟩, ⟨39, "DU/2016/1311"⟩, ⟨39, "DU/2010/619"⟩, ⟨45, "DU/2015/249"⟩, ⟨45, "DU/2015/1268"⟩, ⟨45, "DU/2016/1020"⟩, ⟨45, "DU/2016/1311"⟩, ⟨46, "DU/2015/1767"⟩, ⟨46, "DU/2016/1311"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/361"⟩, ⟨11, "DU/2016/1888"⟩, ⟨21, "DU/2016/154"⟩, ⟨21, "DU/1996/493"⟩, ⟨22, "DU/2015/613"⟩, ⟨23, "DU/2016/672"⟩, ⟨26, "DU/2016/1842"⟩, ⟨26, "DU/2005/1365"⟩, ⟨36, "DU/2016/900"⟩, ⟨39, "DU/2016/572"⟩, ⟨45, "DU/2014/1620"⟩, ⟨45, "DU/2010/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1933
