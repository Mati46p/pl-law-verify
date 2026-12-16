import PlLaw.Ext

/-! DU/2020/2320: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2320
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2002/1204"⟩, ⟨8, "DU/2012/1529"⟩, ⟨11, "DU/2009/1240"⟩, ⟨20, "DU/2012/1529"⟩, ⟨22, "DU/2016/1579"⟩, ⟨26, "DU/2019/2019"⟩, ⟨27, "DU/2016/1920"⟩, ⟨63, "DU/1997/769"⟩, ⟨63, "DU/2018/647"⟩, ⟨68, "DU/1997/769"⟩, ⟨167, "DU/2005/565"⟩, ⟨174, "DU/2005/565"⟩, ⟨188, "DU/2018/1629"⟩, ⟨191, "DU/2018/1629"⟩, ⟨263, "DU/2018/647"⟩, ⟨320, "DU/1997/769"⟩, ⟨330, "DU/2018/647"⟩, ⟨386, "DU/2018/1629"⟩, ⟨388, "DU/1960/168"⟩, ⟨401, "DU/2016/1579"⟩, ⟨409, "DU/2016/1579"⟩, ⟨415, "DU/2005/565"⟩, ⟨419, "DU/2016/1579"⟩, ⟨433, "DU/2016/1579"⟩, ⟨438, "DU/2012/1529"⟩, ⟨442, "DU/2012/1529"⟩, ⟨446, "DU/2012/1529"⟩, ⟨470, "DU/2012/1529"⟩, ⟨485, "DU/2016/1579"⟩, ⟨513, "DU/1964/93"⟩, ⟨514, "DU/2012/1529"⟩, ⟨552, "DU/2016/1579"⟩, ⟨557, "DU/2005/565"⟩, ⟨563, "DU/2016/1579"⟩, ⟨610, "DU/2005/565"⟩, ⟨755, "DU/2024/1841"⟩, ⟨768, "DU/2005/565"⟩, ⟨770, "DU/2012/1529"⟩, ⟨771, "DU/1997/769"⟩, ⟨774, "DU/1997/926"⟩, ⟨779, "DU/1960/168"⟩, ⟨781, "DU/1997/555"⟩, ⟨782, "DU/2009/1240"⟩, ⟨784, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2320
