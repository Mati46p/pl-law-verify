import PlLaw.Ext

/-! DU/2010/616: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_616
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2006/631" => .uchylony
  | "DU/2007/1655" => .uchylony
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1706" => .obowiazujacy
  | "DU/2010/146" => .obowiazujacy
  | "DU/2010/473" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2010/617" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2010/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2009/1240"⟩, ⟨3, "DU/2010/146"⟩, ⟨52, "DU/1974/141"⟩, ⟨53, "DU/2008/1505"⟩, ⟨53, "DU/2009/1241"⟩, ⟨53, "DU/2009/1706"⟩, ⟨120, "DU/1974/141"⟩, ⟨161, "DU/1974/141"⟩, ⟨169, "DU/2001/1198"⟩, ⟨174, "DU/1964/93"⟩, ⟨187, "DU/1964/93"⟩, ⟨212, "DU/2010/617"⟩, ⟨214, "DU/2003/873"⟩, ⟨220, "DU/1994/83"⟩, ⟨257, "DU/2010/618"⟩, ⟨258, "DU/2010/619"⟩, ⟨260, "DU/2008/730"⟩, ⟨260, "DU/2010/473"⟩, ⟨338, "DU/2009/1240"⟩, ⟨340, "DU/2009/1240"⟩, ⟨343, "DU/2009/1240"⟩, ⟨354, "DU/2010/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/2010/615"⟩, ⟨102, "DU/2010/615"⟩, ⟨144, "DU/2010/615"⟩, ⟨148, "DU/2010/615"⟩, ⟨195, "DU/2010/615"⟩, ⟨207, "DU/2010/615"⟩, ⟨220, "DU/2006/631"⟩, ⟨254, "DU/2010/615"⟩, ⟨255, "DU/2010/615"⟩, ⟨256, "DU/2010/615"⟩, ⟨264, "DU/2010/615"⟩, ⟨352, "DU/2007/1655"⟩, ⟨352, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_616
