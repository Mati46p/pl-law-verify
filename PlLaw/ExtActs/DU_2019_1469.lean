import PlLaw.Ext

/-! DU/2019/1469: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1469
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1989/175" => .uchylony
  | "DU/1994/388" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2010/44" => .obowiazujacy
  | "DU/2015/1311" => .obowiazujacy
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2016/1358" => .obowiazujacy
  | "DU/2016/178" => .obowiazujacy
  | "DU/2016/394" => .obowiazujacy
  | "DU/2016/615" => .obowiazujacy
  | "DU/2016/723" => .uchylony
  | "DU/2018/1443" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/573" => .uchylony
  | "DU/2018/770" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | "DU/2019/1043" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1460" => .uchylony
  | "DU/2019/52" => .uchylony
  | "DU/2019/55" => .obowiazujacy
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/737" => .uchylony
  | "DU/2019/785" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/296"⟩, ⟨310, "DU/2019/1309"⟩, ⟨310, "DU/1994/388"⟩, ⟨311, "DU/2019/55"⟩, ⟨311, "DU/2019/60"⟩, ⟨311, "DU/2019/125"⟩, ⟨311, "DU/2001/1070"⟩, ⟨317, "DU/2019/1043"⟩, ⟨317, "DU/2005/1398"⟩, ⟨322, "DU/1964/296"⟩, ⟨388, "DU/2010/44"⟩, ⟨400, "DU/2015/1311"⟩, ⟨400, "DU/2015/1513"⟩, ⟨400, "DU/2016/178"⟩, ⟨400, "DU/2016/394"⟩, ⟨400, "DU/2016/615"⟩, ⟨400, "DU/2016/1358"⟩, ⟨401, "DU/2018/770"⟩, ⟨401, "DU/2018/2244"⟩, ⟨406, "DU/2018/771"⟩, ⟨406, "DU/2018/1443"⟩, ⟨406, "DU/2018/1669"⟩, ⟨406, "DU/2018/2244"⟩, ⟨406, "DU/2019/55"⟩, ⟨406, "DU/2019/730"⟩, ⟨443, "DU/2015/1311"⟩, ⟨443, "DU/2015/1513"⟩, ⟨443, "DU/2016/178"⟩, ⟨443, "DU/2016/394"⟩, ⟨443, "DU/2016/615"⟩, ⟨443, "DU/2016/1358"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1460"⟩, ⟨310, "DU/2019/737"⟩, ⟨311, "DU/2019/52"⟩, ⟨317, "DU/2019/785"⟩, ⟨388, "DU/2018/573"⟩, ⟨447, "DU/2016/723"⟩, ⟨447, "DU/1989/175"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1469
