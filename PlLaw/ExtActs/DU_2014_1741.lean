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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2008/1414"⟩, ⟨27, "DU/2010/1427"⟩, ⟨27, "DU/2022/350"⟩, ⟨63, "DU/2018/1668"⟩, ⟨66, "DU/2008/1458"⟩, ⟨83, "DU/2011/1092"⟩, ⟨85, "DU/1960/168"⟩, ⟨86, "DU/2015/1274"⟩, ⟨97, "DU/1964/59"⟩, ⟨116, "DU/2002/676"⟩, ⟨184, "DU/1997/553"⟩, ⟨200, "DU/1964/59"⟩, ⟨271, "DU/2005/565"⟩, ⟨315, "DU/2005/565"⟩, ⟨367, "DU/2005/565"⟩, ⟨381, "DU/2010/1427"⟩, ⟨382, "DU/2010/1427"⟩, ⟨466, "DU/1964/59"⟩, ⟨467, "DU/1964/59"⟩, ⟨508, "DU/1964/59"⟩, ⟨509, "DU/1964/59"⟩, ⟨522, "DU/1964/59"⟩, ⟨525, "DU/1964/59"⟩, ⟨527, "DU/1964/59"⟩, ⟨535, "DU/1964/59"⟩, ⟨536, "DU/1964/59"⟩, ⟨545, "DU/1964/59"⟩, ⟨556, "DU/2011/432"⟩, ⟨562, "DU/1964/59"⟩, ⟨567, "DU/1964/59"⟩, ⟨571, "DU/1964/59"⟩, ⟨574, "DU/2011/432"⟩, ⟨599, "DU/1998/1118"⟩, ⟨603, "DU/1964/59"⟩, ⟨615, "DU/1964/59"⟩, ⟨621, "DU/2012/1529"⟩, ⟨622, "DU/1964/59"⟩, ⟨641, "DU/1964/59"⟩, ⟨657, "DU/1964/59"⟩, ⟨663, "DU/1959/62"⟩, ⟨665, "DU/1959/62"⟩, ⟨798, "DU/1964/296"⟩, ⟨801, "DU/1964/296"⟩, ⟨881, "DU/1983/173"⟩, ⟨886, "DU/1983/173"⟩, ⟨888, "DU/1983/173"⟩, ⟨909, "DU/1960/168"⟩, ⟨966, "DU/1964/59"⟩, ⟨974, "DU/2008/1414"⟩, ⟨975, "DU/2005/565"⟩, ⟨976, "DU/2006/1635"⟩, ⟨977, "DU/2005/565"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨984, "DU/1986/180"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_1741
