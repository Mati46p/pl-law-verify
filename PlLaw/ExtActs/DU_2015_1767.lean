import PlLaw.Ext

/-! DU/2015/1767: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1767
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/2003/595" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/491" => .uchylony
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2012/361" => .uchylony
  | "DU/2012/572" => .uchylony
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/1852" => .uchylony
  | "DU/2014/851" => .uchylony
  | "DU/2014/94" => .uchylony
  | "DU/2015/1082" => .uchylony
  | "DU/2015/1095" => .uchylony
  | "DU/2015/1268" => .obowiazujacy
  | "DU/2015/1308" => .obowiazujacy
  | "DU/2015/149" => .uchylony
  | "DU/2015/249" => .obowiazujacy
  | "DU/2015/562" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨6, "DU/1992/86"⟩, ⟨12, "DU/2015/249"⟩, ⟨14, "DU/2015/1308"⟩, ⟨23, "DU/2010/618"⟩, ⟨28, "DU/2015/1268"⟩, ⟨28, "DU/2010/619"⟩, ⟨39, "DU/2013/1650"⟩, ⟨40, "DU/2014/1146"⟩, ⟨55, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2012/361"⟩, ⟨6, "DU/2014/851"⟩, ⟨12, "DU/2014/1852"⟩, ⟨12, "DU/2003/595"⟩, ⟨13, "DU/2015/149"⟩, ⟨13, "DU/2004/1001"⟩, ⟨14, "DU/2015/562"⟩, ⟨14, "DU/2005/491"⟩, ⟨22, "DU/2012/572"⟩, ⟨22, "DU/2005/1365"⟩, ⟨23, "DU/2015/1095"⟩, ⟨28, "DU/2015/1082"⟩, ⟨55, "DU/2014/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1767
