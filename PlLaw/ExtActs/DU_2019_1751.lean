import PlLaw.Ext

/-! DU/2019/1751: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1751
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2018/1958" => .uchylony
  | "DU/2018/1986" => .uchylony
  | "DU/2018/2174" => .uchylony
  | "DU/2018/2187" => .uchylony
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2019/1000" => .uchylony
  | "DU/2019/1018" => .obowiazujacy
  | "DU/2019/1387" => .uchylony
  | "DU/2019/1445" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1520" => .obowiazujacy
  | "DU/2019/1556" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/865" => .uchylony
  | "DU/2019/900" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/535"⟩, ⟨75, "DU/1997/926"⟩, ⟨82, "DU/1997/939"⟩, ⟨89, "DU/1999/930"⟩, ⟨92, "DU/2019/1495"⟩, ⟨92, "DU/2019/1556"⟩, ⟨92, "DU/2006/1635"⟩, ⟨93, "DU/2019/1018"⟩, ⟨93, "DU/2019/1520"⟩, ⟨107, "DU/1997/926"⟩, ⟨129, "DU/1997/926"⟩, ⟨143, "DU/1997/926"⟩, ⟨149, "DU/1997/926"⟩, ⟨161, "DU/2019/1572"⟩, ⟨161, "DU/2009/100"⟩, ⟨163, "DU/1991/350"⟩, ⟨163, "DU/1992/86"⟩, ⟨164, "DU/1991/350"⟩, ⟨166, "DU/2018/2215"⟩, ⟨166, "DU/2019/53"⟩, ⟨166, "DU/2019/730"⟩, ⟨166, "DU/2019/1655"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2174"⟩, ⟨75, "DU/2019/900"⟩, ⟨82, "DU/2018/2187"⟩, ⟨89, "DU/2018/1958"⟩, ⟨92, "DU/2019/1000"⟩, ⟨107, "DU/2019/900"⟩, ⟨161, "DU/2019/1445"⟩, ⟨163, "DU/2019/1387"⟩, ⟨163, "DU/2019/865"⟩, ⟨166, "DU/2018/1986"⟩, ⟨166, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1751
