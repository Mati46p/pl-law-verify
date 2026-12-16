import PlLaw.Ext

/-! DU/2000/1250: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1250
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1993/598" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1360" => .uchylony
  | "DU/2022/1650" => .uchylony
  | "DU/2022/1666" => .uchylony
  | "DU/2022/2061" => .uchylony
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/215" => .obowiazujacy
  | "DU/2023/221" => .uchylony
  | "DU/2023/261" => .obowiazujacy
  | "DU/2023/294" => .uchylony
  | "DU/2023/326" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/803" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/185"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2000/1250"⟩, ⟨44, "DU/2023/641"⟩, ⟨44, "DU/2023/803"⟩, ⟨44, "DU/2018/646"⟩, ⟨46, "DU/1960/168"⟩, ⟨91, "DU/2015/1322"⟩, ⟨92, "DU/2021/255"⟩, ⟨106, "DU/2023/215"⟩, ⟨106, "DU/2002/1360"⟩, ⟨118, "DU/1960/168"⟩, ⟨188, "DU/1960/168"⟩, ⟨189, "DU/1960/168"⟩, ⟨224, "DU/2023/261"⟩, ⟨224, "DU/2019/1214"⟩, ⟨239, "DU/2019/1214"⟩, ⟨313, "DU/1960/168"⟩, ⟨369, "DU/2022/2337"⟩, ⟨369, "DU/2022/2339"⟩, ⟨369, "DU/2023/326"⟩, ⟨369, "DU/1964/93"⟩, ⟨376, "DU/2018/646"⟩, ⟨387, "DU/2001/1148"⟩, ⟨405, "DU/2019/1214"⟩, ⟨416, "DU/2019/1214"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1666"⟩, ⟨11, "DU/1997/117"⟩, ⟨44, "DU/2023/221"⟩, ⟨91, "DU/2022/2061"⟩, ⟨92, "DU/2023/294"⟩, ⟨224, "DU/2022/1650"⟩, ⟨369, "DU/2022/1360"⟩, ⟨387, "DU/2022/1124"⟩, ⟨426, "DU/1993/598"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1250
