import PlLaw.Ext

/-! DU/2024/1863: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1863
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2023/120" => .uchylony
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/295" => .obowiazujacy
  | "DU/2024/1034" => .uchylony
  | "DU/2024/1035" => .uchylony
  | "DU/2024/1565" => .obowiazujacy
  | "DU/2024/1635" => .obowiazujacy
  | "DU/2024/1646" => .uchylony
  | "DU/2024/1669" => .uchylony
  | "DU/2024/1685" => .obowiazujacy
  | "DU/2024/352" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/619" => .obowiazujacy
  | "DU/2024/620" => .uchylony
  | "DU/2024/722" => .obowiazujacy
  | "DU/2024/838" => .uchylony
  | "DU/2024/979" => .uchylony
  | "DU/2024/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/295"⟩, ⟨0, "DU/2023/1598"⟩, ⟨0, "DU/2024/619"⟩, ⟨0, "DU/2024/1685"⟩, ⟨0, "DU/1994/591"⟩, ⟨84, "DU/2017/1089"⟩, ⟨297, "DU/1997/769"⟩, ⟨308, "DU/2024/1685"⟩, ⟨308, "DU/1997/939"⟩, ⟨319, "DU/2024/1635"⟩, ⟨319, "DU/2000/1252"⟩, ⟨320, "DU/2004/1546"⟩, ⟨324, "DU/2024/722"⟩, ⟨324, "DU/2005/1538"⟩, ⟨331, "DU/2005/1539"⟩, ⟨338, "DU/2024/1565"⟩, ⟨338, "DU/2015/1844"⟩, ⟨349, "DU/2019/53"⟩, ⟨350, "DU/2022/1488"⟩, ⟨356, "DU/2023/1723"⟩, ⟨357, "DU/2024/619"⟩, ⟨402, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/120"⟩, ⟨84, "DU/2024/1035"⟩, ⟨297, "DU/2024/979"⟩, ⟨308, "DU/2024/1646"⟩, ⟨319, "DU/2024/352"⟩, ⟨320, "DU/2024/1034"⟩, ⟨331, "DU/2024/620"⟩, ⟨338, "DU/2024/838"⟩, ⟨349, "DU/2024/1669"⟩, ⟨350, "DU/2024/984"⟩, ⟨402, "DU/2024/572"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1863
