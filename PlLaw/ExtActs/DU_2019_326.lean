import PlLaw.Ext

/-! DU/2019/326: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_326
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/871" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2016/891" => .uchylony
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/1937" => .uchylony
  | "DU/2017/2077" => .uchylony
  | "DU/2017/2344" => .uchylony
  | "DU/2017/2491" => .obowiazujacy
  | "DU/2018/1036" => .uchylony
  | "DU/2018/1637" => .obowiazujacy
  | "DU/2018/2187" => .uchylony
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2018/2386" => .uchylony
  | "DU/2018/685" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/243" => .uchylony
  | "DU/2019/298" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2017/2491"⟩, ⟨0, "DU/2018/685"⟩, ⟨0, "DU/2018/723"⟩, ⟨0, "DU/2018/1637"⟩, ⟨0, "DU/2018/2243"⟩, ⟨0, "DU/2016/996"⟩, ⟨128, "DU/1992/86"⟩, ⟨137, "DU/2018/2243"⟩, ⟨137, "DU/2018/2354"⟩, ⟨137, "DU/1997/939"⟩, ⟨138, "DU/1960/168"⟩, ⟨156, "DU/2003/535"⟩, ⟨174, "DU/2004/871"⟩, ⟨177, "DU/2006/1119"⟩, ⟨178, "DU/2009/1240"⟩, ⟨179, "DU/2018/2243"⟩, ⟨179, "DU/2012/855"⟩, ⟨196, "DU/2015/978"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1937"⟩, ⟨128, "DU/2018/1036"⟩, ⟨137, "DU/2018/2187"⟩, ⟨156, "DU/2017/2344"⟩, ⟨174, "DU/2016/891"⟩, ⟨177, "DU/2019/298"⟩, ⟨178, "DU/2017/2077"⟩, ⟨179, "DU/2018/2386"⟩, ⟨185, "DU/1995/18"⟩, ⟨196, "DU/2019/243"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_326
