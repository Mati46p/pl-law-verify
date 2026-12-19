import PlLaw.Ext

/-! DU/2026/912: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_912
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/272" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/857" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2026/912" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/1990/95"⟩, ⟨9, "DU/1998/578"⟩, ⟨55, "DU/1990/95"⟩, ⟨59, "DU/1990/95"⟩, ⟨62, "DU/1990/95"⟩, ⟨64, "DU/1990/95"⟩, ⟨95, "DU/1990/95"⟩, ⟨105, "DU/1990/95"⟩, ⟨131, "DU/2013/21"⟩, ⟨141, "DU/1990/95"⟩, ⟨147, "DU/1997/43"⟩, ⟨149, "DU/1990/95"⟩, ⟨150, "DU/2006/1658"⟩, ⟨155, "DU/1998/576"⟩, ⟨160, "DU/2009/1240"⟩, ⟨167, "DU/1989/104"⟩, ⟨193, "DU/1998/576"⟩, ⟨267, "DU/1998/576"⟩, ⟨290, "DU/1998/576"⟩, ⟨291, "DU/1997/679"⟩, ⟨319, "DU/1998/576"⟩, ⟨323, "DU/2018/1668"⟩, ⟨358, "DU/2001/627"⟩, ⟨366, "DU/2024/1572"⟩, ⟨367, "DU/2024/1572"⟩, ⟨368, "DU/2024/1572"⟩, ⟨374, "DU/2024/1572"⟩, ⟨375, "DU/2024/1572"⟩, ⟨380, "DU/1997/926"⟩, ⟨381, "DU/1984/272"⟩, ⟨387, "DU/1990/95"⟩, ⟨388, "DU/1991/493"⟩, ⟨389, "DU/1992/86"⟩, ⟨390, "DU/1996/622"⟩, ⟨393, "DU/2013/21"⟩, ⟨394, "DU/1997/741"⟩, ⟨395, "DU/1998/578"⟩, ⟨396, "DU/2000/718"⟩, ⟨402, "DU/2001/627"⟩, ⟨418, "DU/2003/717"⟩, ⟨422, "DU/2003/789"⟩, ⟨425, "DU/2004/880"⟩, ⟨429, "DU/2006/1635"⟩, ⟨430, "DU/2009/1240"⟩, ⟨431, "DU/1990/95"⟩, ⟨431, "DU/1998/578"⟩, ⟨431, "DU/1998/576"⟩, ⟨431, "DU/2017/730"⟩, ⟨431, "DU/2026/912"⟩, ⟨432, "DU/2017/730"⟩, ⟨433, "DU/2011/13"⟩, ⟨434, "DU/2015/478"⟩, ⟨437, "DU/2015/1777"⟩, ⟨441, "DU/2017/730"⟩, ⟨515, "DU/2024/1572"⟩, ⟨522, "DU/2018/1668"⟩, ⟨539, "DU/2019/1123"⟩, ⟨546, "DU/2019/1818"⟩, ⟨567, "DU/2022/857"⟩, ⟨567, "DU/1990/95"⟩, ⟨567, "DU/1998/578"⟩, ⟨567, "DU/1998/576"⟩, ⟨568, "DU/2022/1079"⟩, ⟨568, "DU/1990/95"⟩, ⟨568, "DU/2017/730"⟩, ⟨568, "DU/2026/912"⟩, ⟨568, "DU/1998/578"⟩, ⟨592, "DU/2009/1240"⟩, ⟨599, "DU/2011/13"⟩, ⟨606, "DU/1984/272"⟩, ⟨606, "DU/1992/86"⟩, ⟨606, "DU/1998/578"⟩, ⟨606, "DU/2003/717"⟩, ⟨606, "DU/2009/1240"⟩, ⟨606, "DU/2015/1777"⟩, ⟨606, "DU/2019/1123"⟩, ⟨606, "DU/2022/857"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_912
