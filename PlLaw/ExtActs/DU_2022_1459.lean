import PlLaw.Ext

/-! DU/2022/1459: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1459
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨31, "DU/2017/1089"⟩, ⟨51, "DU/2018/1668"⟩, ⟨52, "DU/2006/1592"⟩, ⟨75, "DU/1974/141"⟩, ⟨77, "DU/1981/101"⟩, ⟨98, "DU/2017/1089"⟩, ⟨110, "DU/1974/141"⟩, ⟨157, "DU/2005/114"⟩, ⟨173, "DU/2005/114"⟩, ⟨180, "DU/1982/214"⟩, ⟨180, "DU/1974/141"⟩, ⟨238, "DU/2018/1668"⟩, ⟨249, "DU/1974/141"⟩, ⟨256, "DU/1960/168"⟩, ⟨278, "DU/2018/1668"⟩, ⟨354, "DU/1997/741"⟩, ⟨361, "DU/2006/1592"⟩, ⟨375, "DU/2018/1668"⟩, ⟨379, "DU/2018/1668"⟩, ⟨382, "DU/2018/1668"⟩, ⟨404, "DU/2009/504"⟩, ⟨433, "DU/2004/2135"⟩, ⟨436, "DU/1990/179"⟩, ⟨436, "DU/2019/125"⟩, ⟨436, "DU/2010/1228"⟩, ⟨446, "DU/2015/1485"⟩, ⟨447, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1459
