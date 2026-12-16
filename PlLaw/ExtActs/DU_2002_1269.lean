import PlLaw.Ext

/-! DU/2002/1269: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1269
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/1125" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1269" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2018/577" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/2492" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2024/334" => .obowiazujacy
  | "DU/2024/622" => .obowiazujacy
  | "DU/2024/935" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1615"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2002/1269"⟩, ⟨1, "DU/2023/1615"⟩, ⟨23, "DU/2002/1270"⟩, ⟨37, "DU/2002/1270"⟩, ⟨66, "DU/2024/334"⟩, ⟨66, "DU/2001/1070"⟩, ⟨67, "DU/2001/1070"⟩, ⟨79, "DU/2001/1070"⟩, ⟨166, "DU/2024/622"⟩, ⟨166, "DU/2018/5"⟩, ⟨167, "DU/1998/1125"⟩, ⟨247, "DU/2001/1070"⟩, ⟨248, "DU/2018/5"⟩, ⟨250, "DU/2002/1271"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/2492"⟩, ⟨23, "DU/2024/935"⟩, ⟨167, "DU/2018/577"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1269
