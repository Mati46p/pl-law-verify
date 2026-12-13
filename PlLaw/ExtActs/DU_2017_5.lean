import PlLaw.Ext

/-! DU/2017/5: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_5
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/76" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2015/1419" => .obowiazujacy
  | "DU/2015/1551" => .uchylony
  | "DU/2015/1888" => .obowiazujacy
  | "DU/2015/308" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/378" => .obowiazujacy
  | "DU/2015/807" => .uchylony
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/1387" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1605" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1954" => .obowiazujacy
  | "DU/2016/2037" => .uchylony
  | "DU/2016/337" => .obowiazujacy
  | "DU/2016/383" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/349"⟩, ⟨0, "DU/2015/1888"⟩, ⟨0, "DU/2016/337"⟩, ⟨0, "DU/2016/1579"⟩, ⟨35, "DU/2015/1419"⟩, ⟨35, "DU/2016/1605"⟩, ⟨35, "DU/2004/76"⟩, ⟨36, "DU/2016/1250"⟩, ⟨36, "DU/2016/1948"⟩, ⟨36, "DU/2016/1954"⟩, ⟨36, "DU/2006/1658"⟩, ⟨37, "DU/2016/1579"⟩, ⟨37, "DU/2007/427"⟩, ⟨40, "DU/2016/337"⟩, ⟨40, "DU/2016/1579"⟩, ⟨49, "DU/2015/378"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨35, "DU/2015/807"⟩, ⟨36, "DU/2016/383"⟩, ⟨37, "DU/2016/1387"⟩, ⟨40, "DU/2015/1551"⟩, ⟨40, "DU/2016/2037"⟩, ⟨40, "DU/2015/308"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_5
