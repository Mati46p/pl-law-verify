import PlLaw.Ext

/-! DU/2008/1656: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1656
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2023/1251" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/164" => .uchylony
  | "DU/2023/1667" => .obowiazujacy
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/2110" => .uchylony
  | "DU/2024/1034" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1243" => .obowiazujacy
  | "DU/2024/497" => .uchylony
  | "DU/2024/731" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/863" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2008/1656"⟩, ⟨1, "DU/2023/1667"⟩, ⟨2, "DU/2024/1243"⟩, ⟨4, "DU/2023/1667"⟩, ⟨5, "DU/2024/1243"⟩, ⟨9, "DU/2023/1429"⟩, ⟨9, "DU/2023/1672"⟩, ⟨9, "DU/2024/834"⟩, ⟨9, "DU/2024/858"⟩, ⟨9, "DU/2024/1243"⟩, ⟨9, "DU/1998/1118"⟩, ⟨17, "DU/2024/863"⟩, ⟨17, "DU/2024/1243"⟩, ⟨17, "DU/1998/887"⟩, ⟨18, "DU/1998/887"⟩, ⟨19, "DU/1998/887"⟩, ⟨53, "DU/2024/731"⟩, ⟨53, "DU/2024/1222"⟩, ⟨53, "DU/2002/1112"⟩, ⟨129, "DU/1998/887"⟩, ⟨186, "DU/2004/1546"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/164"⟩, ⟨9, "DU/2023/1251"⟩, ⟨17, "DU/2024/497"⟩, ⟨53, "DU/2023/2110"⟩, ⟨186, "DU/2024/1034"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1656
