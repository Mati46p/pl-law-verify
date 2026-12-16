import PlLaw.Ext

/-! DU/2024/1572: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2024_1572
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1992/428" => .obowiazujacy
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
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1717" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1991/350"⟩, ⟨7, "DU/1991/350"⟩, ⟨8, "DU/1998/930"⟩, ⟨19, "DU/1992/86"⟩, ⟨52, "DU/2011/981"⟩, ⟨80, "DU/2011/981"⟩, ⟨137, "DU/1998/578"⟩, ⟨159, "DU/1995/702"⟩, ⟨211, "DU/1997/926"⟩, ⟨214, "DU/1997/926"⟩, ⟨267, "DU/2017/59"⟩, ⟨275, "DU/1982/19"⟩, ⟨279, "DU/2011/814"⟩, ⟨282, "DU/2017/2203"⟩, ⟨316, "DU/2009/1240"⟩, ⟨320, "DU/2009/1240"⟩, ⟨333, "DU/2004/880"⟩, ⟨334, "DU/2004/880"⟩, ⟨402, "DU/2017/2203"⟩, ⟨427, "DU/2002/1204"⟩, ⟨467, "DU/1994/363"⟩, ⟨476, "DU/2022/655"⟩, ⟨490, "DU/2022/655"⟩, ⟨523, "DU/2011/1385"⟩, ⟨524, "DU/2009/1240"⟩, ⟨660, "DU/2001/627"⟩, ⟨666, "DU/2015/478"⟩, ⟨668, "DU/1991/493"⟩, ⟨669, "DU/2011/654"⟩, ⟨695, "DU/2019/1123"⟩, ⟨747, "DU/2025/1659"⟩, ⟨748, "DU/2009/1240"⟩, ⟨749, "DU/2017/2203"⟩, ⟨750, "DU/2005/1399"⟩, ⟨751, "DU/2018/2161"⟩, ⟨752, "DU/1991/350"⟩, ⟨753, "DU/1992/86"⟩, ⟨754, "DU/1992/428"⟩, ⟨755, "DU/2024/1717"⟩, ⟨756, "DU/2017/730"⟩, ⟨757, "DU/2022/583"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨741, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2024_1572
