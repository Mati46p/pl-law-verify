import PlLaw.Ext

/-! DU/2011/529: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_529
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1978/130" => .obowiazujacy
  | "DU/1992/450" => .obowiazujacy
  | "DU/1993/249" => .uchylony
  | "DU/1998/94" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/636" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1706" => .obowiazujacy
  | "DU/2011/451" => .obowiazujacy
  | "DU/2011/529" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1031" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1800" => .uchylony
  | "DU/2022/2000" => .uchylony
  | "DU/2022/2063" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2023/203" => .obowiazujacy
  | "DU/2023/221" => .uchylony
  | "DU/2023/30" => .uchylony
  | "DU/2023/76" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/2185"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2011/529"⟩, ⟨1, "DU/2022/2185"⟩, ⟨43, "DU/2023/76"⟩, ⟨43, "DU/1992/450"⟩, ⟨43, "DU/1978/130"⟩, ⟨131, "DU/2022/2185"⟩, ⟨131, "DU/1960/168"⟩, ⟨132, "DU/1960/168"⟩, ⟨191, "DU/2023/203"⟩, ⟨191, "DU/2009/100"⟩, ⟨202, "DU/2022/2063"⟩, ⟨202, "DU/2001/636"⟩, ⟨206, "DU/2009/1240"⟩, ⟨322, "DU/2018/646"⟩, ⟨330, "DU/2001/1148"⟩, ⟨345, "DU/1974/141"⟩, ⟨346, "DU/2008/1505"⟩, ⟨346, "DU/2009/1241"⟩, ⟨346, "DU/2009/1706"⟩, ⟨346, "DU/2011/451"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1800"⟩, ⟨43, "DU/2022/1031"⟩, ⟨131, "DU/2022/2000"⟩, ⟨191, "DU/2023/30"⟩, ⟨206, "DU/2022/1634"⟩, ⟨322, "DU/2023/221"⟩, ⟨330, "DU/2022/1124"⟩, ⟨345, "DU/1998/94"⟩, ⟨350, "DU/1993/249"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_529
