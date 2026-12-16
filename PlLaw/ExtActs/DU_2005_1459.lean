import PlLaw.Ext

/-! DU/2005/1459: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1459
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1945/279" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/781" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1209" => .uchylony
  | "DU/2001/1299" => .uchylony
  | "DU/2002/984" => .uchylony
  | "DU/2003/24" => .uchylony
  | "DU/2003/592" => .obowiazujacy
  | "DU/2005/1459" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1314" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2023/1463" => .obowiazujacy
  | "DU/2023/344" => .uchylony
  | "DU/2024/236" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1463"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2005/1459"⟩, ⟨1, "DU/2023/1463"⟩, ⟨3, "DU/1964/93"⟩, ⟨6, "DU/1945/279"⟩, ⟨19, "DU/1964/93"⟩, ⟨29, "DU/1997/741"⟩, ⟨33, "DU/2018/646"⟩, ⟨45, "DU/2018/646"⟩, ⟨46, "DU/1997/741"⟩, ⟨47, "DU/1997/741"⟩, ⟨48, "DU/1997/741"⟩, ⟨49, "DU/1997/741"⟩, ⟨68, "DU/2003/592"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1314"⟩, ⟨6, "DU/1985/99"⟩, ⟨29, "DU/2023/344"⟩, ⟨33, "DU/2024/236"⟩, ⟨67, "DU/2001/1299"⟩, ⟨67, "DU/2002/984"⟩, ⟨67, "DU/1997/781"⟩, ⟨68, "DU/2001/1209"⟩, ⟨68, "DU/2002/984"⟩, ⟨68, "DU/2003/24"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1459
