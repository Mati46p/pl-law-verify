import PlLaw.Ext

/-! DU/2015/1376: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1376
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/152" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2010/679" => .uchylony
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2012/572" => .uchylony
  | "DU/2014/1435" => .uchylony
  | "DU/2015/464" => .uchylony
  | "DU/2015/618" => .uchylony
  | "DU/2015/788" => .obowiazujacy
  | "DU/2015/876" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨39, "DU/2015/788"⟩, ⟨39, "DU/2015/905"⟩, ⟨39, "DU/2011/654"⟩, ⟨40, "DU/1997/152"⟩, ⟨40, "DU/2011/1039"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨18, "DU/2015/876"⟩, ⟨18, "DU/2010/679"⟩, ⟨28, "DU/2010/679"⟩, ⟨39, "DU/2015/618"⟩, ⟨40, "DU/2012/572"⟩, ⟨40, "DU/2015/464"⟩, ⟨40, "DU/2014/1435"⟩, ⟨40, "DU/2005/1365"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1376
