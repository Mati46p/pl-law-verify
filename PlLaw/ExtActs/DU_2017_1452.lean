import PlLaw.Ext

/-! DU/2017/1452: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1452
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1997/882" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2006/1584" => .uchylony
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | "DU/2016/1254" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1749" => .uchylony
  | "DU/2016/177" => .obowiazujacy
  | "DU/2016/178" => .obowiazujacy
  | "DU/2016/1822" => .uchylony
  | "DU/2016/2062" => .uchylony
  | "DU/2016/2103" => .obowiazujacy
  | "DU/2016/2149" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/358" => .uchylony
  | "DU/2016/437" => .obowiazujacy
  | "DU/2016/976" => .uchylony
  | "DU/2017/1139" => .obowiazujacy
  | "DU/2017/1158" => .uchylony
  | "DU/2017/1277" => .uchylony
  | "DU/2017/1343" => .obowiazujacy
  | "DU/2017/38" => .obowiazujacy
  | "DU/2017/665" => .uchylony
  | "DU/2017/666" => .obowiazujacy
  | "DU/2017/768" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1070"⟩, ⟨94, "DU/1964/296"⟩, ⟨97, "DU/2017/666"⟩, ⟨97, "DU/2017/768"⟩, ⟨97, "DU/1997/557"⟩, ⟨111, "DU/1997/555"⟩, ⟨114, "DU/2016/2103"⟩, ⟨114, "DU/2016/2261"⟩, ⟨114, "DU/1997/753"⟩, ⟨129, "DU/2017/1343"⟩, ⟨130, "DU/2016/2103"⟩, ⟨130, "DU/2016/2261"⟩, ⟨130, "DU/2017/38"⟩, ⟨139, "DU/2010/618"⟩, ⟨142, "DU/2016/2261"⟩, ⟨142, "DU/2017/1139"⟩, ⟨142, "DU/2011/714"⟩, ⟨145, "DU/2016/177"⟩, ⟨145, "DU/2016/1579"⟩, ⟨145, "DU/2016/2103"⟩, ⟨145, "DU/2016/2149"⟩, ⟨145, "DU/2016/2261"⟩, ⟨145, "DU/2017/38"⟩, ⟨145, "DU/2017/1139"⟩, ⟨162, "DU/2016/178"⟩, ⟨162, "DU/2016/2103"⟩, ⟨163, "DU/2016/437"⟩, ⟨163, "DU/2016/2103"⟩, ⟨163, "DU/2017/1139"⟩, ⟨169, "DU/2017/38"⟩, ⟨192, "DU/1997/679"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/2062"⟩, ⟨94, "DU/2016/1822"⟩, ⟨97, "DU/2017/665"⟩, ⟨111, "DU/2016/1749"⟩, ⟨114, "DU/2016/358"⟩, ⟨129, "DU/2017/1277"⟩, ⟨129, "DU/1997/882"⟩, ⟨130, "DU/2016/1254"⟩, ⟨130, "DU/2002/2052"⟩, ⟨139, "DU/2017/1158"⟩, ⟨142, "DU/2016/976"⟩, ⟨192, "DU/2006/1584"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1452
