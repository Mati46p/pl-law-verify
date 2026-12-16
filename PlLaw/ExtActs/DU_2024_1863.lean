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
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2024/619" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/591"⟩, ⟨3, "DU/2018/1629"⟩, ⟨85, "DU/2018/649"⟩, ⟨97, "DU/2017/1089"⟩, ⟨100, "DU/1994/591"⟩, ⟨127, "DU/2018/1668"⟩, ⟨357, "DU/1997/769"⟩, ⟨368, "DU/1997/939"⟩, ⟨379, "DU/2000/1252"⟩, ⟨380, "DU/2004/1546"⟩, ⟨384, "DU/2005/1538"⟩, ⟨385, "DU/2017/1089"⟩, ⟨386, "DU/2017/1089"⟩, ⟨391, "DU/2005/1539"⟩, ⟨392, "DU/1994/591"⟩, ⟨396, "DU/1994/591"⟩, ⟨398, "DU/2015/1844"⟩, ⟨409, "DU/2019/53"⟩, ⟨410, "DU/2022/1488"⟩, ⟨414, "DU/1994/591"⟩, ⟨416, "DU/2023/1723"⟩, ⟨417, "DU/2024/619"⟩, ⟨464, "DU/1960/168"⟩, ⟨535, "DU/1997/769"⟩, ⟨535, "DU/2004/1546"⟩, ⟨535, "DU/2015/1844"⟩, ⟨535, "DU/2023/1723"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1863
