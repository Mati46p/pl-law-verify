import PlLaw.Ext

/-! DU/2021/1177: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1177
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1377" => .uchylony
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2025/1077" => .obowiazujacy
  | "DU/2025/1669" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨31, "DU/1964/93"⟩, ⟨32, "DU/1994/388"⟩, ⟨33, "DU/1994/414"⟩, ⟨34, "DU/1994/414"⟩, ⟨41, "DU/1994/414"⟩, ⟨42, "DU/1994/414"⟩, ⟨44, "DU/1997/939"⟩, ⟨44, "DU/2012/855"⟩, ⟨45, "DU/1997/939"⟩, ⟨49, "DU/1994/414"⟩, ⟨60, "DU/1997/939"⟩, ⟨78, "DU/2016/996"⟩, ⟨102, "DU/1994/414"⟩, ⟨126, "DU/2003/535"⟩, ⟨126, "DU/2015/978"⟩, ⟨133, "DU/1994/388"⟩, ⟨135, "DU/2025/758"⟩, ⟨138, "DU/2007/331"⟩, ⟨142, "DU/2021/1641"⟩, ⟨143, "DU/2021/1641"⟩, ⟨144, "DU/2007/331"⟩, ⟨179, "DU/1994/414"⟩, ⟨182, "DU/2000/1037"⟩, ⟨218, "DU/1983/207"⟩, ⟨219, "DU/2017/819"⟩, ⟨230, "DU/2017/819"⟩, ⟨249, "DU/1994/414"⟩, ⟨300, "DU/1983/207"⟩, ⟨315, "DU/1982/147"⟩, ⟨346, "DU/1964/93"⟩, ⟨361, "DU/2003/535"⟩, ⟨373, "DU/2003/1152"⟩, ⟨393, "DU/2003/535"⟩, ⟨394, "DU/2003/535"⟩, ⟨395, "DU/2003/535"⟩, ⟨396, "DU/2003/535"⟩, ⟨397, "DU/2015/978"⟩, ⟨400, "DU/2003/535"⟩, ⟨401, "DU/2016/996"⟩, ⟨402, "DU/2016/996"⟩, ⟨434, "DU/2003/535"⟩, ⟨435, "DU/2003/535"⟩, ⟨436, "DU/2003/535"⟩, ⟨437, "DU/2003/535"⟩, ⟨438, "DU/2003/535"⟩, ⟨439, "DU/2003/535"⟩, ⟨440, "DU/2003/535"⟩, ⟨440, "DU/2007/331"⟩, ⟨452, "DU/2016/996"⟩, ⟨457, "DU/1994/414"⟩, ⟨499, "DU/2010/1427"⟩, ⟨500, "DU/1982/147"⟩, ⟨518, "DU/2003/535"⟩, ⟨522, "DU/2003/535"⟩, ⟨529, "DU/2016/996"⟩, ⟨561, "DU/1997/926"⟩, ⟨585, "DU/1997/741"⟩, ⟨596, "DU/1982/147"⟩, ⟨621, "DU/2005/565"⟩, ⟨622, "DU/1995/439"⟩, ⟨654, "DU/2001/1148"⟩, ⟨655, "DU/2001/1148"⟩, ⟨670, "DU/2021/1177"⟩, ⟨670, "DU/1994/414"⟩, ⟨671, "DU/2021/1177"⟩, ⟨672, "DU/1994/414"⟩, ⟨681, "DU/2021/1177"⟩, ⟨681, "DU/2016/996"⟩, ⟨684, "DU/2016/996"⟩, ⟨688, "DU/1997/939"⟩, ⟨688, "DU/2021/1177"⟩, ⟨690, "DU/2021/1177"⟩, ⟨692, "DU/2025/1669"⟩, ⟨693, "DU/2026/27"⟩, ⟨694, "DU/2025/1167"⟩, ⟨716, "DU/2025/1077"⟩, ⟨717, "DU/2016/996"⟩, ⟨718, "DU/1982/147"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨667, "DU/2011/1377"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1177
