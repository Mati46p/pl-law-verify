import PlLaw.Ext

/-! DU/2015/1991: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1991
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/336" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1411" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/657"⟩, ⟨7, "DU/2004/2135"⟩, ⟨83, "DU/2011/654"⟩, ⟨119, "DU/2009/417"⟩, ⟨122, "DU/1950/336"⟩, ⟨122, "DU/1997/152"⟩, ⟨122, "DU/2001/1381"⟩, ⟨123, "DU/1991/179"⟩, ⟨130, "DU/1997/152"⟩, ⟨251, "DU/2001/1381"⟩, ⟨310, "DU/2011/657"⟩, ⟨311, "DU/2004/2135"⟩, ⟨320, "DU/1964/296"⟩, ⟨338, "DU/2011/657"⟩, ⟨362, "DU/2005/1411"⟩, ⟨365, "DU/2006/1410"⟩, ⟨371, "DU/2011/657"⟩, ⟨380, "DU/1960/168"⟩, ⟨391, "DU/1960/168"⟩, ⟨421, "DU/1974/141"⟩, ⟨430, "DU/2001/1198"⟩, ⟨444, "DU/1960/168"⟩, ⟨452, "DU/1983/173"⟩, ⟨487, "DU/2009/417"⟩, ⟨498, "DU/2008/1570"⟩, ⟨508, "DU/2009/1708"⟩, ⟨511, "DU/2011/696"⟩, ⟨549, "DU/2011/1039"⟩, ⟨568, "DU/2011/1039"⟩, ⟨570, "DU/2011/1039"⟩, ⟨575, "DU/2011/654"⟩, ⟨588, "DU/2011/1039"⟩, ⟨695, "DU/1983/173"⟩, ⟨706, "DU/1960/168"⟩, ⟨707, "DU/1960/168"⟩, ⟨710, "DU/2011/657"⟩, ⟨750, "DU/1983/173"⟩, ⟨780, "DU/2001/1381"⟩, ⟨802, "DU/1983/173"⟩, ⟨813, "DU/2011/657"⟩, ⟨864, "DU/1950/336"⟩, ⟨864, "DU/2001/1381"⟩, ⟨864, "DU/2006/1410"⟩, ⟨864, "DU/2009/1708"⟩, ⟨864, "DU/2011/1039"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨246, "DU/2001/1083"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1991
