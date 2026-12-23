import PlLaw.Ext

/-! DU/2005/1399: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1399
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/150" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2003/1612" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/419" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2021/36" => .obowiazujacy
  | "DU/2023/1692" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/1990/95"⟩, ⟨63, "DU/2004/2135"⟩, ⟨72, "DU/2004/2135"⟩, ⟨90, "DU/2004/2135"⟩, ⟨91, "DU/2017/59"⟩, ⟨116, "DU/2011/654"⟩, ⟨116, "DU/2009/417"⟩, ⟨116, "DU/2009/419"⟩, ⟨116, "DU/2023/1692"⟩, ⟨117, "DU/2001/1381"⟩, ⟨119, "DU/2004/2135"⟩, ⟨164, "DU/2015/1844"⟩, ⟨187, "DU/2004/2135"⟩, ⟨213, "DU/2011/654"⟩, ⟨218, "DU/1998/1118"⟩, ⟨223, "DU/2011/654"⟩, ⟨265, "DU/1960/168"⟩, ⟨266, "DU/1960/168"⟩, ⟨270, "DU/1960/168"⟩, ⟨279, "DU/1994/414"⟩, ⟨293, "DU/2004/535"⟩, ⟨294, "DU/2021/36"⟩, ⟨296, "DU/2009/504"⟩, ⟨302, "DU/1994/414"⟩, ⟨371, "DU/2003/1612"⟩, ⟨372, "DU/1990/95"⟩, ⟨387, "DU/2024/1572"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨348, "DU/1994/96"⟩, ⟨416, "DU/1966/150"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1399
