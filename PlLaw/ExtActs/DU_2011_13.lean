import PlLaw.Ext

/-! DU/2011/13: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_13
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/117" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2006/1824" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2015/693" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/317" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/2001/1371"⟩, ⟨38, "DU/2018/317"⟩, ⟨41, "DU/2001/1371"⟩, ⟨43, "DU/1997/602"⟩, ⟨48, "DU/2001/1371"⟩, ⟨69, "DU/2001/1371"⟩, ⟨70, "DU/2003/789"⟩, ⟨71, "DU/2003/789"⟩, ⟨74, "DU/2011/1368"⟩, ⟨75, "DU/2001/43"⟩, ⟨76, "DU/2001/1371"⟩, ⟨77, "DU/2003/789"⟩, ⟨78, "DU/2018/646"⟩, ⟨79, "DU/2001/1545"⟩, ⟨163, "DU/2018/317"⟩, ⟨167, "DU/1997/348"⟩, ⟨181, "DU/1997/348"⟩, ⟨222, "DU/1984/272"⟩, ⟨242, "DU/2001/1371"⟩, ⟨253, "DU/2023/1234"⟩, ⟨256, "DU/2019/2019"⟩, ⟨283, "DU/2019/2019"⟩, ⟨323, "DU/1984/272"⟩, ⟨393, "DU/2001/1371"⟩, ⟨395, "DU/2003/789"⟩, ⟨397, "DU/1984/272"⟩, ⟨405, "DU/2001/1371"⟩, ⟨406, "DU/2001/1371"⟩, ⟨407, "DU/1984/272"⟩, ⟨414, "DU/1984/272"⟩, ⟨417, "DU/1992/254"⟩, ⟨418, "DU/1974/117"⟩, ⟨419, "DU/1991/75"⟩, ⟨420, "DU/2017/59"⟩, ⟨420, "DU/1991/425"⟩, ⟨421, "DU/2018/1668"⟩, ⟨422, "DU/2006/1824"⟩, ⟨423, "DU/2007/1280"⟩, ⟨424, "DU/2011/1203"⟩, ⟨425, "DU/2015/693"⟩, ⟨426, "DU/1997/681"⟩, ⟨446, "DU/1984/272"⟩, ⟨461, "DU/1997/553"⟩, ⟨477, "DU/1984/272"⟩, ⟨489, "DU/2009/1240"⟩, ⟨494, "DU/2001/1371"⟩, ⟨497, "DU/1992/254"⟩, ⟨500, "DU/2003/789"⟩, ⟨516, "DU/2002/1270"⟩, ⟨519, "DU/2002/1270"⟩, ⟨525, "DU/2001/1371"⟩, ⟨526, "DU/2001/1371"⟩, ⟨533, "DU/1984/272"⟩, ⟨576, "DU/2001/1371"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_13
