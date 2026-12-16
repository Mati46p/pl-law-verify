import PlLaw.Ext

/-! DU/1999/1255: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_1255
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1995/163" => .uchylony
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2018/2232" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2023/1270" => .uchylony
  | "DU/2023/2692" => .uchylony
  | "DU/2024/123" => .obowiazujacy
  | "DU/2024/334" => .obowiazujacy
  | "DU/2024/390" => .uchylony
  | "DU/2024/497" => .uchylony
  | "DU/2024/863" => .obowiazujacy
  | "DU/2024/986" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/123"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1999/1255"⟩, ⟨1, "DU/2024/123"⟩, ⟨4, "DU/2009/1240"⟩, ⟨9, "DU/2024/863"⟩, ⟨9, "DU/1998/887"⟩, ⟨28, "DU/2024/334"⟩, ⟨28, "DU/2016/177"⟩, ⟨28, "DU/2001/1070"⟩, ⟨29, "DU/1982/19"⟩, ⟨43, "DU/2015/1240"⟩, ⟨46, "DU/1982/19"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/2692"⟩, ⟨4, "DU/2023/1270"⟩, ⟨9, "DU/2024/497"⟩, ⟨28, "DU/2024/390"⟩, ⟨29, "DU/2024/986"⟩, ⟨43, "DU/2018/2232"⟩, ⟨68, "DU/1995/163"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_1255
