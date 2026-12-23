import PlLaw.Ext

/-! DU/2015/222: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_222
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/574" => .uchylony
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨22, "DU/2010/618"⟩, ⟨23, "DU/2010/619"⟩, ⟨44, "DU/2011/1368"⟩, ⟨50, "DU/1991/131"⟩, ⟨52, "DU/1960/168"⟩, ⟨65, "DU/2003/873"⟩, ⟨65, "DU/1966/151"⟩, ⟨76, "DU/1991/131"⟩, ⟨147, "DU/2011/1368"⟩, ⟨162, "DU/2024/1221"⟩, ⟨346, "DU/1960/168"⟩, ⟨347, "DU/1960/168"⟩, ⟨641, "DU/2002/1204"⟩, ⟨737, "DU/2011/1368"⟩, ⟨760, "DU/1960/168"⟩, ⟨761, "DU/1960/168"⟩, ⟨828, "DU/2003/873"⟩, ⟨843, "DU/2008/1227"⟩, ⟨883, "DU/2021/1718"⟩, ⟨889, "DU/2008/1227"⟩, ⟨904, "DU/1974/141"⟩, ⟨915, "DU/1960/168"⟩, ⟨951, "DU/2021/1718"⟩, ⟨1009, "DU/2018/646"⟩, ⟨1061, "DU/2003/873"⟩, ⟨1079, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1118, "DU/2004/574"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_222
