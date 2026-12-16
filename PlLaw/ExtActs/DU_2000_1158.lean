import PlLaw.Ext

/-! DU/2000/1158: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1158
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1386" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2024/1635" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2019/1572"⟩, ⟨8, "DU/2018/646"⟩, ⟨11, "DU/1974/141"⟩, ⟨13, "DU/1964/93"⟩, ⟨24, "DU/2004/1206"⟩, ⟨24, "DU/2014/1146"⟩, ⟨24, "DU/2022/1079"⟩, ⟨42, "DU/2017/59"⟩, ⟨43, "DU/2017/59"⟩, ⟨45, "DU/2011/1386"⟩, ⟨59, "DU/2017/59"⟩, ⟨63, "DU/2006/1658"⟩, ⟨69, "DU/2014/1146"⟩, ⟨73, "DU/2017/59"⟩, ⟨75, "DU/2006/1658"⟩, ⟨120, "DU/2018/1668"⟩, ⟨120, "DU/2017/59"⟩, ⟨151, "DU/1960/168"⟩, ⟨196, "DU/2014/1146"⟩, ⟨209, "DU/2006/1658"⟩, ⟨210, "DU/2015/1240"⟩, ⟨211, "DU/2018/1668"⟩, ⟨217, "DU/2018/1668"⟩, ⟨256, "DU/1964/93"⟩, ⟨266, "DU/2004/1206"⟩, ⟨267, "DU/2014/1146"⟩, ⟨268, "DU/2022/1079"⟩, ⟨269, "DU/2006/1658"⟩, ⟨286, "DU/2009/1240"⟩, ⟨307, "DU/2019/1572"⟩, ⟨324, "DU/2000/306"⟩, ⟨337, "DU/2001/1198"⟩, ⟨360, "DU/1964/93"⟩, ⟨365, "DU/2001/1198"⟩, ⟨372, "DU/1964/93"⟩, ⟨380, "DU/1964/93"⟩, ⟨390, "DU/2009/1240"⟩, ⟨398, "DU/2009/1240"⟩, ⟨428, "DU/1994/591"⟩, ⟨432, "DU/2004/1206"⟩, ⟨433, "DU/2009/1240"⟩, ⟨435, "DU/2004/1206"⟩, ⟨436, "DU/2009/1240"⟩, ⟨444, "DU/2004/1291"⟩, ⟨484, "DU/1974/141"⟩, ⟨487, "DU/1964/93"⟩, ⟨509, "DU/2024/1635"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1158
