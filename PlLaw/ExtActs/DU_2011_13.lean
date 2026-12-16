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
  | "DU/2025/1173" => .obowiazujacy
  | "DU/2025/1843" => .obowiazujacy
  | "DU/2026/912" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/2001/1371"⟩, ⟨39, "DU/2018/317"⟩, ⟨42, "DU/2001/1371"⟩, ⟨44, "DU/1997/602"⟩, ⟨49, "DU/2001/1371"⟩, ⟨70, "DU/2001/1371"⟩, ⟨71, "DU/2003/789"⟩, ⟨72, "DU/2003/789"⟩, ⟨75, "DU/2011/1368"⟩, ⟨76, "DU/2001/43"⟩, ⟨77, "DU/2001/1371"⟩, ⟨78, "DU/2003/789"⟩, ⟨79, "DU/2018/646"⟩, ⟨80, "DU/2001/1545"⟩, ⟨165, "DU/2018/317"⟩, ⟨169, "DU/1997/348"⟩, ⟨183, "DU/1997/348"⟩, ⟨227, "DU/1984/272"⟩, ⟨247, "DU/2001/1371"⟩, ⟨257, "DU/2023/1234"⟩, ⟨260, "DU/2019/2019"⟩, ⟨287, "DU/2019/2019"⟩, ⟨327, "DU/1984/272"⟩, ⟨397, "DU/2001/1371"⟩, ⟨399, "DU/2003/789"⟩, ⟨401, "DU/1984/272"⟩, ⟨409, "DU/2001/1371"⟩, ⟨410, "DU/2001/1371"⟩, ⟨411, "DU/1984/272"⟩, ⟨418, "DU/1984/272"⟩, ⟨421, "DU/1992/254"⟩, ⟨422, "DU/1974/117"⟩, ⟨423, "DU/1991/75"⟩, ⟨424, "DU/2017/59"⟩, ⟨424, "DU/1991/425"⟩, ⟨425, "DU/2018/1668"⟩, ⟨426, "DU/2006/1824"⟩, ⟨427, "DU/2007/1280"⟩, ⟨428, "DU/2011/1203"⟩, ⟨429, "DU/2015/693"⟩, ⟨430, "DU/1997/681"⟩, ⟨450, "DU/1984/272"⟩, ⟨465, "DU/1997/553"⟩, ⟨481, "DU/1984/272"⟩, ⟨493, "DU/2009/1240"⟩, ⟨498, "DU/2001/1371"⟩, ⟨501, "DU/1992/254"⟩, ⟨504, "DU/2003/789"⟩, ⟨520, "DU/2002/1270"⟩, ⟨523, "DU/2002/1270"⟩, ⟨529, "DU/2001/1371"⟩, ⟨530, "DU/2001/1371"⟩, ⟨537, "DU/1984/272"⟩, ⟨557, "DU/2001/1371"⟩, ⟨578, "DU/2026/912"⟩, ⟨582, "DU/2025/1173"⟩, ⟨584, "DU/2025/1843"⟩, ⟨588, "DU/2026/475"⟩, ⟨590, "DU/1992/254"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_13
