import PlLaw.Ext

/-! DU/2002/1922: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1922
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1998/1121" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2006/1354" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2013/1304" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/1540" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2025/1077" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨36, "DU/2004/1546"⟩, ⟨38, "DU/2017/1529"⟩, ⟨41, "DU/2006/1658"⟩, ⟨41, "DU/2011/1385"⟩, ⟨45, "DU/2006/1354"⟩, ⟨46, "DU/2006/1844"⟩, ⟨47, "DU/1995/654"⟩, ⟨48, "DU/2013/1304"⟩, ⟨49, "DU/2018/1540"⟩, ⟨51, "DU/2011/1385"⟩, ⟨51, "DU/2006/1844"⟩, ⟨62, "DU/1997/938"⟩, ⟨97, "DU/2008/1459"⟩, ⟨99, "DU/2025/1077"⟩, ⟨100, "DU/2024/1473"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨19, "DU/1998/1121"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1922
