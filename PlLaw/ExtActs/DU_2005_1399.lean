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
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2021/36" => .obowiazujacy
  | "DU/2023/1692" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨27, "DU/1990/95"⟩, ⟨64, "DU/2004/2135"⟩, ⟨73, "DU/2004/2135"⟩, ⟨91, "DU/2004/2135"⟩, ⟨92, "DU/2017/59"⟩, ⟨117, "DU/2011/654"⟩, ⟨117, "DU/2009/417"⟩, ⟨117, "DU/2009/419"⟩, ⟨117, "DU/2023/1692"⟩, ⟨118, "DU/2001/1381"⟩, ⟨120, "DU/2004/2135"⟩, ⟨166, "DU/2015/1844"⟩, ⟨189, "DU/2004/2135"⟩, ⟨215, "DU/2011/654"⟩, ⟨220, "DU/1998/1118"⟩, ⟨225, "DU/2011/654"⟩, ⟨269, "DU/1960/168"⟩, ⟨270, "DU/1960/168"⟩, ⟨274, "DU/1960/168"⟩, ⟨283, "DU/1994/414"⟩, ⟨297, "DU/2004/535"⟩, ⟨298, "DU/2021/36"⟩, ⟨300, "DU/2009/504"⟩, ⟨306, "DU/1994/414"⟩, ⟨376, "DU/2003/1612"⟩, ⟨377, "DU/1990/95"⟩, ⟨392, "DU/2024/1572"⟩, ⟨419, "DU/2011/981"⟩, ⟨420, "DU/2024/1572"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨352, "DU/1994/96"⟩, ⟨415, "DU/1966/150"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1399
