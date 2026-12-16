import PlLaw.Ext

/-! DU/2022/830: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_830
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2003/1176" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/1243" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2014/498" => .obowiazujacy
  | "DU/2017/1909" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2020/2400" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/432" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/684" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/583"⟩, ⟨118, "DU/1964/296"⟩, ⟨119, "DU/1991/350"⟩, ⟨124, "DU/1992/86"⟩, ⟨125, "DU/1995/439"⟩, ⟨130, "DU/1997/152"⟩, ⟨134, "DU/1997/484"⟩, ⟨135, "DU/1997/939"⟩, ⟨135, "DU/2021/432"⟩, ⟨135, "DU/2022/583"⟩, ⟨136, "DU/2001/1381"⟩, ⟨139, "DU/2003/1176"⟩, ⟨155, "DU/2006/1635"⟩, ⟨156, "DU/2010/1427"⟩, ⟨157, "DU/2011/657"⟩, ⟨158, "DU/2011/1039"⟩, ⟨163, "DU/2011/1243"⟩, ⟨164, "DU/2013/1650"⟩, ⟨189, "DU/2017/1909"⟩, ⟨192, "DU/2019/53"⟩, ⟨200, "DU/2020/374"⟩, ⟨201, "DU/2022/684"⟩, ⟨202, "DU/2014/498"⟩, ⟨204, "DU/2008/1458"⟩, ⟨216, "DU/2019/2019"⟩, ⟨218, "DU/2019/2019"⟩, ⟨219, "DU/1960/168"⟩, ⟨226, "DU/2018/1668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨147, "DU/2004/1001"⟩, ⟨226, "DU/2020/2400"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_830
