import PlLaw.Ext

/-! DU/2016/1010: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1010
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2009/458" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2012/361" => .uchylony
  | "DU/2012/572" => .uchylony
  | "DU/2014/1198" => .obowiazujacy
  | "DU/2014/191" => .uchylony
  | "DU/2014/382" => .uchylony
  | "DU/2015/1268" => .obowiazujacy
  | "DU/2015/1418" => .obowiazujacy
  | "DU/2015/1707" => .obowiazujacy
  | "DU/2015/2156" => .uchylony
  | "DU/2015/357" => .obowiazujacy
  | "DU/2015/45" => .uchylony
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/35" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2016/668" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/35"⟩, ⟨0, "DU/2016/64"⟩, ⟨0, "DU/2016/195"⟩, ⟨0, "DU/2016/668"⟩, ⟨0, "DU/1991/425"⟩, ⟨187, "DU/2014/1198"⟩, ⟨187, "DU/2015/357"⟩, ⟨187, "DU/2015/1268"⟩, ⟨187, "DU/2015/1418"⟩, ⟨187, "DU/2016/668"⟩, ⟨187, "DU/1982/19"⟩, ⟨190, "DU/1991/350"⟩, ⟨194, "DU/2011/814"⟩, ⟨206, "DU/2016/64"⟩, ⟨207, "DU/2016/35"⟩, ⟨207, "DU/2016/668"⟩, ⟨245, "DU/2009/458"⟩, ⟨261, "DU/2015/1418"⟩, ⟨261, "DU/2015/1707"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/2156"⟩, ⟨187, "DU/2014/191"⟩, ⟨190, "DU/2012/361"⟩, ⟨193, "DU/2012/572"⟩, ⟨193, "DU/2005/1365"⟩, ⟨194, "DU/2015/45"⟩, ⟨261, "DU/2014/382"⟩, ⟨261, "DU/1982/228"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1010
