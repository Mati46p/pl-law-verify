import PlLaw.Ext

/-! DU/1997/43: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_43
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/100" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1528" => .uchylony
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2020" => .obowiazujacy
  | "DU/2019/2399" => .uchylony
  | "DU/2019/712" => .uchylony
  | "DU/2020/1057" => .uchylony
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1398" => .uchylony
  | "DU/2020/1668" => .uchylony
  | "DU/2020/1944" => .uchylony
  | "DU/2020/2275" => .obowiazujacy
  | "DU/2020/2400" => .uchylony
  | "DU/2020/711" => .uchylony
  | "DU/2020/713" => .uchylony
  | "DU/2020/735" => .uchylony
  | "DU/2020/920" => .uchylony
  | "DU/2021/159" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/305" => .uchylony
  | "DU/2021/425" => .uchylony
  | "DU/2021/8" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1997/43"⟩, ⟨1, "DU/2019/2020"⟩, ⟨2, "DU/2021/8"⟩, ⟨4, "DU/2019/2020"⟩, ⟨5, "DU/2021/8"⟩, ⟨11, "DU/2020/1378"⟩, ⟨11, "DU/1990/95"⟩, ⟨12, "DU/1998/578"⟩, ⟨13, "DU/1998/576"⟩, ⟨16, "DU/2004/2135"⟩, ⟨16, "DU/2009/1240"⟩, ⟨17, "DU/2020/2275"⟩, ⟨17, "DU/2009/100"⟩, ⟨18, "DU/2019/2019"⟩, ⟨19, "DU/2003/873"⟩, ⟨20, "DU/2011/13"⟩, ⟨21, "DU/2019/1655"⟩, ⟨21, "DU/2019/2020"⟩, ⟨21, "DU/2020/2275"⟩, ⟨21, "DU/2016/1920"⟩, ⟨31, "DU/2009/1240"⟩, ⟨32, "DU/2009/1240"⟩, ⟨53, "DU/2021/159"⟩, ⟨53, "DU/2021/255"⟩, ⟨53, "DU/2016/2259"⟩, ⟨55, "DU/2016/2259"⟩, ⟨56, "DU/2016/2259"⟩, ⟨64, "DU/1996/561"⟩, ⟨65, "DU/1997/679"⟩, ⟨68, "DU/1964/93"⟩, ⟨69, "DU/2016/2259"⟩, ⟨99, "DU/1974/141"⟩, ⟨106, "DU/1996/561"⟩, ⟨109, "DU/2009/100"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/712"⟩, ⟨11, "DU/2020/713"⟩, ⟨12, "DU/2020/920"⟩, ⟨13, "DU/2020/1668"⟩, ⟨16, "DU/2020/1398"⟩, ⟨16, "DU/2021/305"⟩, ⟨17, "DU/2020/711"⟩, ⟨19, "DU/2020/1057"⟩, ⟨20, "DU/2020/1944"⟩, ⟨20, "DU/2020/2400"⟩, ⟨21, "DU/2019/1528"⟩, ⟨53, "DU/2020/735"⟩, ⟨64, "DU/2021/425"⟩, ⟨65, "DU/2019/2399"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_43
