import PlLaw.Ext

/-! DU/2005/719: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_719
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1571" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/1680" => .obowiazujacy
  | "DU/2019/2146" => .uchylony
  | "DU/2019/2217" => .obowiazujacy
  | "DU/2019/2357" => .uchylony
  | "DU/2019/351" => .uchylony
  | "DU/2019/505" => .uchylony
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1180" => .obowiazujacy
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | "DU/2020/321" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/89" => .uchylony
  | "DU/2020/895" => .uchylony
  | "DU/2020/95" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2019/2217"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2019/2217"⟩, ⟨17, "DU/2020/284"⟩, ⟨17, "DU/2020/288"⟩, ⟨17, "DU/2020/321"⟩, ⟨17, "DU/2020/1086"⟩, ⟨17, "DU/1997/939"⟩, ⟨22, "DU/2020/1180"⟩, ⟨22, "DU/2015/1844"⟩, ⟨23, "DU/2015/1844"⟩, ⟨25, "DU/2015/1844"⟩, ⟨26, "DU/2015/1844"⟩, ⟨27, "DU/2015/1844"⟩, ⟨29, "DU/2020/284"⟩, ⟨29, "DU/2020/288"⟩, ⟨29, "DU/2020/568"⟩, ⟨29, "DU/2005/1538"⟩, ⟨35, "DU/2020/695"⟩, ⟨35, "DU/2004/1546"⟩, ⟨41, "DU/2000/1037"⟩, ⟨43, "DU/2015/1844"⟩, ⟨46, "DU/2019/1495"⟩, ⟨46, "DU/2019/1571"⟩, ⟨46, "DU/2019/1655"⟩, ⟨46, "DU/2019/1680"⟩, ⟨46, "DU/2020/568"⟩, ⟨46, "DU/1994/591"⟩, ⟨52, "DU/2000/1037"⟩, ⟨68, "DU/2000/1037"⟩, ⟨146, "DU/2000/1037"⟩, ⟨224, "DU/2005/1538"⟩, ⟨267, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/2146"⟩, ⟨17, "DU/2019/2357"⟩, ⟨22, "DU/2020/895"⟩, ⟨29, "DU/2020/89"⟩, ⟨35, "DU/2020/95"⟩, ⟨41, "DU/2019/505"⟩, ⟨46, "DU/2019/351"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_719
