import PlLaw.Ext

/-! DU/2023/1053: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1053
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2021/2389" => .obowiazujacy
  | "DU/2021/2448" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2470" => .uchylony
  | "DU/2023/1047" => .uchylony
  | "DU/2023/200" => .uchylony
  | "DU/2023/202" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/347" => .obowiazujacy
  | "DU/2023/547" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/742" => .uchylony
  | "DU/2023/851" => .uchylony
  | "DU/2023/919" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2023/240"⟩, ⟨1, "DU/2023/347"⟩, ⟨1, "DU/2023/641"⟩, ⟨1, "DU/2010/523"⟩, ⟨17, "DU/2023/919"⟩, ⟨17, "DU/1997/602"⟩, ⟨20, "DU/1997/777"⟩, ⟨21, "DU/2023/547"⟩, ⟨21, "DU/2013/628"⟩, ⟨22, "DU/2021/2389"⟩, ⟨23, "DU/2021/2448"⟩, ⟨24, "DU/2022/1933"⟩, ⟨26, "DU/2018/1668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2022/2470"⟩, ⟨17, "DU/2023/1047"⟩, ⟨20, "DU/2023/200"⟩, ⟨21, "DU/2023/202"⟩, ⟨22, "DU/2023/851"⟩, ⟨26, "DU/2023/742"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1053
