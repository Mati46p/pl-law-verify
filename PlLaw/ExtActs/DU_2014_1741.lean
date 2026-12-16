import PlLaw.Ext

/-! DU/2014/1741: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_1741
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1986/180" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2008/1414" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/432" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2022/350" => .obowiazujacy
  | "DU/2025/1006" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2008/1414"⟩, ⟨27, "DU/2010/1427"⟩, ⟨27, "DU/2022/350"⟩, ⟨61, "DU/2018/1668"⟩, ⟨64, "DU/2008/1458"⟩, ⟨81, "DU/2011/1092"⟩, ⟨83, "DU/1960/168"⟩, ⟨84, "DU/2015/1274"⟩, ⟨95, "DU/1964/59"⟩, ⟨114, "DU/2002/676"⟩, ⟨183, "DU/1997/553"⟩, ⟨199, "DU/1964/59"⟩, ⟨271, "DU/2005/565"⟩, ⟨315, "DU/2005/565"⟩, ⟨366, "DU/2005/565"⟩, ⟨380, "DU/2010/1427"⟩, ⟨381, "DU/2010/1427"⟩, ⟨465, "DU/1964/59"⟩, ⟨466, "DU/1964/59"⟩, ⟨507, "DU/1964/59"⟩, ⟨508, "DU/1964/59"⟩, ⟨521, "DU/1964/59"⟩, ⟨524, "DU/1964/59"⟩, ⟨534, "DU/1964/59"⟩, ⟨535, "DU/1964/59"⟩, ⟨544, "DU/1964/59"⟩, ⟨555, "DU/2011/432"⟩, ⟨561, "DU/1964/59"⟩, ⟨566, "DU/1964/59"⟩, ⟨570, "DU/1964/59"⟩, ⟨573, "DU/2011/432"⟩, ⟨598, "DU/1998/1118"⟩, ⟨602, "DU/1964/59"⟩, ⟨614, "DU/1964/59"⟩, ⟨620, "DU/2012/1529"⟩, ⟨621, "DU/1964/59"⟩, ⟨640, "DU/1964/59"⟩, ⟨657, "DU/1964/59"⟩, ⟨663, "DU/1959/62"⟩, ⟨665, "DU/1959/62"⟩, ⟨798, "DU/1964/296"⟩, ⟨801, "DU/1964/296"⟩, ⟨871, "DU/1983/173"⟩, ⟨876, "DU/1983/173"⟩, ⟨899, "DU/1960/168"⟩, ⟨956, "DU/1964/59"⟩, ⟨965, "DU/2008/1414"⟩, ⟨966, "DU/2005/565"⟩, ⟨967, "DU/2006/1635"⟩, ⟨968, "DU/2005/565"⟩, ⟨979, "DU/2025/1006"⟩, ⟨982, "DU/2010/1427"⟩, ⟨983, "DU/1959/62"⟩, ⟨984, "DU/2008/1414"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨975, "DU/1986/180"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1741
