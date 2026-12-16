import PlLaw.Ext

/-! DU/1997/884: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_884
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2211" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/470" => .uchylony
  | "DU/2022/511" => .uchylony
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1394" => .obowiazujacy
  | "DU/2023/1414" => .obowiazujacy
  | "DU/2023/221" => .uchylony
  | "DU/2023/334" => .uchylony
  | "DU/2023/57" => .uchylony
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/2185"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1997/884"⟩, ⟨1, "DU/2022/2185"⟩, ⟨25, "DU/2023/641"⟩, ⟨25, "DU/2023/803"⟩, ⟨25, "DU/2023/1414"⟩, ⟨25, "DU/2018/646"⟩, ⟨25, "DU/2018/649"⟩, ⟨27, "DU/2022/2185"⟩, ⟨27, "DU/2023/1394"⟩, ⟨27, "DU/2017/2361"⟩, ⟨147, "DU/2023/803"⟩, ⟨147, "DU/1960/168"⟩, ⟨148, "DU/1960/168"⟩, ⟨149, "DU/2016/65"⟩, ⟨192, "DU/2023/1123"⟩, ⟨192, "DU/2023/1234"⟩, ⟨192, "DU/2005/565"⟩, ⟨231, "DU/2005/565"⟩, ⟨254, "DU/2018/646"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/2211"⟩, ⟨25, "DU/2023/221"⟩, ⟨25, "DU/2022/470"⟩, ⟨27, "DU/2022/511"⟩, ⟨147, "DU/2023/775"⟩, ⟨149, "DU/2023/334"⟩, ⟨192, "DU/2023/57"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_884
