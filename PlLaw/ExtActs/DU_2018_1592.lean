import PlLaw.Ext

/-! DU/2018/1592: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1592
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/400" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2007/859" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2017/1073" => .uchylony
  | "DU/2017/1260" => .uchylony
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/2200" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1044" => .uchylony
  | "DU/2018/1293" => .obowiazujacy
  | "DU/2018/1313" => .uchylony
  | "DU/2018/1356" => .obowiazujacy
  | "DU/2018/1479" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1564" => .obowiazujacy
  | "DU/2018/1590" => .obowiazujacy
  | "DU/2018/296" => .uchylony
  | "DU/2018/799" => .uchylony
  | "DU/2018/992" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/1000"⟩, ⟨0, "DU/2018/1479"⟩, ⟨0, "DU/2018/1544"⟩, ⟨0, "DU/2018/1564"⟩, ⟨0, "DU/2013/21"⟩, ⟨53, "DU/1991/400"⟩, ⟨56, "DU/1997/602"⟩, ⟨61, "DU/2018/1356"⟩, ⟨61, "DU/2018/1479"⟩, ⟨61, "DU/2018/1564"⟩, ⟨61, "DU/2018/1590"⟩, ⟨61, "DU/2001/627"⟩, ⟨69, "DU/2001/1371"⟩, ⟨70, "DU/2018/1293"⟩, ⟨70, "DU/2006/1635"⟩, ⟨71, "DU/2018/1479"⟩, ⟨71, "DU/2007/859"⟩, ⟨110, "DU/2017/1566"⟩, ⟨110, "DU/2018/1544"⟩, ⟨110, "DU/2003/717"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/992"⟩, ⟨53, "DU/2018/1313"⟩, ⟨56, "DU/2017/1260"⟩, ⟨61, "DU/2018/799"⟩, ⟨69, "DU/2017/2200"⟩, ⟨70, "DU/2018/1044"⟩, ⟨71, "DU/2018/296"⟩, ⟨110, "DU/2017/1073"⟩, ⟨110, "DU/2018/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1592
