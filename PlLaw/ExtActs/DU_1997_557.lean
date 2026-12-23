import PlLaw.Ext

/-! DU/1997/557: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_557
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1969/98" => .uchylony
  | "DU/1985/138" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/738" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2025/621" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨82, "DU/2016/862"⟩, ⟨99, "DU/2010/530"⟩, ⟨102, "DU/2010/530"⟩, ⟨189, "DU/1964/296"⟩, ⟨192, "DU/1964/296"⟩, ⟨195, "DU/1964/296"⟩, ⟨197, "DU/2009/1240"⟩, ⟨242, "DU/2010/618"⟩, ⟨263, "DU/1964/296"⟩, ⟨297, "DU/2009/1240"⟩, ⟨354, "DU/2019/2019"⟩, ⟨533, "DU/1966/151"⟩, ⟨662, "DU/1990/95"⟩, ⟨890, "DU/1997/738"⟩, ⟨959, "DU/1997/738"⟩, ⟨1046, "DU/1997/738"⟩, ⟨1156, "DU/1997/777"⟩, ⟨1160, "DU/1966/151"⟩, ⟨1197, "DU/2017/2217"⟩, ⟨1198, "DU/2004/2135"⟩, ⟨1219, "DU/1964/296"⟩, ⟨1283, "DU/2025/621"⟩, ⟨1321, "DU/1997/777"⟩, ⟨1739, "DU/1997/602"⟩, ⟨1740, "DU/2011/151"⟩, ⟨1740, "DU/2001/1371"⟩, ⟨1760, "DU/1964/296"⟩, ⟨1783, "DU/1964/93"⟩, ⟨1791, "DU/1966/151"⟩, ⟨1797, "DU/1964/296"⟩, ⟨1800, "DU/1964/296"⟩, ⟨1886, "DU/1994/535"⟩, ⟨1948, "DU/1997/738"⟩, ⟨1979, "DU/1997/738"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2365, "DU/1969/98"⟩, ⟨2367, "DU/1985/138"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_557
