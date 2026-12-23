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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/1997/44"⟩, ⟨9, "DU/1989/163"⟩, ⟨15, "DU/1997/741"⟩, ⟨20, "DU/1997/741"⟩, ⟨35, "DU/2008/1227"⟩, ⟨36, "DU/1997/741"⟩, ⟨46, "DU/2005/1399"⟩, ⟨47, "DU/1991/131"⟩, ⟨48, "DU/1991/131"⟩, ⟨49, "DU/1991/131"⟩, ⟨50, "DU/1991/131"⟩, ⟨52, "DU/1995/78"⟩, ⟨52, "DU/2017/1566"⟩, ⟨56, "DU/2003/1568"⟩, ⟨57, "DU/1985/60"⟩, ⟨58, "DU/2003/789"⟩, ⟨60, "DU/2002/1112"⟩, ⟨62, "DU/2004/880"⟩, ⟨64, "DU/1989/163"⟩, ⟨65, "DU/1991/131"⟩, ⟨66, "DU/1991/335"⟩, ⟨67, "DU/2004/880"⟩, ⟨81, "DU/1997/741"⟩, ⟨84, "DU/2003/717"⟩, ⟨98, "DU/1960/168"⟩, ⟨99, "DU/1960/168"⟩, ⟨100, "DU/1960/168"⟩, ⟨115, "DU/1991/131"⟩, ⟨117, "DU/2003/717"⟩, ⟨134, "DU/2008/1227"⟩, ⟨137, "DU/2003/717"⟩, ⟨138, "DU/2015/1777"⟩, ⟨145, "DU/2017/1566"⟩, ⟨148, "DU/1994/414"⟩, ⟨161, "DU/2004/880"⟩, ⟨164, "DU/2004/880"⟩, ⟨166, "DU/2004/880"⟩, ⟨173, "DU/2017/1566"⟩, ⟨174, "DU/2017/1566"⟩, ⟨175, "DU/2017/1566"⟩, ⟨181, "DU/2008/1227"⟩, ⟨192, "DU/2008/1227"⟩, ⟨212, "DU/2008/1227"⟩, ⟨215, "DU/1997/741"⟩, ⟨216, "DU/1997/348"⟩, ⟨227, "DU/1997/741"⟩, ⟨229, "DU/1997/741"⟩, ⟨230, "DU/1997/741"⟩, ⟨231, "DU/1997/741"⟩, ⟨233, "DU/1997/741"⟩, ⟨249, "DU/2009/1240"⟩, ⟨249, "DU/1997/741"⟩, ⟨250, "DU/1997/741"⟩, ⟨252, "DU/1997/741"⟩, ⟨257, "DU/2017/1566"⟩, ⟨259, "DU/2017/1566"⟩, ⟨266, "DU/2017/1566"⟩, ⟨268, "DU/2017/1566"⟩, ⟨270, "DU/1991/444"⟩, ⟨274, "DU/1991/444"⟩, ⟨275, "DU/1995/78"⟩, ⟨277, "DU/1997/741"⟩, ⟨283, "DU/1960/168"⟩, ⟨286, "DU/1960/168"⟩, ⟨290, "DU/2002/1270"⟩, ⟨291, "DU/2008/1227"⟩, ⟨292, "DU/2008/1227"⟩, ⟨296, "DU/1960/168"⟩, ⟨297, "DU/1960/168"⟩, ⟨298, "DU/1960/168"⟩, ⟨299, "DU/1960/168"⟩, ⟨302, "DU/2008/1227"⟩, ⟨305, "DU/1960/168"⟩, ⟨313, "DU/2000/1037"⟩, ⟨326, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨14, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1924
