import PlLaw.Ext

/-! DU/2023/1114: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1114
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1990/461" => .obowiazujacy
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
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/2133" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | "DU/2025/1077" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1997/939"⟩, ⟨7, "DU/1994/414"⟩, ⟨9, "DU/1994/414"⟩, ⟨10, "DU/1994/414"⟩, ⟨16, "DU/1997/776"⟩, ⟨17, "DU/2023/28"⟩, ⟨18, "DU/1994/388"⟩, ⟨19, "DU/2001/27"⟩, ⟨20, "DU/2021/2133"⟩, ⟨22, "DU/2001/733"⟩, ⟨39, "DU/1994/414"⟩, ⟨45, "DU/1994/414"⟩, ⟨50, "DU/1997/939"⟩, ⟨71, "DU/1991/350"⟩, ⟨82, "DU/1991/350"⟩, ⟨83, "DU/1991/350"⟩, ⟨93, "DU/1991/350"⟩, ⟨94, "DU/1991/350"⟩, ⟨96, "DU/1997/939"⟩, ⟨118, "DU/2001/27"⟩, ⟨119, "DU/2001/27"⟩, ⟨120, "DU/1995/654"⟩, ⟨121, "DU/1994/414"⟩, ⟨134, "DU/1983/207"⟩, ⟨138, "DU/1998/1118"⟩, ⟨138, "DU/1996/32"⟩, ⟨145, "DU/1991/350"⟩, ⟨151, "DU/2021/1177"⟩, ⟨156, "DU/2001/27"⟩, ⟨157, "DU/2001/27"⟩, ⟨158, "DU/1995/654"⟩, ⟨160, "DU/1994/414"⟩, ⟨169, "DU/1997/553"⟩, ⟨179, "DU/1964/59"⟩, ⟨234, "DU/1997/884"⟩, ⟨238, "DU/2022/1488"⟩, ⟨239, "DU/2022/1488"⟩, ⟨323, "DU/2025/1077"⟩, ⟨338, "DU/2021/2133"⟩, ⟨339, "DU/1990/461"⟩, ⟨340, "DU/1995/654"⟩, ⟨341, "DU/2018/1540"⟩, ⟨342, "DU/2021/1177"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1114
