import PlLaw.Ext

/-! DU/2015/1991: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1991
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/336" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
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
def okRefs : List ExtRef := [⟨0, "DU/2011/657"⟩, ⟨111, "DU/1950/336"⟩, ⟨112, "DU/1991/179"⟩, ⟨118, "DU/1997/152"⟩, ⟨233, "DU/2001/1381"⟩, ⟨292, "DU/2004/2135"⟩, ⟨343, "DU/2005/1411"⟩, ⟨346, "DU/2006/1410"⟩, ⟨352, "DU/2011/657"⟩, ⟨361, "DU/1960/168"⟩, ⟨372, "DU/1960/168"⟩, ⟨402, "DU/1974/141"⟩, ⟨411, "DU/2001/1198"⟩, ⟨425, "DU/1960/168"⟩, ⟨433, "DU/1983/173"⟩, ⟨465, "DU/2009/417"⟩, ⟨476, "DU/2008/1570"⟩, ⟨486, "DU/2009/1708"⟩, ⟨489, "DU/2011/696"⟩, ⟨548, "DU/2011/654"⟩, ⟨561, "DU/2011/1039"⟩, ⟨670, "DU/1983/173"⟩, ⟨682, "DU/1960/168"⟩, ⟨683, "DU/1960/168"⟩, ⟨686, "DU/2011/657"⟩, ⟨728, "DU/1983/173"⟩, ⟨739, "DU/2011/657"⟩, ⟨759, "DU/2001/1381"⟩, ⟨782, "DU/1983/173"⟩, ⟨793, "DU/2011/657"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨228, "DU/2001/1083"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1991
