import PlLaw.Ext

/-! DU/2021/1551: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_1551
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2016/1202" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1989/163"⟩, ⟨13, "DU/2019/2019"⟩, ⟨14, "DU/1997/741"⟩, ⟨16, "DU/1997/741"⟩, ⟨20, "DU/1994/414"⟩, ⟨20, "DU/1997/741"⟩, ⟨20, "DU/1960/168"⟩, ⟨56, "DU/2009/1240"⟩, ⟨67, "DU/2016/1202"⟩, ⟨78, "DU/2009/1240"⟩, ⟨120, "DU/2019/2019"⟩, ⟨126, "DU/2000/1037"⟩, ⟨147, "DU/1997/741"⟩, ⟨160, "DU/2003/1568"⟩, ⟨161, "DU/1985/60"⟩, ⟨163, "DU/1989/163"⟩, ⟨164, "DU/1991/335"⟩, ⟨183, "DU/1997/741"⟩, ⟨194, "DU/1960/168"⟩, ⟨195, "DU/1960/168"⟩, ⟨196, "DU/1960/168"⟩, ⟨221, "DU/2008/1227"⟩, ⟨223, "DU/2015/1777"⟩, ⟨223, "DU/2003/717"⟩, ⟨233, "DU/2004/880"⟩, ⟨247, "DU/2003/1568"⟩, ⟨256, "DU/2017/1566"⟩, ⟨257, "DU/2017/1566"⟩, ⟨258, "DU/2017/1566"⟩, ⟨264, "DU/2008/1227"⟩, ⟨292, "DU/1997/741"⟩, ⟨306, "DU/1997/741"⟩, ⟨307, "DU/1997/741"⟩, ⟨321, "DU/1997/741"⟩, ⟨322, "DU/1997/741"⟩, ⟨323, "DU/1997/741"⟩, ⟨325, "DU/1997/741"⟩, ⟨340, "DU/1997/741"⟩, ⟨346, "DU/1960/168"⟩, ⟨348, "DU/1960/168"⟩, ⟨350, "DU/2002/1270"⟩, ⟨352, "DU/2008/1227"⟩, ⟨353, "DU/2008/1227"⟩, ⟨356, "DU/1960/168"⟩, ⟨357, "DU/1960/168"⟩, ⟨358, "DU/1960/168"⟩, ⟨359, "DU/1960/168"⟩, ⟨362, "DU/2008/1227"⟩, ⟨365, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_1551
