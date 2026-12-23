import PlLaw.Ext

/-! DU/2015/378: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_378
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2009/619" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2022/1079"⟩, ⟨25, "DU/1989/104"⟩, ⟨29, "DU/1989/104"⟩, ⟨46, "DU/1989/104"⟩, ⟨148, "DU/2022/1079"⟩, ⟨160, "DU/2002/1270"⟩, ⟨168, "DU/1960/168"⟩, ⟨177, "DU/2006/1658"⟩, ⟨224, "DU/2023/412"⟩, ⟨224, "DU/2022/1079"⟩, ⟨382, "DU/2022/1079"⟩, ⟨395, "DU/1960/168"⟩, ⟨397, "DU/1960/168"⟩, ⟨398, "DU/1960/168"⟩, ⟨400, "DU/2002/1270"⟩, ⟨427, "DU/2002/1270"⟩, ⟨439, "DU/2023/412"⟩, ⟨440, "DU/1960/168"⟩, ⟨441, "DU/2002/1270"⟩, ⟨451, "DU/2007/427"⟩, ⟨451, "DU/2009/619"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_378
