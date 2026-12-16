import PlLaw.Ext

/-! DU/2006/1824: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1824
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/728" => .obowiazujacy
  | "DU/2006/1824" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2018/295" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/111" => .uchylony
  | "DU/2020/1300" => .uchylony
  | "DU/2020/1689" => .uchylony
  | "DU/2020/1876" => .uchylony
  | "DU/2020/2369" => .obowiazujacy
  | "DU/2020/517" => .uchylony
  | "DU/2020/684" => .uchylony
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1162" => .obowiazujacy
  | "DU/2021/1163" => .obowiazujacy
  | "DU/2021/1243" => .obowiazujacy
  | "DU/2021/1285" => .uchylony
  | "DU/2021/1292" => .obowiazujacy
  | "DU/2021/1551" => .obowiazujacy
  | "DU/2021/1559" => .obowiazujacy
  | "DU/2021/1574" => .obowiazujacy
  | "DU/2021/1621" => .obowiazujacy
  | "DU/2021/291" => .uchylony
  | "DU/2021/353" => .obowiazujacy
  | "DU/2021/523" => .uchylony
  | "DU/2021/794" => .obowiazujacy
  | "DU/2021/803" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2021/794"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2006/1824"⟩, ⟨1, "DU/2021/794"⟩, ⟨10, "DU/2021/1163"⟩, ⟨10, "DU/2021/1243"⟩, ⟨10, "DU/2021/1551"⟩, ⟨10, "DU/2021/1574"⟩, ⟨10, "DU/1991/350"⟩, ⟨16, "DU/1991/350"⟩, ⟨18, "DU/2021/353"⟩, ⟨18, "DU/2021/794"⟩, ⟨18, "DU/2021/1621"⟩, ⟨18, "DU/1998/1118"⟩, ⟨29, "DU/2021/1621"⟩, ⟨29, "DU/2003/1268"⟩, ⟨30, "DU/1998/1118"⟩, ⟨40, "DU/2021/794"⟩, ⟨40, "DU/1991/75"⟩, ⟨55, "DU/2021/1292"⟩, ⟨55, "DU/2021/1559"⟩, ⟨55, "DU/2011/696"⟩, ⟨55, "DU/2004/2135"⟩, ⟨58, "DU/1992/254"⟩, ⟨59, "DU/2005/728"⟩, ⟨72, "DU/1998/1118"⟩, ⟨92, "DU/2020/2369"⟩, ⟨92, "DU/2021/794"⟩, ⟨92, "DU/2021/803"⟩, ⟨92, "DU/2004/593"⟩, ⟨93, "DU/2004/593"⟩, ⟨94, "DU/2021/1162"⟩, ⟨94, "DU/2004/593"⟩, ⟨94, "DU/1998/1118"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/684"⟩, ⟨10, "DU/2021/1128"⟩, ⟨18, "DU/2021/291"⟩, ⟨29, "DU/2020/1300"⟩, ⟨40, "DU/2020/517"⟩, ⟨55, "DU/2021/523"⟩, ⟨55, "DU/2021/1285"⟩, ⟨58, "DU/2018/295"⟩, ⟨59, "DU/2020/1689"⟩, ⟨92, "DU/2020/1876"⟩, ⟨94, "DU/2020/111"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1824
