import PlLaw.Ext

/-! DU/2023/181: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_181
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2019/1820" => .obowiazujacy
  | "DU/2020/2219" => .uchylony
  | "DU/2021/1904" => .uchylony
  | "DU/2022/1125" => .uchylony
  | "DU/2022/1215" => .uchylony
  | "DU/2022/1259" => .obowiazujacy
  | "DU/2022/1459" => .obowiazujacy
  | "DU/2022/1510" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2290" => .uchylony
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/480" => .obowiazujacy
  | "DU/2023/31" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1820"⟩, ⟨67, "DU/2022/1459"⟩, ⟨67, "DU/1981/101"⟩, ⟨68, "DU/1982/214"⟩, ⟨71, "DU/2005/1398"⟩, ⟨72, "DU/2022/2600"⟩, ⟨72, "DU/2016/862"⟩, ⟨73, "DU/2022/480"⟩, ⟨73, "DU/2022/1259"⟩, ⟨73, "DU/2022/2280"⟩, ⟨73, "DU/2022/2600"⟩, ⟨73, "DU/2018/5"⟩, ⟨80, "DU/2022/1700"⟩, ⟨80, "DU/2022/2140"⟩, ⟨80, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/2219"⟩, ⟨67, "DU/2022/1215"⟩, ⟨68, "DU/2022/2290"⟩, ⟨71, "DU/2022/1125"⟩, ⟨72, "DU/2023/31"⟩, ⟨73, "DU/2021/1904"⟩, ⟨80, "DU/2022/1510"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_181
