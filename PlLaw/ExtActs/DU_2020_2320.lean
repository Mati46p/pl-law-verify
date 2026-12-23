import PlLaw.Ext

/-! DU/2020/2320: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_2320
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨5, "DU/2002/1204"⟩, ⟨8, "DU/2012/1529"⟩, ⟨11, "DU/2009/1240"⟩, ⟨22, "DU/2012/1529"⟩, ⟨24, "DU/2016/1579"⟩, ⟨28, "DU/2019/2019"⟩, ⟨29, "DU/2016/1920"⟩, ⟨64, "DU/1997/769"⟩, ⟨65, "DU/2018/647"⟩, ⟨71, "DU/1997/769"⟩, ⟨174, "DU/2005/565"⟩, ⟨181, "DU/2005/565"⟩, ⟨195, "DU/2018/1629"⟩, ⟨198, "DU/2018/1629"⟩, ⟨271, "DU/1997/769"⟩, ⟨272, "DU/2018/647"⟩, ⟨328, "DU/1997/769"⟩, ⟨338, "DU/2018/647"⟩, ⟨394, "DU/2018/1629"⟩, ⟨396, "DU/1960/168"⟩, ⟨409, "DU/2016/1579"⟩, ⟨417, "DU/2016/1579"⟩, ⟨423, "DU/2005/565"⟩, ⟨427, "DU/2016/1579"⟩, ⟨441, "DU/2016/1579"⟩, ⟨446, "DU/2012/1529"⟩, ⟨450, "DU/2012/1529"⟩, ⟨454, "DU/2012/1529"⟩, ⟨478, "DU/2012/1529"⟩, ⟨492, "DU/2016/1579"⟩, ⟨520, "DU/1964/93"⟩, ⟨521, "DU/2012/1529"⟩, ⟨557, "DU/2016/1579"⟩, ⟨562, "DU/2005/565"⟩, ⟨568, "DU/2016/1579"⟩, ⟨618, "DU/2005/565"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_2320
