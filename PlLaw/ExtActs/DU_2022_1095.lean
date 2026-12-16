import PlLaw.Ext

/-! DU/2022/1095: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1095
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1967" => .obowiazujacy
  | "DU/2022/1095" => .obowiazujacy
  | "DU/2022/2301" => .uchylony
  | "DU/2023/1030" => .obowiazujacy
  | "DU/2023/1532" => .obowiazujacy
  | "DU/2023/1675" => .obowiazujacy
  | "DU/2023/1717" => .obowiazujacy
  | "DU/2023/1859" => .obowiazujacy
  | "DU/2023/1938" => .obowiazujacy
  | "DU/2023/1939" => .obowiazujacy
  | "DU/2023/1972" => .obowiazujacy
  | "DU/2023/605" => .obowiazujacy
  | "DU/2023/650" => .obowiazujacy
  | "DU/2023/756" => .uchylony
  | "DU/2023/991" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2022/1095"⟩, ⟨0, "DU/2023/1717"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2022/1095"⟩, ⟨3, "DU/2023/1717"⟩, ⟨9, "DU/2023/1675"⟩, ⟨9, "DU/2023/1972"⟩, ⟨9, "DU/2011/654"⟩, ⟨35, "DU/2011/654"⟩, ⟨39, "DU/2023/1030"⟩, ⟨39, "DU/2023/1532"⟩, ⟨39, "DU/2010/1228"⟩, ⟨101, "DU/2019/1967"⟩, ⟨102, "DU/2011/654"⟩, ⟨104, "DU/2019/1967"⟩, ⟨165, "DU/2023/605"⟩, ⟨165, "DU/2023/650"⟩, ⟨165, "DU/2023/1859"⟩, ⟨165, "DU/2023/1938"⟩, ⟨165, "DU/2001/1381"⟩, ⟨173, "DU/2001/1381"⟩, ⟨174, "DU/2001/1381"⟩, ⟨185, "DU/2001/1381"⟩, ⟨186, "DU/2023/1939"⟩, ⟨186, "DU/2005/1485"⟩, ⟨197, "DU/2001/1381"⟩, ⟨198, "DU/2005/1485"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/2023/991"⟩, ⟨39, "DU/2023/756"⟩, ⟨165, "DU/2022/2301"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1095
