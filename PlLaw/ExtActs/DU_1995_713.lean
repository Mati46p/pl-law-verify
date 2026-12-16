import PlLaw.Ext

/-! DU/1995/713: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1995_713
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/226" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1971/118" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/21" => .uchylony
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1718" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2021/1718"⟩, ⟨11, "DU/2021/1718"⟩, ⟨12, "DU/2021/1718"⟩, ⟨31, "DU/2004/880"⟩, ⟨83, "DU/1985/91"⟩, ⟨102, "DU/2004/625"⟩, ⟨156, "DU/1960/168"⟩, ⟨226, "DU/2021/1718"⟩, ⟨239, "DU/2004/880"⟩, ⟨240, "DU/1960/168"⟩, ⟨298, "DU/2018/646"⟩, ⟨375, "DU/2020/2320"⟩, ⟨438, "DU/1964/93"⟩, ⟨446, "DU/1984/268"⟩, ⟨531, "DU/1998/1016"⟩, ⟨639, "DU/1997/555"⟩, ⟨687, "DU/2019/125"⟩, ⟨688, "DU/2013/628"⟩, ⟨689, "DU/2013/628"⟩, ⟨690, "DU/2013/628"⟩, ⟨702, "DU/2013/628"⟩, ⟨959, "DU/1960/168"⟩, ⟨960, "DU/1960/168"⟩, ⟨961, "DU/1960/168"⟩, ⟨1025, "DU/2004/287"⟩, ⟨1026, "DU/2024/1907"⟩, ⟨1029, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1022, "DU/1959/226"⟩, ⟨1028, "DU/1971/118"⟩, ⟨1030, "DU/2001/21"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1995_713
