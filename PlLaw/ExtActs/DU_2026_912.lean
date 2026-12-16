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
def okRefs : List ExtRef := [⟨9, "DU/1990/95"⟩, ⟨9, "DU/1998/578"⟩, ⟨55, "DU/1990/95"⟩, ⟨59, "DU/1990/95"⟩, ⟨62, "DU/1990/95"⟩, ⟨64, "DU/1990/95"⟩, ⟨95, "DU/1990/95"⟩, ⟨105, "DU/1990/95"⟩, ⟨131, "DU/2013/21"⟩, ⟨141, "DU/1990/95"⟩, ⟨147, "DU/1997/43"⟩, ⟨149, "DU/1990/95"⟩, ⟨150, "DU/2006/1658"⟩, ⟨155, "DU/1998/576"⟩, ⟨160, "DU/2009/1240"⟩, ⟨167, "DU/1989/104"⟩, ⟨193, "DU/1998/576"⟩, ⟨267, "DU/1998/576"⟩, ⟨290, "DU/1998/576"⟩, ⟨291, "DU/1997/679"⟩, ⟨319, "DU/1998/576"⟩, ⟨323, "DU/2018/1668"⟩, ⟨358, "DU/2001/627"⟩, ⟨366, "DU/2024/1572"⟩, ⟨367, "DU/2024/1572"⟩, ⟨368, "DU/2024/1572"⟩, ⟨374, "DU/2024/1572"⟩, ⟨375, "DU/2024/1572"⟩, ⟨380, "DU/1997/926"⟩, ⟨381, "DU/1984/272"⟩, ⟨387, "DU/1990/95"⟩, ⟨388, "DU/1991/493"⟩, ⟨389, "DU/1992/86"⟩, ⟨390, "DU/1996/622"⟩, ⟨393, "DU/2013/21"⟩, ⟨394, "DU/1997/741"⟩, ⟨395, "DU/1998/578"⟩, ⟨396, "DU/2000/718"⟩, ⟨402, "DU/2001/627"⟩, ⟨415, "DU/2003/717"⟩, ⟨419, "DU/2003/789"⟩, ⟨422, "DU/2004/880"⟩, ⟨426, "DU/2006/1635"⟩, ⟨427, "DU/2009/1240"⟩, ⟨428, "DU/1990/95"⟩, ⟨428, "DU/1998/578"⟩, ⟨428, "DU/1998/576"⟩, ⟨428, "DU/2017/730"⟩, ⟨428, "DU/2026/912"⟩, ⟨429, "DU/2017/730"⟩, ⟨430, "DU/2011/13"⟩, ⟨431, "DU/2015/478"⟩, ⟨434, "DU/2015/1777"⟩, ⟨438, "DU/2017/730"⟩, ⟨503, "DU/2018/1668"⟩, ⟨520, "DU/2019/1123"⟩, ⟨527, "DU/2019/1818"⟩, ⟨548, "DU/2022/857"⟩, ⟨548, "DU/1990/95"⟩, ⟨548, "DU/1998/578"⟩, ⟨548, "DU/1998/576"⟩, ⟨549, "DU/2022/1079"⟩, ⟨549, "DU/1990/95"⟩, ⟨549, "DU/2017/730"⟩, ⟨549, "DU/2026/912"⟩, ⟨549, "DU/1998/578"⟩, ⟨573, "DU/2009/1240"⟩, ⟨580, "DU/2011/13"⟩, ⟨587, "DU/1984/272"⟩, ⟨587, "DU/1992/86"⟩, ⟨587, "DU/1998/578"⟩, ⟨587, "DU/2003/717"⟩, ⟨587, "DU/2009/1240"⟩, ⟨587, "DU/2015/1777"⟩, ⟨587, "DU/2019/1123"⟩, ⟨587, "DU/2022/857"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_912
