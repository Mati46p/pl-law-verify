import PlLaw.Ext

/-! DU/2023/1114: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1114
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/32" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/2133" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1997/939"⟩, ⟨7, "DU/1994/414"⟩, ⟨9, "DU/1994/414"⟩, ⟨10, "DU/1994/414"⟩, ⟨15, "DU/1997/776"⟩, ⟨16, "DU/2023/28"⟩, ⟨17, "DU/1994/388"⟩, ⟨18, "DU/2001/27"⟩, ⟨19, "DU/2021/2133"⟩, ⟨21, "DU/2001/733"⟩, ⟨40, "DU/1994/414"⟩, ⟨46, "DU/1994/414"⟩, ⟨51, "DU/1997/939"⟩, ⟨77, "DU/1991/350"⟩, ⟨90, "DU/1991/350"⟩, ⟨91, "DU/1991/350"⟩, ⟨101, "DU/1991/350"⟩, ⟨102, "DU/1991/350"⟩, ⟨104, "DU/1997/939"⟩, ⟨125, "DU/2001/27"⟩, ⟨126, "DU/2001/27"⟩, ⟨127, "DU/1995/654"⟩, ⟨128, "DU/1994/414"⟩, ⟨142, "DU/1983/207"⟩, ⟨147, "DU/1998/1118"⟩, ⟨148, "DU/1996/32"⟩, ⟨156, "DU/1991/350"⟩, ⟨162, "DU/2021/1177"⟩, ⟨167, "DU/2001/27"⟩, ⟨168, "DU/2001/27"⟩, ⟨169, "DU/1995/654"⟩, ⟨172, "DU/1994/414"⟩, ⟨183, "DU/1997/553"⟩, ⟨193, "DU/1964/59"⟩, ⟨257, "DU/1997/884"⟩, ⟨261, "DU/2022/1488"⟩, ⟨262, "DU/2022/1488"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1114
