import PlLaw.Ext

/-! DU/2017/935: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_935
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1994/593" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/206" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2015/1659" => .uchylony
  | "DU/2015/1960" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/525" => .uchylony
  | "DU/2016/1167" => .uchylony
  | "DU/2016/1489" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2016/1870" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1954" => .obowiazujacy
  | "DU/2016/2003" => .obowiazujacy
  | "DU/2016/2046" => .uchylony
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/23" => .uchylony
  | "DU/2016/446" => .uchylony
  | "DU/2016/486" => .uchylony
  | "DU/2016/718" => .uchylony
  | "DU/2016/814" => .uchylony
  | "DU/2016/868" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/201" => .uchylony
  | "DU/2017/562" => .uchylony
  | "DU/2017/576" => .uchylony
  | "DU/2017/624" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2017/768" => .obowiazujacy
  | "DU/2017/777" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/868"⟩, ⟨0, "DU/2016/996"⟩, ⟨0, "DU/2016/1579"⟩, ⟨0, "DU/2016/2138"⟩, ⟨0, "DU/1960/168"⟩, ⟨56, "DU/2016/1579"⟩, ⟨56, "DU/2016/1948"⟩, ⟨56, "DU/2017/730"⟩, ⟨56, "DU/1990/95"⟩, ⟨61, "DU/1994/593"⟩, ⟨62, "DU/2016/1948"⟩, ⟨62, "DU/2017/777"⟩, ⟨62, "DU/1997/776"⟩, ⟨63, "DU/2017/648"⟩, ⟨63, "DU/2017/768"⟩, ⟨63, "DU/1997/926"⟩, ⟨64, "DU/2016/1948"⟩, ⟨64, "DU/2016/2260"⟩, ⟨64, "DU/2017/730"⟩, ⟨64, "DU/1998/576"⟩, ⟨69, "DU/2016/1579"⟩, ⟨69, "DU/2016/1948"⟩, ⟨69, "DU/2017/730"⟩, ⟨69, "DU/1998/578"⟩, ⟨74, "DU/2001/18"⟩, ⟨77, "DU/2002/1270"⟩, ⟨98, "DU/2016/1579"⟩, ⟨98, "DU/2016/1823"⟩, ⟨98, "DU/2016/1948"⟩, ⟨98, "DU/2016/1954"⟩, ⟨98, "DU/2016/2003"⟩, ⟨99, "DU/2015/1960"⟩, ⟨99, "DU/2016/1948"⟩, ⟨99, "DU/2016/2260"⟩, ⟨99, "DU/2009/206"⟩, ⟨102, "DU/2009/1240"⟩, ⟨103, "DU/2016/1948"⟩, ⟨103, "DU/2010/1228"⟩, ⟨104, "DU/2017/624"⟩, ⟨104, "DU/2017/892"⟩, ⟨104, "DU/2015/349"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/23"⟩, ⟨56, "DU/2016/446"⟩, ⟨61, "DU/2015/1659"⟩, ⟨62, "DU/2016/2046"⟩, ⟨63, "DU/2017/201"⟩, ⟨64, "DU/2016/486"⟩, ⟨69, "DU/2016/814"⟩, ⟨74, "DU/2017/576"⟩, ⟨77, "DU/2016/718"⟩, ⟨98, "DU/2016/1489"⟩, ⟨98, "DU/2004/1800"⟩, ⟨99, "DU/2015/525"⟩, ⟨102, "DU/2016/1870"⟩, ⟨103, "DU/2016/1167"⟩, ⟨104, "DU/2017/562"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_935
