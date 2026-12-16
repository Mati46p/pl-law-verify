import PlLaw.Ext

/-! DU/2023/28: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_28
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2024/1635" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1994/388"⟩, ⟨16, "DU/1994/414"⟩, ⟨17, "DU/1994/414"⟩, ⟨46, "DU/2021/1177"⟩, ⟨51, "DU/1997/939"⟩, ⟨55, "DU/1994/388"⟩, ⟨56, "DU/1997/741"⟩, ⟨121, "DU/2001/27"⟩, ⟨126, "DU/2006/1844"⟩, ⟨127, "DU/2001/733"⟩, ⟨141, "DU/1964/93"⟩, ⟨145, "DU/1964/93"⟩, ⟨149, "DU/1995/654"⟩, ⟨151, "DU/2001/27"⟩, ⟨153, "DU/2001/27"⟩, ⟨157, "DU/2001/27"⟩, ⟨158, "DU/2001/27"⟩, ⟨159, "DU/2001/27"⟩, ⟨168, "DU/2004/1291"⟩, ⟨182, "DU/1995/654"⟩, ⟨187, "DU/2004/1291"⟩, ⟨232, "DU/2024/1635"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_28
