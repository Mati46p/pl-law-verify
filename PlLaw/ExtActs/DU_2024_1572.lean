import PlLaw.Ext

/-! DU/2024/1572: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1572
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/363" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1991/350"⟩, ⟨7, "DU/1991/350"⟩, ⟨8, "DU/1998/930"⟩, ⟨18, "DU/1992/86"⟩, ⟨51, "DU/2011/981"⟩, ⟨79, "DU/2011/981"⟩, ⟨134, "DU/1998/578"⟩, ⟨156, "DU/1995/702"⟩, ⟨207, "DU/1997/926"⟩, ⟨258, "DU/2017/59"⟩, ⟨266, "DU/1982/19"⟩, ⟨270, "DU/2011/814"⟩, ⟨273, "DU/2017/2203"⟩, ⟨306, "DU/2009/1240"⟩, ⟨309, "DU/2009/1240"⟩, ⟨322, "DU/2004/880"⟩, ⟨323, "DU/2004/880"⟩, ⟨390, "DU/2017/2203"⟩, ⟨413, "DU/2002/1204"⟩, ⟨453, "DU/1994/363"⟩, ⟨462, "DU/2022/655"⟩, ⟨474, "DU/2022/655"⟩, ⟨506, "DU/2011/1385"⟩, ⟨507, "DU/2009/1240"⟩, ⟨668, "DU/2001/627"⟩, ⟨674, "DU/2015/478"⟩, ⟨676, "DU/1991/493"⟩, ⟨677, "DU/2011/654"⟩, ⟨704, "DU/2019/1123"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨750, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1572
