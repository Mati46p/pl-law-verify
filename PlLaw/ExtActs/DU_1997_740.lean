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
  | "DU/1991/131" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2002/110" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/1999/549"⟩, ⟨42, "DU/2021/255"⟩, ⟨56, "DU/2007/590"⟩, ⟨57, "DU/2006/1119"⟩, ⟨62, "DU/2021/234"⟩, ⟨62, "DU/2008/1055"⟩, ⟨69, "DU/2007/590"⟩, ⟨73, "DU/2008/1055"⟩, ⟨74, "DU/1991/131"⟩, ⟨75, "DU/1991/131"⟩, ⟨76, "DU/2021/234"⟩, ⟨77, "DU/2021/234"⟩, ⟨202, "DU/2018/1629"⟩, ⟨207, "DU/2018/1629"⟩, ⟨287, "DU/2015/1272"⟩, ⟨334, "DU/2018/646"⟩, ⟨361, "DU/2016/65"⟩, ⟨369, "DU/2017/59"⟩, ⟨370, "DU/2017/59"⟩, ⟨379, "DU/1974/141"⟩, ⟨380, "DU/1989/92"⟩, ⟨381, "DU/2016/65"⟩, ⟨403, "DU/2006/1635"⟩, ⟨410, "DU/1971/114"⟩, ⟨414, "DU/1971/114"⟩, ⟨427, "DU/1997/776"⟩, ⟨429, "DU/1974/141"⟩, ⟨433, "DU/1974/141"⟩, ⟨456, "DU/2013/628"⟩, ⟨460, "DU/2013/628"⟩, ⟨461, "DU/2013/628"⟩, ⟨462, "DU/2013/628"⟩, ⟨462, "DU/2008/1055"⟩, ⟨463, "DU/2008/1055"⟩, ⟨464, "DU/2013/628"⟩, ⟨466, "DU/2013/628"⟩, ⟨481, "DU/2002/110"⟩, ⟨498, "DU/2021/234"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨642, "DU/1961/42"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_740
