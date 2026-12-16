import PlLaw.Ext

/-! DU/2010/1131: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1131
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/85" => .uchylony
  | "DU/1983/173" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1941" => .uchylony
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2025/1006" => .obowiazujacy
  | "DU/2025/1077" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨20, "DU/2005/565"⟩, ⟨55, "DU/2011/1092"⟩, ⟨179, "DU/2005/565"⟩, ⟨179, "DU/2023/1234"⟩, ⟨218, "DU/2023/1234"⟩, ⟨224, "DU/2010/1427"⟩, ⟨282, "DU/2005/565"⟩, ⟨317, "DU/2005/565"⟩, ⟨397, "DU/1983/173"⟩, ⟨441, "DU/2002/676"⟩, ⟨509, "DU/1983/173"⟩, ⟨524, "DU/2005/565"⟩, ⟨526, "DU/2005/565"⟩, ⟨565, "DU/2018/2215"⟩, ⟨588, "DU/2024/1221"⟩, ⟨589, "DU/2011/1175"⟩, ⟨590, "DU/1997/939"⟩, ⟨591, "DU/2012/855"⟩, ⟨592, "DU/2016/1579"⟩, ⟨593, "DU/2011/715"⟩, ⟨594, "DU/2016/1579"⟩, ⟨595, "DU/2005/1538"⟩, ⟨596, "DU/2004/1546"⟩, ⟨597, "DU/2005/565"⟩, ⟨598, "DU/2005/565"⟩, ⟨626, "DU/2005/565"⟩, ⟨640, "DU/1998/1118"⟩, ⟨651, "DU/2001/1148"⟩, ⟨670, "DU/2023/1234"⟩, ⟨696, "DU/2025/1006"⟩, ⟨697, "DU/2025/1077"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨661, "DU/1974/85"⟩, ⟨662, "DU/1974/85"⟩, ⟨668, "DU/1974/85"⟩, ⟨698, "DU/2023/1941"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1131
