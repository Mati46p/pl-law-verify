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
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1377" => .uchylony
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨30, "DU/1964/93"⟩, ⟨31, "DU/1994/388"⟩, ⟨32, "DU/1994/414"⟩, ⟨33, "DU/1994/414"⟩, ⟨40, "DU/1994/414"⟩, ⟨41, "DU/1994/414"⟩, ⟨44, "DU/1997/939"⟩, ⟨44, "DU/2012/855"⟩, ⟨45, "DU/1997/939"⟩, ⟨48, "DU/1994/414"⟩, ⟨59, "DU/1997/939"⟩, ⟨77, "DU/2016/996"⟩, ⟨101, "DU/1994/414"⟩, ⟨125, "DU/2003/535"⟩, ⟨125, "DU/2015/978"⟩, ⟨132, "DU/1994/388"⟩, ⟨137, "DU/2007/331"⟩, ⟨141, "DU/2021/1641"⟩, ⟨144, "DU/2021/1641"⟩, ⟨145, "DU/2007/331"⟩, ⟨180, "DU/1994/414"⟩, ⟨183, "DU/2000/1037"⟩, ⟨219, "DU/1983/207"⟩, ⟨220, "DU/2017/819"⟩, ⟨231, "DU/2017/819"⟩, ⟨250, "DU/1994/414"⟩, ⟨301, "DU/1983/207"⟩, ⟨316, "DU/1982/147"⟩, ⟨346, "DU/1964/93"⟩, ⟨361, "DU/2003/535"⟩, ⟨373, "DU/2003/1152"⟩, ⟨393, "DU/2003/535"⟩, ⟨394, "DU/2003/535"⟩, ⟨395, "DU/2003/535"⟩, ⟨396, "DU/2003/535"⟩, ⟨397, "DU/2015/978"⟩, ⟨400, "DU/2003/535"⟩, ⟨401, "DU/2016/996"⟩, ⟨402, "DU/2016/996"⟩, ⟨434, "DU/2003/535"⟩, ⟨435, "DU/2003/535"⟩, ⟨436, "DU/2003/535"⟩, ⟨437, "DU/2003/535"⟩, ⟨438, "DU/2003/535"⟩, ⟨439, "DU/2003/535"⟩, ⟨440, "DU/2003/535"⟩, ⟨441, "DU/2007/331"⟩, ⟨453, "DU/2016/996"⟩, ⟨458, "DU/1994/414"⟩, ⟨512, "DU/2010/1427"⟩, ⟨513, "DU/1982/147"⟩, ⟨524, "DU/2003/535"⟩, ⟨528, "DU/2003/535"⟩, ⟨535, "DU/2016/996"⟩, ⟨567, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨592, "DU/2011/1377"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1177
