import PlLaw.Ext

/-! DU/1997/769: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_769
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1641" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/2000/1037"⟩, ⟨44, "DU/2005/565"⟩, ⟨91, "DU/2021/1641"⟩, ⟨95, "DU/2000/1037"⟩, ⟨112, "DU/2000/1037"⟩, ⟨113, "DU/2003/535"⟩, ⟨114, "DU/2006/1119"⟩, ⟨115, "DU/2018/1560"⟩, ⟨119, "DU/2000/1037"⟩, ⟨121, "DU/2003/535"⟩, ⟨123, "DU/2018/1560"⟩, ⟨133, "DU/1964/296"⟩, ⟨161, "DU/1994/591"⟩, ⟨176, "DU/2000/1037"⟩, ⟨183, "DU/2023/1234"⟩, ⟨214, "DU/1964/296"⟩, ⟨235, "DU/1920/178"⟩, ⟨236, "DU/1920/178"⟩, ⟨241, "DU/1994/591"⟩, ⟨243, "DU/1994/591"⟩, ⟨244, "DU/1982/124"⟩, ⟨244, "DU/1982/145"⟩, ⟨245, "DU/1994/591"⟩, ⟨248, "DU/1994/591"⟩, ⟨250, "DU/1994/591"⟩, ⟨252, "DU/1994/591"⟩, ⟨253, "DU/2001/1070"⟩, ⟨256, "DU/2020/2320"⟩, ⟨258, "DU/2020/2320"⟩, ⟨266, "DU/1995/439"⟩, ⟨294, "DU/1995/439"⟩, ⟨295, "DU/1995/439"⟩, ⟨296, "DU/1995/439"⟩, ⟨303, "DU/2006/1119"⟩, ⟨304, "DU/2018/1560"⟩, ⟨306, "DU/2000/1037"⟩, ⟨311, "DU/2003/535"⟩, ⟨348, "DU/1964/296"⟩, ⟨384, "DU/1966/151"⟩, ⟨384, "DU/1964/296"⟩, ⟨385, "DU/1964/296"⟩, ⟨387, "DU/2001/733"⟩, ⟨388, "DU/2001/27"⟩, ⟨388, "DU/1994/388"⟩, ⟨414, "DU/1995/439"⟩, ⟨415, "DU/2020/2320"⟩, ⟨465, "DU/2000/1037"⟩, ⟨508, "DU/2015/238"⟩, ⟨509, "DU/2015/238"⟩, ⟨572, "DU/2003/535"⟩, ⟨583, "DU/2016/996"⟩, ⟨584, "DU/2016/996"⟩, ⟨620, "DU/2000/1037"⟩, ⟨634, "DU/2003/873"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨15, "DU/1997/883"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_769
