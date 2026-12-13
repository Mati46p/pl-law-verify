import PlLaw.Ext

/-! DU/2023/1394: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1394
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/91" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2017/2361" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2020/1517" => .obowiazujacy
  | "DU/2022/1191" => .uchylony
  | "DU/2022/1648" => .uchylony
  | "DU/2022/1799" => .uchylony
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2277" => .uchylony
  | "DU/2022/2324" => .uchylony
  | "DU/2022/2360" => .uchylony
  | "DU/2022/2581" => .obowiazujacy
  | "DU/2022/2640" => .obowiazujacy
  | "DU/2022/511" => .uchylony
  | "DU/2023/1028" => .uchylony
  | "DU/2023/1047" => .uchylony
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2023/1278" => .uchylony
  | "DU/2023/1285" => .obowiazujacy
  | "DU/2023/497" => .obowiazujacy
  | "DU/2023/528" => .uchylony
  | "DU/2023/875" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/91"⟩, ⟨3, "DU/1997/602"⟩, ⟨25, "DU/1997/939"⟩, ⟨28, "DU/2022/2640"⟩, ⟨28, "DU/2023/1123"⟩, ⟨28, "DU/2003/1152"⟩, ⟨31, "DU/2022/1933"⟩, ⟨31, "DU/2022/2581"⟩, ⟨34, "DU/2012/855"⟩, ⟨37, "DU/2010/530"⟩, ⟨40, "DU/2023/497"⟩, ⟨40, "DU/2010/1427"⟩, ⟨43, "DU/2023/1285"⟩, ⟨43, "DU/2011/715"⟩, ⟨44, "DU/2022/2640"⟩, ⟨44, "DU/2011/1175"⟩, ⟨45, "DU/2022/2185"⟩, ⟨45, "DU/2017/2361"⟩, ⟨46, "DU/2018/317"⟩, ⟨49, "DU/2020/1517"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1799"⟩, ⟨3, "DU/2023/1047"⟩, ⟨25, "DU/2022/2324"⟩, ⟨28, "DU/2022/2277"⟩, ⟨31, "DU/2022/1648"⟩, ⟨31, "DU/2004/1800"⟩, ⟨34, "DU/2023/1278"⟩, ⟨37, "DU/2023/528"⟩, ⟨40, "DU/2022/1191"⟩, ⟨43, "DU/2023/1028"⟩, ⟨44, "DU/2022/2360"⟩, ⟨45, "DU/2022/511"⟩, ⟨46, "DU/2023/875"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1394
