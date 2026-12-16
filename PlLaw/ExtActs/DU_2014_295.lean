import PlLaw.Ext

/-! DU/2014/295: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_295
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2014/295" => .obowiazujacy
  | "DU/2017/1057" => .uchylony
  | "DU/2017/1120" => .uchylony
  | "DU/2017/1260" => .uchylony
  | "DU/2017/1523" => .uchylony
  | "DU/2017/2067" => .uchylony
  | "DU/2017/2128" => .uchylony
  | "DU/2017/2222" => .uchylony
  | "DU/2017/2365" => .uchylony
  | "DU/2018/106" => .obowiazujacy
  | "DU/2018/1137" => .obowiazujacy
  | "DU/2018/12" => .obowiazujacy
  | "DU/2018/1313" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1401" => .uchylony
  | "DU/2018/1496" => .uchylony
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1592" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1693" => .obowiazujacy
  | "DU/2018/295" => .uchylony
  | "DU/2018/620" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/730" => .obowiazujacy
  | "DU/2018/912" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2014/295"⟩, ⟨0, "DU/2018/138"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2014/295"⟩, ⟨2, "DU/2018/138"⟩, ⟨12, "DU/2018/1669"⟩, ⟨12, "DU/1991/351"⟩, ⟨38, "DU/1990/179"⟩, ⟨38, "DU/1990/462"⟩, ⟨39, "DU/2018/1592"⟩, ⟨39, "DU/2018/1669"⟩, ⟨39, "DU/1991/400"⟩, ⟨47, "DU/2018/1560"⟩, ⟨47, "DU/2007/590"⟩, ⟨84, "DU/2018/106"⟩, ⟨84, "DU/2018/138"⟩, ⟨84, "DU/2018/730"⟩, ⟨84, "DU/2018/912"⟩, ⟨84, "DU/2013/628"⟩, ⟨86, "DU/2013/628"⟩, ⟨89, "DU/1990/179"⟩, ⟨90, "DU/1990/462"⟩, ⟨91, "DU/2018/138"⟩, ⟨91, "DU/2018/650"⟩, ⟨91, "DU/2018/730"⟩, ⟨91, "DU/2018/1544"⟩, ⟨91, "DU/2018/1562"⟩, ⟨91, "DU/2018/1669"⟩, ⟨92, "DU/1997/602"⟩, ⟨102, "DU/1991/400"⟩, ⟨113, "DU/2018/12"⟩, ⟨113, "DU/2018/138"⟩, ⟨113, "DU/2018/1693"⟩, ⟨113, "DU/1994/627"⟩, ⟨113, "DU/1985/60"⟩, ⟨115, "DU/2018/1137"⟩, ⟨115, "DU/2018/1694"⟩, ⟨115, "DU/1997/602"⟩, ⟨116, "DU/1992/254"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨12, "DU/2018/620"⟩, ⟨38, "DU/2017/2067"⟩, ⟨38, "DU/2017/2365"⟩, ⟨39, "DU/2018/1313"⟩, ⟨47, "DU/2018/1401"⟩, ⟨84, "DU/2017/1120"⟩, ⟨92, "DU/2017/1260"⟩, ⟨113, "DU/2017/1057"⟩, ⟨113, "DU/2018/1496"⟩, ⟨113, "DU/2017/2222"⟩, ⟨115, "DU/2017/2128"⟩, ⟨116, "DU/2018/295"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_295
