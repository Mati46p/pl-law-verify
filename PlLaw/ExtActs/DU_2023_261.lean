import PlLaw.Ext

/-! DU/2023/261: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_261
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/2000/1098" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2017/2036" => .uchylony
  | "DU/2018/1137" => .obowiazujacy
  | "DU/2018/2175" => .uchylony
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/2197" => .obowiazujacy
  | "DU/2020/1500" => .uchylony
  | "DU/2020/1955" => .uchylony
  | "DU/2022/1061" => .uchylony
  | "DU/2022/1115" => .obowiazujacy
  | "DU/2022/1250" => .obowiazujacy
  | "DU/2022/1604" => .obowiazujacy
  | "DU/2022/1624" => .uchylony
  | "DU/2022/1650" => .uchylony
  | "DU/2022/1694" => .uchylony
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2257" => .uchylony
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/2642" => .obowiazujacy
  | "DU/2022/2687" => .obowiazujacy
  | "DU/2022/457" => .uchylony
  | "DU/2022/515" => .uchylony
  | "DU/2022/896" => .uchylony
  | "DU/2023/185" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/1604"⟩, ⟨0, "DU/2022/2185"⟩, ⟨0, "DU/2022/2687"⟩, ⟨0, "DU/2011/1368"⟩, ⟨126, "DU/2022/1115"⟩, ⟨126, "DU/2022/1855"⟩, ⟨126, "DU/2022/2600"⟩, ⟨126, "DU/2023/185"⟩, ⟨126, "DU/1990/462"⟩, ⟨129, "DU/1991/131"⟩, ⟨139, "DU/2022/1250"⟩, ⟨139, "DU/1995/243"⟩, ⟨142, "DU/1997/44"⟩, ⟨150, "DU/1997/348"⟩, ⟨153, "DU/2000/1098"⟩, ⟨154, "DU/2022/2642"⟩, ⟨154, "DU/2001/1545"⟩, ⟨159, "DU/2008/1055"⟩, ⟨192, "DU/2022/2185"⟩, ⟨192, "DU/2015/1569"⟩, ⟨196, "DU/2022/2642"⟩, ⟨196, "DU/2018/1137"⟩, ⟨199, "DU/2019/1214"⟩, ⟨200, "DU/2019/2197"⟩, ⟨212, "DU/2022/1933"⟩, ⟨212, "DU/2022/2042"⟩, ⟨212, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/515"⟩, ⟨126, "DU/2022/1061"⟩, ⟨129, "DU/2022/457"⟩, ⟨139, "DU/2020/1955"⟩, ⟨142, "DU/2022/1624"⟩, ⟨153, "DU/2017/2036"⟩, ⟨154, "DU/2018/2175"⟩, ⟨159, "DU/2022/2257"⟩, ⟨192, "DU/2022/1694"⟩, ⟨196, "DU/2020/1500"⟩, ⟨199, "DU/2022/1650"⟩, ⟨212, "DU/2022/896"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_261
