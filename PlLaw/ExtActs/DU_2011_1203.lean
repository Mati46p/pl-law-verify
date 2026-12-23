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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/1998/1117"⟩, ⟨27, "DU/1990/179"⟩, ⟨28, "DU/1990/462"⟩, ⟨30, "DU/2018/138"⟩, ⟨31, "DU/2002/676"⟩, ⟨31, "DU/2006/709"⟩, ⟨32, "DU/1991/400"⟩, ⟨34, "DU/1974/117"⟩, ⟨34, "DU/1994/36"⟩, ⟨34, "DU/1994/214"⟩, ⟨34, "DU/1998/1118"⟩, ⟨34, "DU/2002/1673"⟩, ⟨34, "DU/1991/24"⟩, ⟨35, "DU/1974/117"⟩, ⟨35, "DU/1994/214"⟩, ⟨35, "DU/1998/1118"⟩, ⟨35, "DU/1991/24"⟩, ⟨36, "DU/1994/36"⟩, ⟨36, "DU/1998/1118"⟩, ⟨38, "DU/2022/655"⟩, ⟨50, "DU/1998/1118"⟩, ⟨51, "DU/2011/654"⟩, ⟨108, "DU/1960/168"⟩, ⟨140, "DU/2022/655"⟩, ⟨169, "DU/2004/2135"⟩, ⟨185, "DU/2004/2135"⟩, ⟨211, "DU/2004/2135"⟩, ⟨217, "DU/2004/593"⟩, ⟨220, "DU/2004/2135"⟩, ⟨232, "DU/2009/419"⟩, ⟨232, "DU/2004/2135"⟩, ⟨287, "DU/1974/117"⟩, ⟨381, "DU/1974/141"⟩, ⟨408, "DU/1994/214"⟩, ⟨412, "DU/1998/1118"⟩, ⟨414, "DU/1998/1118"⟩, ⟨417, "DU/1998/1118"⟩, ⟨417, "DU/1964/93"⟩, ⟨429, "DU/1998/1118"⟩, ⟨479, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨29, "DU/2001/298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1203
