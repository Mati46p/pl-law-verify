import PlLaw.Ext

/-! DU/2022/857: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_857
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/95" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2015/1890" => .uchylony
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/744" => .obowiazujacy
  | "DU/2017/919" => .obowiazujacy
  | "DU/2018/1103" => .obowiazujacy
  | "DU/2020/1057" => .uchylony
  | "DU/2020/805" => .uchylony
  | "DU/2020/866" => .obowiazujacy
  | "DU/2021/1038" => .obowiazujacy
  | "DU/2021/1192" => .obowiazujacy
  | "DU/2021/1243" => .obowiazujacy
  | "DU/2021/1535" => .obowiazujacy
  | "DU/2021/1676" => .obowiazujacy
  | "DU/2021/178" => .uchylony
  | "DU/2021/2105" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/528" => .uchylony
  | "DU/2022/547" => .uchylony
  | "DU/2022/559" => .uchylony
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2020/866"⟩, ⟨7, "DU/2017/919"⟩, ⟨15, "DU/2018/1103"⟩, ⟨15, "DU/2016/744"⟩, ⟨25, "DU/2022/583"⟩, ⟨25, "DU/2016/2260"⟩, ⟨25, "DU/1990/95"⟩, ⟨25, "DU/1998/578"⟩, ⟨25, "DU/1998/576"⟩, ⟨30, "DU/2021/1676"⟩, ⟨30, "DU/1993/34"⟩, ⟨34, "DU/2021/1192"⟩, ⟨34, "DU/2021/1535"⟩, ⟨34, "DU/2021/2105"⟩, ⟨34, "DU/2022/655"⟩, ⟨34, "DU/1996/492"⟩, ⟨37, "DU/2021/1038"⟩, ⟨37, "DU/2021/1243"⟩, ⟨37, "DU/2021/1535"⟩, ⟨37, "DU/2021/2490"⟩, ⟨37, "DU/2003/873"⟩, ⟨40, "DU/1990/95"⟩, ⟨52, "DU/1990/95"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨25, "DU/2022/559"⟩, ⟨25, "DU/2022/528"⟩, ⟨25, "DU/2022/547"⟩, ⟨25, "DU/2015/1890"⟩, ⟨30, "DU/2020/805"⟩, ⟨34, "DU/2021/178"⟩, ⟨37, "DU/2020/1057"⟩, ⟨40, "DU/2015/1890"⟩, ⟨52, "DU/2015/1890"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_857
