import PlLaw.Ext

/-! DU/2013/403: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_403
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2003/1323" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2018/646"⟩, ⟨3, "DU/2018/646"⟩, ⟨4, "DU/2019/2019"⟩, ⟨10, "DU/2003/535"⟩, ⟨10, "DU/2015/978"⟩, ⟨11, "DU/1997/939"⟩, ⟨17, "DU/2019/2019"⟩, ⟨21, "DU/2011/654"⟩, ⟨24, "DU/2007/331"⟩, ⟨25, "DU/1964/93"⟩, ⟨93, "DU/1964/296"⟩, ⟨105, "DU/1992/86"⟩, ⟨105, "DU/2011/654"⟩, ⟨107, "DU/2015/1844"⟩, ⟨111, "DU/1992/86"⟩, ⟨112, "DU/1992/86"⟩, ⟨132, "DU/1992/86"⟩, ⟨135, "DU/2005/565"⟩, ⟨149, "DU/2015/1844"⟩, ⟨154, "DU/1997/926"⟩, ⟨169, "DU/1960/168"⟩, ⟨185, "DU/1997/926"⟩, ⟨187, "DU/2007/331"⟩, ⟨191, "DU/2007/331"⟩, ⟨195, "DU/2005/565"⟩, ⟨209, "DU/1997/939"⟩, ⟨225, "DU/2007/331"⟩, ⟨227, "DU/2018/646"⟩, ⟨228, "DU/1960/168"⟩, ⟨244, "DU/2015/1844"⟩, ⟨258, "DU/1964/296"⟩, ⟨267, "DU/2007/331"⟩, ⟨273, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨277, "DU/2004/177"⟩, ⟨278, "DU/2003/1323"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_403
