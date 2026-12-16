import PlLaw.Ext

/-! DU/2019/1572: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1572
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/461" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/491" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2023/203" => .obowiazujacy
  | "DU/2025/1216" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2023/203"⟩, ⟨71, "DU/2006/1658"⟩, ⟨77, "DU/2006/1658"⟩, ⟨100, "DU/2004/1546"⟩, ⟨101, "DU/1994/591"⟩, ⟨105, "DU/2004/1546"⟩, ⟨111, "DU/2018/2215"⟩, ⟨112, "DU/2007/590"⟩, ⟨116, "DU/1990/461"⟩, ⟨121, "DU/1994/591"⟩, ⟨122, "DU/2000/1037"⟩, ⟨149, "DU/2004/1546"⟩, ⟨153, "DU/2004/1546"⟩, ⟨178, "DU/1997/484"⟩, ⟨181, "DU/2006/1658"⟩, ⟨182, "DU/1994/627"⟩, ⟨184, "DU/2009/100"⟩, ⟨185, "DU/2009/1240"⟩, ⟨188, "DU/2009/1240"⟩, ⟨193, "DU/1994/591"⟩, ⟨194, "DU/2009/1240"⟩, ⟨216, "DU/2009/1240"⟩, ⟨237, "DU/2009/1240"⟩, ⟨239, "DU/2000/1037"⟩, ⟨246, "DU/1997/484"⟩, ⟨247, "DU/1997/484"⟩, ⟨272, "DU/1990/461"⟩, ⟨281, "DU/1994/591"⟩, ⟨285, "DU/1990/461"⟩, ⟨302, "DU/2018/646"⟩, ⟨316, "DU/2018/646"⟩, ⟨334, "DU/1997/484"⟩, ⟨338, "DU/1994/627"⟩, ⟨341, "DU/1997/926"⟩, ⟨343, "DU/1997/769"⟩, ⟨345, "DU/2010/1427"⟩, ⟨357, "DU/1990/461"⟩, ⟨372, "DU/2009/1240"⟩, ⟨374, "DU/2022/1079"⟩, ⟨374, "DU/2004/1546"⟩, ⟨377, "DU/2004/1546"⟩, ⟨378, "DU/2000/1037"⟩, ⟨387, "DU/2000/1037"⟩, ⟨389, "DU/2000/1037"⟩, ⟨405, "DU/2000/1037"⟩, ⟨410, "DU/2004/1546"⟩, ⟨429, "DU/2025/1216"⟩, ⟨431, "DU/2025/769"⟩, ⟨436, "DU/1992/86"⟩, ⟨438, "DU/2025/352"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨409, "DU/2005/491"⟩, ⟨425, "DU/2005/491"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1572
