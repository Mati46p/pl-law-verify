import PlLaw.Ext

/-! DU/2023/1030: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1030
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1781" => .obowiazujacy
  | "DU/2020/2207" => .uchylony
  | "DU/2022/902" => .obowiazujacy
  | "DU/2023/1030" => .obowiazujacy
  | "DU/2023/1124" => .uchylony
  | "DU/2023/1136" => .uchylony
  | "DU/2023/1206" => .obowiazujacy
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1532" => .obowiazujacy
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1667" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1834" => .obowiazujacy
  | "DU/2023/1843" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/2505" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/624" => .obowiazujacy
  | "DU/2023/756" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2024/125" => .uchylony
  | "DU/2024/145" => .uchylony
  | "DU/2024/17" => .uchylony
  | "DU/2024/37" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1030"⟩, ⟨0, "DU/2023/1532"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2023/1030"⟩, ⟨3, "DU/2023/1532"⟩, ⟨12, "DU/1997/553"⟩, ⟨13, "DU/2023/1030"⟩, ⟨13, "DU/2023/1532"⟩, ⟨13, "DU/2010/1228"⟩, ⟨14, "DU/2010/1228"⟩, ⟨15, "DU/2016/2259"⟩, ⟨19, "DU/2009/1240"⟩, ⟨22, "DU/2023/1285"⟩, ⟨22, "DU/2023/1723"⟩, ⟨22, "DU/2023/1843"⟩, ⟨22, "DU/2018/723"⟩, ⟨23, "DU/2018/723"⟩, ⟨67, "DU/2022/902"⟩, ⟨67, "DU/2001/1198"⟩, ⟨75, "DU/2010/1228"⟩, ⟨83, "DU/2010/1228"⟩, ⟨102, "DU/2023/1667"⟩, ⟨102, "DU/2002/1679"⟩, ⟨103, "DU/2023/624"⟩, ⟨103, "DU/1981/101"⟩, ⟨107, "DU/1974/141"⟩, ⟨128, "DU/1997/555"⟩, ⟨131, "DU/1990/179"⟩, ⟨132, "DU/1990/179"⟩, ⟨133, "DU/1990/179"⟩, ⟨135, "DU/2023/1834"⟩, ⟨135, "DU/2023/1860"⟩, ⟨135, "DU/2002/676"⟩, ⟨136, "DU/2002/676"⟩, ⟨137, "DU/2002/676"⟩, ⟨149, "DU/2023/1206"⟩, ⟨149, "DU/2019/125"⟩, ⟨166, "DU/2023/803"⟩, ⟨166, "DU/1960/168"⟩, ⟨171, "DU/2023/2760"⟩, ⟨171, "DU/1966/151"⟩, ⟨173, "DU/1997/555"⟩, ⟨188, "DU/1997/555"⟩, ⟨204, "DU/1960/168"⟩, ⟨218, "DU/1964/296"⟩, ⟨221, "DU/1964/296"⟩, ⟨223, "DU/1960/168"⟩, ⟨225, "DU/2019/1781"⟩, ⟨225, "DU/2018/1000"⟩, ⟨227, "DU/1966/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/2024/17"⟩, ⟨13, "DU/2023/756"⟩, ⟨15, "DU/2024/125"⟩, ⟨19, "DU/2023/1270"⟩, ⟨22, "DU/2023/1124"⟩, ⟨102, "DU/2020/2207"⟩, ⟨107, "DU/2023/1465"⟩, ⟨128, "DU/2024/37"⟩, ⟨131, "DU/2024/145"⟩, ⟨135, "DU/2023/1136"⟩, ⟨166, "DU/2023/775"⟩, ⟨171, "DU/2023/2505"⟩, ⟨218, "DU/2023/1550"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1030
