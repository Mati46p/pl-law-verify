import PlLaw.Ext

/-! DU/2021/2052: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2052
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1963/169" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1993/78" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2006/1700" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2012/161" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/703" => .uchylony
  | "DU/2018/114" => .uchylony
  | "DU/2019/692" => .uchylony
  | "DU/2020/1427" => .uchylony
  | "DU/2020/1526" => .uchylony
  | "DU/2020/1651" => .uchylony
  | "DU/2020/1896" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/347" => .uchylony
  | "DU/2020/75" => .uchylony
  | "DU/2021/1236" => .obowiazujacy
  | "DU/2021/1491" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2021/1981" => .obowiazujacy
  | "DU/2021/2008" => .uchylony
  | "DU/2021/66" => .uchylony
  | "DU/2021/735" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2021/1491"⟩, ⟨0, "DU/1960/168"⟩, ⟨1, "DU/1963/169"⟩, ⟨2, "DU/2021/1981"⟩, ⟨2, "DU/1964/296"⟩, ⟨3, "DU/1966/151"⟩, ⟨4, "DU/1971/114"⟩, ⟨5, "DU/2020/2320"⟩, ⟨5, "DU/1982/124"⟩, ⟨8, "DU/2020/2320"⟩, ⟨8, "DU/1982/145"⟩, ⟨12, "DU/1993/78"⟩, ⟨13, "DU/1997/939"⟩, ⟨14, "DU/2020/2320"⟩, ⟨14, "DU/2000/1037"⟩, ⟨15, "DU/2006/1700"⟩, ⟨16, "DU/2008/1055"⟩, ⟨17, "DU/2009/206"⟩, ⟨19, "DU/2012/161"⟩, ⟨20, "DU/2021/1236"⟩, ⟨20, "DU/2016/177"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/735"⟩, ⟨1, "DU/2016/703"⟩, ⟨2, "DU/2021/1805"⟩, ⟨3, "DU/2020/1427"⟩, ⟨4, "DU/2021/2008"⟩, ⟨5, "DU/2020/1651"⟩, ⟨8, "DU/2020/75"⟩, ⟨13, "DU/2020/1896"⟩, ⟨14, "DU/2020/1526"⟩, ⟨15, "DU/2018/114"⟩, ⟨16, "DU/2019/692"⟩, ⟨17, "DU/1998/577"⟩, ⟨18, "DU/1998/577"⟩, ⟨19, "DU/2020/347"⟩, ⟨20, "DU/2021/66"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2052
