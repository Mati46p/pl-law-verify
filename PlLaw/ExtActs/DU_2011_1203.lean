import PlLaw.Ext

/-! DU/2011/1203: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1203
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/117" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2009/419" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2025/1180" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨25, "DU/1998/1117"⟩, ⟨26, "DU/1990/179"⟩, ⟨27, "DU/1990/462"⟩, ⟨29, "DU/2018/138"⟩, ⟨30, "DU/2002/676"⟩, ⟨30, "DU/2006/709"⟩, ⟨31, "DU/1991/400"⟩, ⟨33, "DU/1974/117"⟩, ⟨33, "DU/1994/36"⟩, ⟨33, "DU/1994/214"⟩, ⟨33, "DU/1998/1118"⟩, ⟨33, "DU/2002/1673"⟩, ⟨33, "DU/1991/24"⟩, ⟨34, "DU/1974/117"⟩, ⟨34, "DU/1994/214"⟩, ⟨34, "DU/1998/1118"⟩, ⟨34, "DU/1991/24"⟩, ⟨35, "DU/1994/36"⟩, ⟨35, "DU/1998/1118"⟩, ⟨37, "DU/2022/655"⟩, ⟨49, "DU/1998/1118"⟩, ⟨50, "DU/2011/654"⟩, ⟨107, "DU/1960/168"⟩, ⟨142, "DU/2022/655"⟩, ⟨172, "DU/2004/2135"⟩, ⟨189, "DU/2004/2135"⟩, ⟨219, "DU/2004/2135"⟩, ⟨225, "DU/2004/593"⟩, ⟨228, "DU/2004/2135"⟩, ⟨240, "DU/2009/419"⟩, ⟨240, "DU/2004/2135"⟩, ⟨295, "DU/1974/117"⟩, ⟨392, "DU/1974/141"⟩, ⟨419, "DU/1994/214"⟩, ⟨424, "DU/1998/1118"⟩, ⟨426, "DU/1998/1118"⟩, ⟨429, "DU/1998/1118"⟩, ⟨429, "DU/1964/93"⟩, ⟨441, "DU/1998/1118"⟩, ⟨491, "DU/1960/168"⟩, ⟨531, "DU/2025/1180"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨28, "DU/2001/298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1203
