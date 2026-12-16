import PlLaw.Ext

/-! DU/2018/416: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_416
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1995/528" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2010/1158" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2018/416" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/1805" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/447" => .uchylony
  | "DU/2023/171" => .uchylony
  | "DU/2023/403" => .obowiazujacy
  | "DU/2023/535" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/818" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2018/416"⟩, ⟨0, "DU/2023/403"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2018/416"⟩, ⟨3, "DU/2023/403"⟩, ⟨6, "DU/1995/528"⟩, ⟨6, "DU/1999/1085"⟩, ⟨7, "DU/2010/1158"⟩, ⟨30, "DU/2023/803"⟩, ⟨30, "DU/1960/168"⟩, ⟨38, "DU/1960/168"⟩, ⟨48, "DU/1964/296"⟩, ⟨71, "DU/1964/296"⟩, ⟨74, "DU/1990/179"⟩, ⟨93, "DU/2022/1700"⟩, ⟨93, "DU/2022/2140"⟩, ⟨93, "DU/2023/403"⟩, ⟨93, "DU/2023/535"⟩, ⟨93, "DU/2023/818"⟩, ⟨93, "DU/2011/887"⟩, ⟨109, "DU/2011/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨30, "DU/2023/775"⟩, ⟨48, "DU/2021/1805"⟩, ⟨74, "DU/2023/171"⟩, ⟨93, "DU/2022/447"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_416
