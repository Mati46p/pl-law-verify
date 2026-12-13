import PlLaw.Ext

/-! DU/2018/12: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_12
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2003/1503" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2007/136" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2017/1057" => .uchylony
  | "DU/2017/1158" => .uchylony
  | "DU/2017/1332" => .uchylony
  | "DU/2017/1452" => .obowiazujacy
  | "DU/2017/1481" => .uchylony
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/1579" => .uchylony
  | "DU/2017/2018" => .obowiazujacy
  | "DU/2017/2093" => .uchylony
  | "DU/2017/2200" => .uchylony
  | "DU/2017/2201" => .obowiazujacy
  | "DU/2017/2222" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1985/60"⟩, ⟨19, "DU/2017/1529"⟩, ⟨19, "DU/1994/414"⟩, ⟨20, "DU/1994/627"⟩, ⟨38, "DU/2001/1371"⟩, ⟨53, "DU/2007/136"⟩, ⟨63, "DU/2017/1452"⟩, ⟨63, "DU/2017/2201"⟩, ⟨63, "DU/2010/618"⟩, ⟨65, "DU/2017/2018"⟩, ⟨77, "DU/2012/1529"⟩, ⟨79, "DU/2016/1920"⟩, ⟨82, "DU/1993/211"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2222"⟩, ⟨19, "DU/2017/1332"⟩, ⟨20, "DU/2017/1057"⟩, ⟨38, "DU/2017/2200"⟩, ⟨53, "DU/2017/2093"⟩, ⟨63, "DU/2017/1158"⟩, ⟨65, "DU/2017/1579"⟩, ⟨65, "DU/2004/177"⟩, ⟨77, "DU/2017/1481"⟩, ⟨79, "DU/2004/177"⟩, ⟨82, "DU/2003/1503"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_12
