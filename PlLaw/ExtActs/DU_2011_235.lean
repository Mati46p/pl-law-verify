import PlLaw.Ext

/-! DU/2011/235: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_235
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨25, "DU/2024/858"⟩, ⟨26, "DU/2008/1570"⟩, ⟨58, "DU/2017/59"⟩, ⟨59, "DU/2017/59"⟩, ⟨160, "DU/2024/858"⟩, ⟨161, "DU/2024/858"⟩, ⟨162, "DU/2018/646"⟩, ⟨208, "DU/2024/858"⟩, ⟨277, "DU/2016/1579"⟩, ⟨285, "DU/1964/93"⟩, ⟨335, "DU/2019/2019"⟩, ⟨385, "DU/2024/858"⟩, ⟨405, "DU/2016/1579"⟩, ⟨419, "DU/2024/858"⟩, ⟨420, "DU/2024/858"⟩, ⟨458, "DU/2011/1175"⟩, ⟨465, "DU/2017/59"⟩, ⟨495, "DU/2011/1175"⟩, ⟨498, "DU/2017/59"⟩, ⟨511, "DU/2016/1579"⟩, ⟨607, "DU/2024/858"⟩, ⟨613, "DU/2024/858"⟩, ⟨616, "DU/2003/873"⟩, ⟨626, "DU/1964/93"⟩, ⟨656, "DU/1998/887"⟩, ⟨668, "DU/2024/858"⟩, ⟨676, "DU/2024/858"⟩, ⟨689, "DU/2024/858"⟩, ⟨708, "DU/2003/873"⟩, ⟨714, "DU/2009/1240"⟩, ⟨714, "DU/2022/1079"⟩, ⟨715, "DU/2006/1658"⟩, ⟨725, "DU/2009/1240"⟩, ⟨739, "DU/2009/1240"⟩, ⟨740, "DU/2009/1240"⟩, ⟨741, "DU/1997/926"⟩, ⟨761, "DU/2009/1240"⟩, ⟨763, "DU/1960/168"⟩, ⟨764, "DU/2009/1240"⟩, ⟨790, "DU/2009/1240"⟩, ⟨797, "DU/2009/1240"⟩, ⟨798, "DU/2009/1240"⟩, ⟨802, "DU/2003/873"⟩, ⟨803, "DU/2009/1240"⟩, ⟨806, "DU/2009/1240"⟩, ⟨807, "DU/2009/1240"⟩, ⟨820, "DU/2017/59"⟩, ⟨836, "DU/2024/858"⟩, ⟨866, "DU/1974/141"⟩, ⟨869, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_235
