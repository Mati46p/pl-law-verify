import PlLaw.Ext

/-! DU/2023/1705: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1705
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2022/1467" => .uchylony
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/2253" => .uchylony
  | "DU/2022/2280" => .obowiazujacy
  | "DU/2022/2436" => .obowiazujacy
  | "DU/2022/2587" => .uchylony
  | "DU/2022/2647" => .uchylony
  | "DU/2022/2651" => .uchylony
  | "DU/2023/1059" => .obowiazujacy
  | "DU/2023/1068" => .uchylony
  | "DU/2023/1634" => .uchylony
  | "DU/2023/1689" => .uchylony
  | "DU/2023/685" => .uchylony
  | "DU/2023/739" => .obowiazujacy
  | "DU/2023/753" => .uchylony
  | "DU/2023/825" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/1488"⟩, ⟨0, "DU/2022/2280"⟩, ⟨0, "DU/2022/2436"⟩, ⟨0, "DU/2023/739"⟩, ⟨0, "DU/2023/825"⟩, ⟨0, "DU/2000/1037"⟩, ⟨107, "DU/1991/350"⟩, ⟨117, "DU/1992/86"⟩, ⟨141, "DU/2023/825"⟩, ⟨141, "DU/1997/769"⟩, ⟨152, "DU/1997/926"⟩, ⟨162, "DU/2000/580"⟩, ⟨165, "DU/2002/1270"⟩, ⟨169, "DU/2023/825"⟩, ⟨169, "DU/2006/1119"⟩, ⟨173, "DU/2007/331"⟩, ⟨174, "DU/2023/825"⟩, ⟨174, "DU/2016/996"⟩, ⟨175, "DU/2023/1059"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1467"⟩, ⟨107, "DU/2022/2647"⟩, ⟨117, "DU/2022/2587"⟩, ⟨141, "DU/2023/685"⟩, ⟨152, "DU/2022/2651"⟩, ⟨162, "DU/2023/1068"⟩, ⟨165, "DU/2023/1634"⟩, ⟨169, "DU/2023/753"⟩, ⟨173, "DU/2023/1689"⟩, ⟨174, "DU/2022/2253"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1705
