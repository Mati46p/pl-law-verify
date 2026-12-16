import PlLaw.Ext

/-! DU/2019/1924: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1924
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2025/409" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1997/44"⟩, ⟨9, "DU/1989/163"⟩, ⟨15, "DU/1997/741"⟩, ⟨20, "DU/1997/741"⟩, ⟨35, "DU/2008/1227"⟩, ⟨36, "DU/1997/741"⟩, ⟨46, "DU/2005/1399"⟩, ⟨47, "DU/1991/131"⟩, ⟨48, "DU/1991/131"⟩, ⟨49, "DU/1991/131"⟩, ⟨50, "DU/1991/131"⟩, ⟨52, "DU/1995/78"⟩, ⟨52, "DU/2017/1566"⟩, ⟨56, "DU/2003/1568"⟩, ⟨57, "DU/1985/60"⟩, ⟨58, "DU/2003/789"⟩, ⟨60, "DU/2002/1112"⟩, ⟨62, "DU/2004/880"⟩, ⟨64, "DU/1989/163"⟩, ⟨65, "DU/1991/131"⟩, ⟨66, "DU/1991/335"⟩, ⟨67, "DU/2004/880"⟩, ⟨81, "DU/1997/741"⟩, ⟨84, "DU/2003/717"⟩, ⟨99, "DU/1960/168"⟩, ⟨100, "DU/1960/168"⟩, ⟨101, "DU/1960/168"⟩, ⟨116, "DU/1991/131"⟩, ⟨118, "DU/2003/717"⟩, ⟨135, "DU/2008/1227"⟩, ⟨138, "DU/2003/717"⟩, ⟨139, "DU/2015/1777"⟩, ⟨146, "DU/2017/1566"⟩, ⟨149, "DU/1994/414"⟩, ⟨162, "DU/2004/880"⟩, ⟨165, "DU/2004/880"⟩, ⟨167, "DU/2004/880"⟩, ⟨174, "DU/2017/1566"⟩, ⟨175, "DU/2017/1566"⟩, ⟨176, "DU/2017/1566"⟩, ⟨182, "DU/2008/1227"⟩, ⟨193, "DU/2008/1227"⟩, ⟨213, "DU/2008/1227"⟩, ⟨216, "DU/1997/741"⟩, ⟨217, "DU/1997/348"⟩, ⟨228, "DU/1997/741"⟩, ⟨230, "DU/1997/741"⟩, ⟨231, "DU/1997/741"⟩, ⟨232, "DU/1997/741"⟩, ⟨234, "DU/1997/741"⟩, ⟨250, "DU/2009/1240"⟩, ⟨250, "DU/1997/741"⟩, ⟨251, "DU/1997/741"⟩, ⟨253, "DU/1997/741"⟩, ⟨258, "DU/2017/1566"⟩, ⟨260, "DU/2017/1566"⟩, ⟨267, "DU/2017/1566"⟩, ⟨269, "DU/2017/1566"⟩, ⟨271, "DU/1991/444"⟩, ⟨275, "DU/1991/444"⟩, ⟨276, "DU/1995/78"⟩, ⟨278, "DU/1997/741"⟩, ⟨284, "DU/1960/168"⟩, ⟨287, "DU/1960/168"⟩, ⟨291, "DU/2002/1270"⟩, ⟨292, "DU/2008/1227"⟩, ⟨293, "DU/2008/1227"⟩, ⟨297, "DU/1960/168"⟩, ⟨298, "DU/1960/168"⟩, ⟨299, "DU/1960/168"⟩, ⟨300, "DU/1960/168"⟩, ⟨303, "DU/2008/1227"⟩, ⟨306, "DU/1960/168"⟩, ⟨314, "DU/2000/1037"⟩, ⟨327, "DU/2009/1240"⟩, ⟨349, "DU/2025/409"⟩, ⟨350, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨14, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1924
