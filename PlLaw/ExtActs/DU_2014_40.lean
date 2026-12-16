import PlLaw.Ext

/-! DU/2014/40: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_40
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1981/58" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1996/390" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1419" => .uchylony
  | "DU/2006/1600" => .obowiazujacy
  | "DU/2008/1237" => .obowiazujacy
  | "DU/2008/1475" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/837" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2017/2176" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1333" => .uchylony
  | "DU/2020/1378" => .obowiazujacy
  | "DU/2020/1575" => .uchylony
  | "DU/2020/1578" => .obowiazujacy
  | "DU/2020/1740" => .uchylony
  | "DU/2020/1990" => .uchylony
  | "DU/2020/2261" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/471" => .obowiazujacy
  | "DU/2020/55" => .uchylony
  | "DU/2021/11" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2021/305" => .uchylony
  | "DU/2021/815" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/471"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2014/40"⟩, ⟨1, "DU/2020/471"⟩, ⟨10, "DU/2020/2261"⟩, ⟨10, "DU/1989/104"⟩, ⟨41, "DU/2021/11"⟩, ⟨41, "DU/2021/234"⟩, ⟨41, "DU/2021/815"⟩, ⟨41, "DU/1997/741"⟩, ⟨49, "DU/2020/2320"⟩, ⟨49, "DU/1964/93"⟩, ⟨63, "DU/1994/414"⟩, ⟨68, "DU/2020/1578"⟩, ⟨68, "DU/2020/2320"⟩, ⟨68, "DU/2021/11"⟩, ⟨68, "DU/1964/296"⟩, ⟨77, "DU/2020/471"⟩, ⟨77, "DU/2020/1378"⟩, ⟨77, "DU/2004/880"⟩, ⟨82, "DU/2009/1240"⟩, ⟨87, "DU/1997/741"⟩, ⟨88, "DU/1997/741"⟩, ⟨92, "DU/1964/93"⟩, ⟨94, "DU/1997/741"⟩, ⟨119, "DU/1996/390"⟩, ⟨119, "DU/1981/58"⟩, ⟨126, "DU/1997/741"⟩, ⟨131, "DU/1981/58"⟩, ⟨143, "DU/1964/93"⟩, ⟨202, "DU/1964/296"⟩, ⟨208, "DU/1989/104"⟩, ⟨245, "DU/2006/1600"⟩, ⟨245, "DU/2008/1237"⟩, ⟨245, "DU/2008/1475"⟩, ⟨245, "DU/2012/837"⟩, ⟨258, "DU/1989/104"⟩, ⟨269, "DU/1989/104"⟩, ⟨275, "DU/1989/104"⟩, ⟨276, "DU/1989/104"⟩, ⟨293, "DU/1964/93"⟩, ⟨300, "DU/1981/58"⟩, ⟨301, "DU/1964/93"⟩, ⟨307, "DU/2006/1600"⟩, ⟨307, "DU/2008/1237"⟩, ⟨307, "DU/2008/1475"⟩, ⟨307, "DU/2012/837"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2176"⟩, ⟨41, "DU/2020/1990"⟩, ⟨49, "DU/2020/1740"⟩, ⟨63, "DU/2020/1333"⟩, ⟨68, "DU/2020/1575"⟩, ⟨77, "DU/2020/55"⟩, ⟨82, "DU/2021/305"⟩, ⟨245, "DU/2005/1419"⟩, ⟨246, "DU/2005/1419"⟩, ⟨250, "DU/2005/1419"⟩, ⟨251, "DU/2005/1419"⟩, ⟨253, "DU/2005/1419"⟩, ⟨307, "DU/2005/1419"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_40
