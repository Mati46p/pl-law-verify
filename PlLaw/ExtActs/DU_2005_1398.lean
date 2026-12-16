import PlLaw.Ext

/-! DU/2005/1398: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1398
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1967/110" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2001/1402" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2002/1955" => .obowiazujacy
  | "DU/2003/1300" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2702" => .obowiazujacy
  | "DU/2005/1415" => .obowiazujacy
  | "DU/2005/1459" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2014/24" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2019/1820" => .obowiazujacy
  | "DU/2023/1030" => .obowiazujacy
  | "DU/2024/1237" => .obowiazujacy
  | "DU/2025/1172" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨24, "DU/2001/747"⟩, ⟨51, "DU/1964/296"⟩, ⟨72, "DU/2003/717"⟩, ⟨79, "DU/1964/296"⟩, ⟨88, "DU/1964/296"⟩, ⟨89, "DU/1964/296"⟩, ⟨105, "DU/1964/296"⟩, ⟨166, "DU/1994/83"⟩, ⟨166, "DU/2001/508"⟩, ⟨166, "DU/2003/1300"⟩, ⟨166, "DU/2001/1402"⟩, ⟨167, "DU/1994/83"⟩, ⟨167, "DU/2001/1402"⟩, ⟨207, "DU/2001/747"⟩, ⟨208, "DU/2001/747"⟩, ⟨257, "DU/2010/675"⟩, ⟨477, "DU/2004/2702"⟩, ⟨496, "DU/1964/296"⟩, ⟨505, "DU/2005/1459"⟩, ⟨511, "DU/2002/1955"⟩, ⟨512, "DU/1991/75"⟩, ⟨514, "DU/1998/1016"⟩, ⟨521, "DU/1964/296"⟩, ⟨531, "DU/2007/331"⟩, ⟨537, "DU/2011/981"⟩, ⟨538, "DU/2005/1415"⟩, ⟨541, "DU/1964/93"⟩, ⟨542, "DU/2019/1820"⟩, ⟨543, "DU/2023/1030"⟩, ⟨549, "DU/2014/24"⟩, ⟨561, "DU/1964/296"⟩, ⟨569, "DU/2014/40"⟩, ⟨569, "DU/2003/873"⟩, ⟨575, "DU/1964/296"⟩, ⟨595, "DU/1964/296"⟩, ⟨635, "DU/2024/1237"⟩, ⟨637, "DU/2025/1157"⟩, ⟨639, "DU/2025/1172"⟩, ⟨640, "DU/2025/769"⟩, ⟨641, "DU/2024/1237"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨633, "DU/1967/110"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1398
