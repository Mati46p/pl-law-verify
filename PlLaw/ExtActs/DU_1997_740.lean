import PlLaw.Ext

/-! DU/1997/740: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_740
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1961/42" => .uchylony
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1989/92" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2002/110" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2010/1496" => .uchylony
  | "DU/2013/628" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | "DU/2025/179" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/1999/549"⟩, ⟨186, "DU/2018/1629"⟩, ⟨191, "DU/2018/1629"⟩, ⟨272, "DU/2015/1272"⟩, ⟨319, "DU/2018/646"⟩, ⟨345, "DU/2016/65"⟩, ⟨353, "DU/2017/59"⟩, ⟨354, "DU/2017/59"⟩, ⟨363, "DU/1974/141"⟩, ⟨364, "DU/1989/92"⟩, ⟨365, "DU/2016/65"⟩, ⟨387, "DU/2006/1635"⟩, ⟨394, "DU/1971/114"⟩, ⟨398, "DU/1971/114"⟩, ⟨411, "DU/1997/776"⟩, ⟨413, "DU/1974/141"⟩, ⟨417, "DU/1974/141"⟩, ⟨441, "DU/2013/628"⟩, ⟨444, "DU/2013/628"⟩, ⟨445, "DU/2013/628"⟩, ⟨462, "DU/2002/110"⟩, ⟨618, "DU/2021/255"⟩, ⟨619, "DU/2024/1907"⟩, ⟨620, "DU/2025/179"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨42, "DU/2010/1496"⟩, ⟨616, "DU/1961/42"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_740
