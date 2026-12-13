import PlLaw.Ext

/-! DU/2016/2020: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2020
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/152" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2015/1991" => .obowiazujacy
  | "DU/2015/464" => .uchylony
  | "DU/2016/1251" => .uchylony
  | "DU/2016/1265" => .obowiazujacy
  | "DU/2016/1535" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1868" => .uchylony
  | "DU/2016/372" => .uchylony
  | "DU/2016/522" => .uchylony
  | "DU/2016/580" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2016/652" => .obowiazujacy
  | "DU/2016/832" => .obowiazujacy
  | "DU/2016/960" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/152"⟩, ⟨50, "DU/2016/960"⟩, ⟨50, "DU/2016/1265"⟩, ⟨50, "DU/2016/1579"⟩, ⟨50, "DU/1999/636"⟩, ⟨51, "DU/2006/1410"⟩, ⟨60, "DU/2009/1708"⟩, ⟨66, "DU/2011/658"⟩, ⟨67, "DU/2016/1579"⟩, ⟨67, "DU/2011/657"⟩, ⟨68, "DU/2016/1579"⟩, ⟨68, "DU/2011/1039"⟩, ⟨69, "DU/2015/1991"⟩, ⟨69, "DU/2016/65"⟩, ⟨69, "DU/2016/580"⟩, ⟨69, "DU/2016/652"⟩, ⟨69, "DU/2016/832"⟩, ⟨69, "DU/2016/1579"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/464"⟩, ⟨50, "DU/2016/372"⟩, ⟨51, "DU/2016/1868"⟩, ⟨60, "DU/2016/522"⟩, ⟨67, "DU/2016/1535"⟩, ⟨68, "DU/2016/1251"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2020
