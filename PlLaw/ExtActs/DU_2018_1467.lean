import PlLaw.Ext

/-! DU/2018/1467: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1467
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2017/1870" => .uchylony
  | "DU/2017/1904" => .uchylony
  | "DU/2017/2030" => .uchylony
  | "DU/2017/2400" => .obowiazujacy
  | "DU/2018/1039" => .obowiazujacy
  | "DU/2018/1090" => .obowiazujacy
  | "DU/2018/1184" => .uchylony
  | "DU/2018/1302" => .uchylony
  | "DU/2018/1360" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1387" => .obowiazujacy
  | "DU/2018/450" => .uchylony
  | "DU/2018/475" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2018/762" => .uchylony
  | "DU/2018/810" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1255"⟩, ⟨57, "DU/1964/296"⟩, ⟨58, "DU/1982/124"⟩, ⟨61, "DU/2017/2400"⟩, ⟨61, "DU/2018/138"⟩, ⟨61, "DU/2018/723"⟩, ⟨61, "DU/1982/145"⟩, ⟨64, "DU/1997/555"⟩, ⟨65, "DU/2018/810"⟩, ⟨65, "DU/2018/1090"⟩, ⟨65, "DU/1997/943"⟩, ⟨66, "DU/2018/1039"⟩, ⟨66, "DU/2018/1387"⟩, ⟨66, "DU/2001/1148"⟩, ⟨67, "DU/2002/1270"⟩, ⟨75, "DU/2018/650"⟩, ⟨75, "DU/2018/723"⟩, ⟨75, "DU/2018/1365"⟩, ⟨75, "DU/2003/873"⟩, ⟨97, "DU/2003/873"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2030"⟩, ⟨57, "DU/2018/1360"⟩, ⟨58, "DU/2018/1184"⟩, ⟨61, "DU/2017/1870"⟩, ⟨64, "DU/2017/1904"⟩, ⟨65, "DU/2018/762"⟩, ⟨66, "DU/2018/475"⟩, ⟨67, "DU/2018/1302"⟩, ⟨75, "DU/2018/450"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1467
