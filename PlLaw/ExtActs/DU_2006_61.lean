import PlLaw.Ext

/-! DU/2006/61: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_61
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2023/110" => .obowiazujacy
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/21" => .uchylony
  | "DU/2023/2778" => .uchylony
  | "DU/2024/1034" => .uchylony
  | "DU/2024/123" => .obowiazujacy
  | "DU/2024/18" => .obowiazujacy
  | "DU/2024/291" => .obowiazujacy
  | "DU/2024/321" => .uchylony
  | "DU/2024/356" => .uchylony
  | "DU/2024/545" => .uchylony
  | "DU/2024/561" => .uchylony
  | "DU/2024/697" => .uchylony
  | "DU/2024/731" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/96" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2006/61"⟩, ⟨1, "DU/2023/1720"⟩, ⟨2, "DU/2024/123"⟩, ⟨4, "DU/2023/1720"⟩, ⟨5, "DU/2024/123"⟩, ⟨19, "DU/2024/731"⟩, ⟨19, "DU/2003/789"⟩, ⟨21, "DU/2024/18"⟩, ⟨21, "DU/2024/96"⟩, ⟨21, "DU/2000/1037"⟩, ⟨24, "DU/2024/834"⟩, ⟨24, "DU/2018/1089"⟩, ⟨25, "DU/2003/789"⟩, ⟨26, "DU/2003/789"⟩, ⟨33, "DU/2003/789"⟩, ⟨33, "DU/2011/13"⟩, ⟨34, "DU/2000/948"⟩, ⟨35, "DU/2000/948"⟩, ⟨37, "DU/2003/789"⟩, ⟨38, "DU/2000/948"⟩, ⟨44, "DU/2003/789"⟩, ⟨47, "DU/1994/627"⟩, ⟨53, "DU/2004/1546"⟩, ⟨82, "DU/2009/1240"⟩, ⟨88, "DU/2024/291"⟩, ⟨88, "DU/1997/484"⟩, ⟨90, "DU/1997/484"⟩, ⟨98, "DU/2023/110"⟩, ⟨98, "DU/1997/940"⟩, ⟨99, "DU/2004/1546"⟩, ⟨110, "DU/2003/789"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/21"⟩, ⟨19, "DU/2024/697"⟩, ⟨24, "DU/2024/545"⟩, ⟨30, "DU/2024/356"⟩, ⟨30, "DU/2003/1966"⟩, ⟨33, "DU/2023/2778"⟩, ⟨34, "DU/2024/561"⟩, ⟨47, "DU/2024/321"⟩, ⟨53, "DU/2024/1034"⟩, ⟨82, "DU/2023/1270"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_61
