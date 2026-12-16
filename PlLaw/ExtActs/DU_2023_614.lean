import PlLaw.Ext

/-! DU/2023/614: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_614
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2004/1843" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1311" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2018/5" => .obowiazujacy
  | "DU/2018/770" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2019/1469" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/1655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨238, "DU/1966/151"⟩, ⟨246, "DU/1982/147"⟩, ⟨249, "DU/1995/702"⟩, ⟨250, "DU/1997/926"⟩, ⟨251, "DU/1998/887"⟩, ⟨252, "DU/2001/1070"⟩, ⟨258, "DU/2018/5"⟩, ⟨261, "DU/2004/1843"⟩, ⟨266, "DU/2005/1398"⟩, ⟨276, "DU/1964/296"⟩, ⟨278, "DU/2012/855"⟩, ⟨279, "DU/2015/1311"⟩, ⟨282, "DU/2015/1844"⟩, ⟨283, "DU/2016/2261"⟩, ⟨284, "DU/2018/770"⟩, ⟨289, "DU/2018/771"⟩, ⟨292, "DU/1964/296"⟩, ⟨299, "DU/2019/1469"⟩, ⟨300, "DU/2020/374"⟩, ⟨302, "DU/1964/296"⟩, ⟨326, "DU/2012/1529"⟩, ⟨326, "DU/2021/1655"⟩, ⟨336, "DU/1997/555"⟩, ⟨359, "DU/1966/151"⟩, ⟨359, "DU/1997/926"⟩, ⟨359, "DU/2004/1843"⟩, ⟨359, "DU/2005/1398"⟩, ⟨359, "DU/2015/1844"⟩, ⟨359, "DU/2018/771"⟩, ⟨359, "DU/1964/93"⟩, ⟨359, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨258, "DU/2002/2052"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_614
