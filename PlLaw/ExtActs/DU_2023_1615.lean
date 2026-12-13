import PlLaw.Ext

/-! DU/2023/1615: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1615
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/59" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1269" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2020/1359" => .uchylony
  | "DU/2021/1990" => .uchylony
  | "DU/2021/269" => .uchylony
  | "DU/2022/1799" => .uchylony
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2305" => .uchylony
  | "DU/2022/2492" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1378" => .uchylony
  | "DU/2023/1394" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1606" => .obowiazujacy
  | "DU/2023/1610" => .uchylony
  | "DU/2023/217" => .uchylony
  | "DU/2023/347" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/803" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨11, "DU/2022/2140"⟩, ⟨11, "DU/2023/1606"⟩, ⟨11, "DU/1964/59"⟩, ⟨16, "DU/2023/1429"⟩, ⟨16, "DU/2023/1606"⟩, ⟨16, "DU/1964/296"⟩, ⟨33, "DU/2022/1846"⟩, ⟨33, "DU/2022/2185"⟩, ⟨33, "DU/2023/803"⟩, ⟨33, "DU/1989/163"⟩, ⟨38, "DU/2023/1394"⟩, ⟨38, "DU/1991/91"⟩, ⟨39, "DU/2001/1070"⟩, ⟨55, "DU/2002/1269"⟩, ⟨56, "DU/2011/714"⟩, ⟨59, "DU/2014/1741"⟩, ⟨60, "DU/2023/347"⟩, ⟨60, "DU/2023/641"⟩, ⟨60, "DU/2022/655"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1610"⟩, ⟨11, "DU/2020/1359"⟩, ⟨16, "DU/2023/1550"⟩, ⟨33, "DU/2021/1990"⟩, ⟨38, "DU/2022/1799"⟩, ⟨39, "DU/2023/217"⟩, ⟨55, "DU/2022/2492"⟩, ⟨56, "DU/2021/269"⟩, ⟨59, "DU/2023/1378"⟩, ⟨60, "DU/2022/2305"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1615
