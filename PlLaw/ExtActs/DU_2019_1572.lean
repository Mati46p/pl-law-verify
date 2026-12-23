import PlLaw.Ext

/-! DU/2019/1572: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1572
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/461" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/491" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2023/203" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/2023/203"⟩, ⟨70, "DU/2006/1658"⟩, ⟨76, "DU/2006/1658"⟩, ⟨99, "DU/2004/1546"⟩, ⟨100, "DU/1994/591"⟩, ⟨102, "DU/2004/1546"⟩, ⟨103, "DU/2004/1546"⟩, ⟨104, "DU/2004/1546"⟩, ⟨105, "DU/2004/1546"⟩, ⟨111, "DU/2018/2215"⟩, ⟨112, "DU/2007/590"⟩, ⟨115, "DU/1990/461"⟩, ⟨116, "DU/2006/1658"⟩, ⟨120, "DU/1994/591"⟩, ⟨121, "DU/2000/1037"⟩, ⟨147, "DU/2004/1546"⟩, ⟨151, "DU/2004/1546"⟩, ⟨172, "DU/2006/1658"⟩, ⟨176, "DU/1997/484"⟩, ⟨179, "DU/2006/1658"⟩, ⟨180, "DU/1994/627"⟩, ⟨182, "DU/2009/100"⟩, ⟨183, "DU/2009/1240"⟩, ⟨186, "DU/2009/1240"⟩, ⟨191, "DU/1994/591"⟩, ⟨192, "DU/2009/1240"⟩, ⟨214, "DU/2009/1240"⟩, ⟨235, "DU/2009/1240"⟩, ⟨237, "DU/2000/1037"⟩, ⟨243, "DU/2007/1379"⟩, ⟨244, "DU/2011/981"⟩, ⟨245, "DU/2011/981"⟩, ⟨247, "DU/2007/1379"⟩, ⟨254, "DU/1997/484"⟩, ⟨255, "DU/1997/484"⟩, ⟨280, "DU/1990/461"⟩, ⟨288, "DU/1994/591"⟩, ⟨292, "DU/1990/461"⟩, ⟨309, "DU/2018/646"⟩, ⟨323, "DU/2018/646"⟩, ⟨341, "DU/1997/484"⟩, ⟨345, "DU/1994/627"⟩, ⟨348, "DU/1997/926"⟩, ⟨350, "DU/1997/769"⟩, ⟨352, "DU/2010/1427"⟩, ⟨364, "DU/1990/461"⟩, ⟨379, "DU/2009/1240"⟩, ⟨392, "DU/2022/1079"⟩, ⟨392, "DU/2004/1546"⟩, ⟨395, "DU/2004/1546"⟩, ⟨396, "DU/2000/1037"⟩, ⟨405, "DU/2000/1037"⟩, ⟨407, "DU/2000/1037"⟩, ⟨410, "DU/2005/1538"⟩, ⟨410, "DU/2004/1546"⟩, ⟨423, "DU/2000/1037"⟩, ⟨428, "DU/2004/1546"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨427, "DU/2005/491"⟩, ⟨443, "DU/2005/491"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1572
