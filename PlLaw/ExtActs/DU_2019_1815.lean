import PlLaw.Ext

/-! DU/2019/1815: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1815
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2017/2184" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2010/675"⟩, ⟨53, "DU/1985/60"⟩, ⟨67, "DU/1990/95"⟩, ⟨70, "DU/1991/444"⟩, ⟨71, "DU/1994/414"⟩, ⟨86, "DU/1998/576"⟩, ⟨89, "DU/1998/578"⟩, ⟨92, "DU/2001/627"⟩, ⟨111, "DU/2003/717"⟩, ⟨120, "DU/2004/880"⟩, ⟨144, "DU/2005/1398"⟩, ⟨145, "DU/2005/1399"⟩, ⟨148, "DU/2008/1227"⟩, ⟨151, "DU/2017/2184"⟩, ⟨156, "DU/2018/2161"⟩, ⟨160, "DU/2009/1240"⟩, ⟨181, "DU/2008/1227"⟩, ⟨182, "DU/2003/721"⟩, ⟨213, "DU/2020/695"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨125, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1815
