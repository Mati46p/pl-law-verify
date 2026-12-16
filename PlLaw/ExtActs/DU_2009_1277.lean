import PlLaw.Ext

/-! DU/2009/1277: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1277
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/494" => .uchylony
  | "DU/1998/94" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1277" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/2084" => .uchylony
  | "DU/2022/1188" => .uchylony
  | "DU/2023/1195" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1641" => .obowiazujacy
  | "DU/2023/1914" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1914"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2009/1277"⟩, ⟨1, "DU/2023/1914"⟩, ⟨8, "DU/2023/1195"⟩, ⟨8, "DU/2023/1234"⟩, ⟨8, "DU/2023/1641"⟩, ⟨8, "DU/1996/492"⟩, ⟨58, "DU/1974/141"⟩, ⟨59, "DU/2008/1505"⟩, ⟨59, "DU/2009/1241"⟩, ⟨75, "DU/1974/141"⟩, ⟨78, "DU/2001/1800"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/2084"⟩, ⟨8, "DU/2022/1188"⟩, ⟨58, "DU/1998/94"⟩, ⟨62, "DU/2001/1403"⟩, ⟨64, "DU/2001/1403"⟩, ⟨78, "DU/1996/494"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1277
