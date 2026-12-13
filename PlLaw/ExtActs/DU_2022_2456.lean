import PlLaw.Ext

/-! DU/2022/2456: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2456
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/654" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2001/734" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2021/1057" => .uchylony
  | "DU/2021/2021" => .uchylony
  | "DU/2021/2224" => .uchylony
  | "DU/2022/101" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1561" => .obowiazujacy
  | "DU/2022/172" => .uchylony
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/377" => .uchylony
  | "DU/2022/807" => .obowiazujacy
  | "DU/2022/975" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/807"⟩, ⟨0, "DU/2022/1561"⟩, ⟨0, "DU/1995/654"⟩, ⟨17, "DU/2022/975"⟩, ⟨17, "DU/2022/1561"⟩, ⟨17, "DU/2001/733"⟩, ⟨18, "DU/2022/1561"⟩, ⟨18, "DU/2001/734"⟩, ⟨23, "DU/2022/1561"⟩, ⟨23, "DU/2002/1922"⟩, ⟨26, "DU/2022/1561"⟩, ⟨26, "DU/2006/1844"⟩, ⟨33, "DU/2008/1459"⟩, ⟨61, "DU/2008/1459"⟩, ⟨116, "DU/2022/1079"⟩, ⟨116, "DU/2022/1846"⟩, ⟨116, "DU/2006/1658"⟩, ⟨121, "DU/2006/1658"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/2224"⟩, ⟨17, "DU/2022/172"⟩, ⟨18, "DU/2021/2021"⟩, ⟨23, "DU/2022/101"⟩, ⟨26, "DU/2022/377"⟩, ⟨116, "DU/2021/1057"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2456
