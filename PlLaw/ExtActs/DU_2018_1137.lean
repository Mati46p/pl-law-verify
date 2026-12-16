import PlLaw.Ext

/-! DU/2018/1137: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1137
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/1137" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1854" => .uchylony
  | "DU/2022/883" => .obowiazujacy
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1309" => .obowiazujacy
  | "DU/2023/1355" => .uchylony
  | "DU/2023/2048" => .uchylony
  | "DU/2023/2110" => .uchylony
  | "DU/2023/2505" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/243" => .uchylony
  | "DU/2024/34" => .uchylony
  | "DU/2024/395" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/731" => .obowiazujacy
  | "DU/2024/79" => .uchylony
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/977" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/1222"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2018/1137"⟩, ⟨1, "DU/2024/1222"⟩, ⟨12, "DU/2023/1309"⟩, ⟨12, "DU/2001/1545"⟩, ⟨14, "DU/2024/1222"⟩, ⟨14, "DU/2015/222"⟩, ⟨24, "DU/2022/883"⟩, ⟨24, "DU/1985/91"⟩, ⟨24, "DU/2015/222"⟩, ⟨28, "DU/1985/91"⟩, ⟨30, "DU/2024/1166"⟩, ⟨30, "DU/2010/857"⟩, ⟨31, "DU/2024/1089"⟩, ⟨31, "DU/2016/542"⟩, ⟨68, "DU/2015/222"⟩, ⟨99, "DU/2007/1170"⟩, ⟨105, "DU/2007/1170"⟩, ⟨123, "DU/2024/731"⟩, ⟨123, "DU/2001/1545"⟩, ⟨124, "DU/1960/168"⟩, ⟨150, "DU/2024/731"⟩, ⟨150, "DU/2024/834"⟩, ⟨151, "DU/2024/1221"⟩, ⟨152, "DU/2024/731"⟩, ⟨152, "DU/2024/1222"⟩, ⟨152, "DU/2002/1112"⟩, ⟨204, "DU/2009/1240"⟩, ⟨206, "DU/2023/2760"⟩, ⟨206, "DU/2024/858"⟩, ⟨206, "DU/2024/859"⟩, ⟨206, "DU/2024/1222"⟩, ⟨206, "DU/2024/1473"⟩, ⟨206, "DU/1966/151"⟩, ⟨216, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/79"⟩, ⟨14, "DU/2024/243"⟩, ⟨30, "DU/2023/2048"⟩, ⟨31, "DU/2022/1854"⟩, ⟨99, "DU/2023/1355"⟩, ⟨123, "DU/2024/395"⟩, ⟨124, "DU/2024/572"⟩, ⟨150, "DU/2024/34"⟩, ⟨150, "DU/2004/1800"⟩, ⟨152, "DU/2023/2110"⟩, ⟨204, "DU/2023/1270"⟩, ⟨206, "DU/2023/2505"⟩, ⟨216, "DU/2024/977"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1137
